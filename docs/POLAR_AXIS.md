# Polar Axis / Polar eksenler

EN: `vtkPolarAxesActor` draws polar axes in the XY plane, including circular and elliptical sectors. It extends `vtkActor` and uses the existing renderer and camera bindings. Included in v0.1.6-beta.

TR: `vtkPolarAxesActor` XY düzleminde dairesel veya eliptik sektörlerin polar eksenlerini çizer. `vtkActor` sınıfından türetilir; mevcut renderer ve kamera bindinglerini kullanır. v0.1.6-beta kapsamındadır.

```fortran
call polar%New()
call polar%SetPole([0._rp, 0._rp, 0._rp])
call polar%SetMaximumRadius(10._rp)
call polar%SetMinimumRadius(0._rp)
call polar%SetRange([0._rp, 10._rp])
call polar%SetMinimumAngle(0._rp)
call polar%SetMaximumAngle(90._rp)
call polar%SetRatio(1._rp)
call polar%SetCamera(camera)
call renderer%AddActor(polar)
```

## Geometry and grid / Geometri ve grid

EN: Pole takes three values; Range takes two. Angles are in degrees. Ratio controls the ellipse shape. Requested axis counts use `integer(id)`; spacing and geometry use `real(rp)`. Requested counts and spacing are not guaranteed rendered tick counts. Log, radial gridlines, polar arc gridlines and tick matching are configurable.

TR: Pole üç, Range iki değer alır. Açılar derece cinsindendir. Ratio elips biçimini belirler. İstenen eksen sayıları `integer(id)`, aralık ve geometri `real(rp)` kullanır. İstenen sayılar çizilen bölüntü sayısını garanti etmez. Logaritmik ölçek, radyal grid, polar yaylar ve bölüntü eşleştirme ayarlanabilir.

## Visibility and labels / Görünürlük ve etiketler

EN: Independent visibility for polar axis, title, labels, radial axes, arcs and major/minor ticks. Configure `PolarAxisTitle`, `PolarLabelFormat`, `RadialAngleFormat`, `RadialUnits`, `ScreenSize`, title/label/exponent offsets and locations, and TickLocation.

TR: Polar eksen, başlık, etiket, radyal eksen, yay ve ana/ara bölüntüler bağımsız gösterilebilir. Başlık, sayı ve açı formatları, açı birimi, ekran boyutu, metin ofsetleri ve konumları ayarlanabilir.

## Styling / Biçimlendirme

EN: Five `vtkProperty` and four `vtkTextProperty` objects control line and text appearance. Major tick sizes and thicknesses, minor/major ratios and radius ratio are independently configurable.

TR: Beş `vtkProperty` ve dört `vtkTextProperty` nesnesi çizgi ve metin görünümünü ayarlar. Ana bölüntü boyutları ve kalınlıkları, ara/ana oranları ve yarıçap oranı ayarlanabilir.

```fortran
call polar%GetPolarAxisProperty(line)
call line%SetLineWidth(2._rp)
call polar%GetPolarAxisTitleTextProperty(text)
call text%SetFontSize(20_ip)
call polar%SetPolarLabelFormat('{:.2f}')
```

## Ownership / Nesne sahipliği

EN: Camera and property getters retain native references. Property setters ignore null handles. Delete releases the wrapper's reference; inherited actor operations remain available.

TR: Kamera ve property getter metotları native referans tutar. Property setter metotları boş handle değerlerini işleme almaz. Delete wrapper referansını bırakır; kalıtılan aktör metotları kullanılabilir.

[Example / Örnek](../examples/example_polar_axes.f90): circular and elliptical 90-degree sectors in separate viewports / ayrı viewportlarda dairesel ve eliptik 90 derece sektörler. · [API](CLASS_METHOD_MATRIX_TR_EN.md)
