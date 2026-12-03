"""Check the five BG06 desktop screenshots; Python standard library only."""
import argparse
import json
import zipfile
from pathlib import Path

import struct
import zlib
from statistics import median


def decode_png(raw):
    """Decode non-interlaced 8-bit RGB/RGBA PNG with all five row filters."""
    if raw[:8] != b'\x89PNG\r\n\x1a\n':
        raise ValueError('Not a PNG')
    pos=8; parts=[]; header=None; ended=False
    while pos+12 <= len(raw):
        n=struct.unpack_from('>I',raw,pos)[0]
        if pos+12+n>len(raw):
            raise ValueError('Truncated PNG chunk')
        kind=raw[pos+4:pos+8]; data=raw[pos+8:pos+8+n]
        if zlib.crc32(kind+data)!=struct.unpack_from('>I',raw,pos+8+n)[0]:
            raise ValueError('PNG CRC mismatch')
        pos+=12+n
        if kind==b'IHDR': header=struct.unpack('>IIBBBBB',data)
        elif kind==b'IDAT': parts.append(data)
        elif kind==b'IEND': ended=True; break
    if not ended or header is None: raise ValueError('Incomplete PNG')
    w,h,depth,color,comp,filt,interlace=header
    if depth!=8 or color not in (2,6) or comp or filt or interlace:
        raise ValueError('Expected non-interlaced 8-bit RGB/RGBA PNG')
    if not (0<w<=8192 and 0<h<=8192 and w*h<=20000000):
        raise ValueError('Unsupported image dimensions')
    channels=3 if color==2 else 4; stride=w*channels
    expected=h*(stride+1)
    dec=zlib.decompressobj(); pixels=dec.decompress(b''.join(parts),expected+1)
    if len(pixels)!=expected or not dec.eof or dec.unused_data:
        raise ValueError('Invalid PNG data length')
    rows=[]; prev=bytearray(stride)
    for y in range(h):
        start=y*(stride+1); f=pixels[start]; row=bytearray(pixels[start+1:start+1+stride])
        if f>4: raise ValueError('Invalid PNG filter')
        if f:
            for i in range(stride):
                a=row[i-channels] if i>=channels else 0
                b=prev[i]; c=prev[i-channels] if i>=channels else 0
                if f==1: p=a
                elif f==2: p=b
                elif f==3: p=(a+b)//2
                else:
                    q=a+b-c; pa=abs(q-a); pb=abs(q-b); pc=abs(q-c)
                    p=a if pa<=pb and pa<=pc else b if pb<=pc else c
                row[i]=(row[i]+p)&255
        rows.append(row); prev=row
    return w,h,channels,rows


def check(raw, mode):
    w,h,c,rows=decode_png(raw)
    x0,y0,x1,y1=w,h,-1,-1
    for y,row in enumerate(rows):
        for x in range(w):
            i=x*c; r,g,b=row[i:i+3]
            if b-r>15 and b-g>5:
                x0=min(x0,x); x1=max(x1,x); y0=min(y0,y); y1=max(y1,y)
    if x1<0: raise ValueError('No blue background detected')
    if x1-x0<100 or y1-y0<100: raise ValueError('Render area too small')
    def sample(u,v):
        xx=round(x0+u*(x1-x0)); yy=round(y0+v*(y1-y0))
        return [median(rows[y][x*c+k] for y in range(yy-2,yy+3)
                       for x in range(xx-2,xx+3)) for k in range(3)]
    p=[sample(u,v) for u,v in [(0.1,0.1),(0.9,0.1),(0.1,0.9),(0.9,0.9),(0.65,0.5),(0.95,0.5)]]
    tl,tr,bl,br,inner,outer=p
    low=[25.5,38.25,63.75]; high=[191.25,216.75,242.25]
    def near(v,w,t=8): return max(abs(a-b) for a,b in zip(v,w))<=t
    def mix(t): return [a+t*(b-a) for a,b in zip(low,high)]
    checks={'blue_samples':all(v[2]-v[0]>15 for v in p)}
    if mode==0: checks['solid']=all(near(v,low) for v in p)
    elif mode==1: checks['vertical']=near(tl,tr) and near(bl,br) and near(tl,mix(.9),15) and near(bl,mix(.1),15)
    elif mode==2: checks['horizontal']=near(tl,bl) and near(tr,br) and near(tl,mix(.1),15) and near(tr,mix(.9),15)
    else:
        checks['radial']=all(a-b>35 for a,b in zip(outer,inner)) and near(tl,tr,12) and near(bl,br,12)
        checks['corner_range']=all(near(v,high,12) for v in p[:4]) if mode==3 else all(all(a<b-10 for a,b in zip(v,high)) for v in p[:4])
    gold=0
    for row in rows[y0:y1+1]:
        for x in range(x0,x1+1):
            r,g,b=row[x*c:x*c+3]
            gold+=r-b>40 and g-b>20
    checks['geometry_visible']=gold/((x1-x0+1)*(y1-y0+1))>.015
    return {'mode':mode,'bounds':[x0,y0,x1,y1],'samples':p,'checks':checks,'pass':all(checks.values())}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive',type=Path)
    parser.add_argument('--output',type=Path,default=Path('bg07_evidence.json'))
    args=parser.parse_args()
    with zipfile.ZipFile(args.archive) as z:
        results=[check(z.read(f'{i}.png'),i) for i in range(5)]
    ok=all(r['pass'] for r in results)
    args.output.write_text(json.dumps({'pass':ok,'results':results},indent=2)+'\n',encoding='utf-8')
    for r in results:
        print(f"BG07_MODE_{r['mode']} {'PASS' if r['pass'] else 'FAIL'} {r['checks']}")
    print('BG07_SCREENSHOTS_PASS' if ok else 'BG07_SCREENSHOTS_FAIL')
    return 0 if ok else 1


if __name__=='__main__':
    raise SystemExit(main())
