# v0.1.7-beta

## English

- Central public numeric kinds: `rp=real64`, `ip=int32`, `id=int64`; native C ABI kinds retained at interoperability boundaries. Rebuild consumers against the new Fortran modules.
- Cleaner tutorial output; PVD collection precision regression added and module dependencies corrected in native IDE projects.
- Evidence before final candidate: CTest 83/83 (15.16 s after 06F-C); precision lexical baseline 247 files, 1719 occurrences, no differences. Native VS and Code::Blocks rebuilds 9/9 each before 06F-C; GNU 113 main sources and 1000 export names matched across build routes before 06F-C. Final clean candidate: CTest 83/83 (12.55 s), native VS 9/9, Code::Blocks scripts (bridge, 113 GNU sources, PVD, six XML examples) PASS; 1000 export names match across all three routes. Code::Blocks GUI workspace was verified in the development tree only.
- Clip, Slice, Background, Threshold, camera directions and multicomponent data visual/numeric checks passed before 06F-C. Mouse-specific verification not supplied.
- PVD collection has separate native IDE targets; PVD viewer API remains a separate CMake target. Six auxiliary modules modified in 06F-B are outside the main build list; standalone runtime coverage is incomplete.
- Only the default precision configuration is validated. Lexical audit is not semantic certification; export name parity is not full ABI signature validation. FBS-1.0 draft.2 is not ratified or fully certified.

## Türkçe

- Merkezi public sayısal türler: `rp=real64`, `ip=int32`, `id=int64`; C ABI sınırlarında native türler korunur. Kullanıcı uygulamaları yeni Fortran modülleriyle yeniden derlenmelidir.
- Öğretici çıktıların sadeleştirilmesi, PVD precision regresyon testi ve native IDE modül bağımlılıklarının düzeltilmesi.
- Nihai aday öncesi kanıt: CTest 83/83 (06F-C sonrası 15,16 sn); sözcüksel precision baseline 247 dosya, 1719 kullanım, fark yok. 06F-C öncesi native VS ve Code::Blocks 9/9, GNU 113 ana kaynak, üç derleme yolunda 1000 export adı eşitliği. Nihai temiz aday: CTest 83/83 (12,55 sn), native VS 9/9, Code::Blocks betikleri (köprü, 113 GNU kaynak, PVD, altı XML örneği) PASS; üç yolda 1000 export adı eşit. Code::Blocks GUI workspace yalnızca geliştirme dizininde doğrulandı.
- Clip, Slice, Background, Threshold, kamera yönleri ve çok bileşenli veri görsel/sayısal kontrolleri 06F-C öncesinde başarılı. Fareye özel doğrulama paylaşılmadı.
- PVD collection ayrı native IDE hedeflerine sahiptir; PVD viewer API ayrı CMake hedefidir. 06F-B kapsamındaki altı yardımcı modül ana derleme listesi dışındadır; bağımsız çalışma zamanı kapsamı eksiktir.
- Yalnızca varsayılan precision yapılandırması doğrulandı. Sözcüksel denetim semantik sertifikasyon, export adı eşitliği tam ABI imza doğrulaması değildir. FBS-1.0 draft.2 onaylanmış veya tam sertifikalandırılmış değildir.
