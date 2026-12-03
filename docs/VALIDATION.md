# Validation / Doğrulama

TR: Windows x64/ifx 2025.2.1/VTK 9.6: 24 örnek hedefi derlendi, 12 XML ve 6 ownership testi geçti; önceki beta paketinde 322 üretim ve 13 test export ismi doğrulandı. Önceki görsel ve veri doğrulamasında: altı öğretici veri testi, yedi metadata aralığı ve iki GUI doğrulaması geçti. Export isimleri tam ABI tip denetimi değildir. FBS-1.0 tam sertifikasyonu veya upstream kapsam yüzdesi iddia edilmez. VTI öğreticisi eksen hizalı; VTR/VTS sıfır başlangıçlı extent; VTM seçili yapraklar ve alanlar. Nonnumeric ve büyük int64 dizileri için kayıpsız genel karşılaştırma garanti edilmez. Temiz beta paketinde SDK kurulumu ve bağımsız consumer çalıştırması PASS; 12 XML ve 6 ownership testi de PASS.

EN: Windows x64/ifx 2025.2.1/VTK 9.6: 24 example targets built, 12 XML and 6 ownership tests passed; the earlier beta package verified 322 production and 13 test export names. Earlier visual and data validation passed six tutorial data checks, seven metadata ranges and two GUI checks. Export names are not full ABI signature verification. No complete FBS-1.0 certification or upstream coverage percentage is claimed. VTI tutorial is axis-aligned; VTR/VTS assume zero-start extents; VTM uses selected leaves and arrays. General lossless comparison of nonnumeric and large int64 arrays is not guaranteed. The clean beta package passed SDK installation and independent consumer execution from the clean beta package, along with 12 XML and 6 ownership tests.

## Publication cleanup / Yayın temizliği

TR: 1 Aralık 2026: 56 üretim ABI sembolü yeniden adlandırıldı; eski isimler için uyumluluk aliasları sağlanmadı. Önceden derlenmiş uygulamalar yeniden derlenmelidir. Temiz derleme 43/43, XML 12/12 ve nesne sahipliği 6/6 geçti. Nihai doğrulamada 322 üretim ve 13 test export sayısı, altı öğretici veri testi ve GUI dönüşü, kontur/PVD görsel kontrolü, SDK kurulumu ve bağımsız tüketici derleme/çalıştırma testi başarılı oldu. Son regresyon 18/18 geçti. SDK çalışma zamanı tamamen izole edilmedi. [FBS-1.0 taslağı](FBS-1.0_SPECIFICATION.md) tam uyumluluk sertifikası değildir.

EN: December 1, 2026: 56 production ABI symbols were renamed without compatibility aliases. Previously compiled applications must be rebuilt. Clean build 43/43, XML 12/12 and ownership 6/6 passed. Final validation passed the production (322) and test (13) export counts, six tutorial data checks and GUI returns, contour/PVD visual checks, SDK installation and independent consumer build/execution. The final regression passed 18/18 tests. The SDK runtime environment was not fully isolated. The [FBS-1.0 draft](FBS-1.0_SPECIFICATION.md) is not a full compliance certification.

## Background, Threshold and Reflection / Arka plan, eşik ve yansıma

TR: 3 Aralık 2026: Background ve Threshold için native VS ve GNU OOP kontrolü, 376 export eşitliği PASS. Reflect için Windows CMake/IFX 33/33 CTest PASS; beş Reflect testi ve kullanıcı görsel onayı PASS. Native VS 9/9, GNU 96 kaynak ve genel OOP testi PASS. Üç derleme altyapısında 388 export ismi eşit; isim eşitliği tam ABI doğrulaması değildir.

EN: December 3, 2026: Background and Threshold native VS and GNU OOP checks and 376-export parity passed. Reflection Windows CMake/IFX 33/33 CTest, five Reflection tests and user visual acceptance passed. Native VS rebuild 9/9, GNU 96 sources and general OOP probe passed. All three build systems have identical 388 export names; name parity is not full ABI validation.

## Axis validation / Eksen doğrulaması (2026-12-03)

TR: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6,42 s; AXIS_VISUAL_OPTIONS_PASS. 3B örnek FIX3 ve 2B örnek FIX2 görsel PASS. Native VS Release x64 Rebuild 9/9, GNU 102 kaynak ve genel OOP/offscreen dört render modu PASS. CMake, native VS ve Code::Blocks DLL export isimleri 729/729 eşit.

EN: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6.42 s; AXIS_VISUAL_OPTIONS_PASS. 3D FIX3 and 2D FIX2 examples passed visual checks. Native VS Release x64 rebuild 9/9, GNU 102 sources and general OOP/offscreen four render modes passed. Exact export name parity: 729 across CMake, native VS and Code::Blocks.

TR: GNU testi Axis'e özel değildir; export eşitliği tam ABI doğrulaması değildir. Kamera/ölçek çağrıları smoke test kapsamındadır. Yön oklarının harfleri kapalıdır; bazı açılarda etiket örtüşmesi mümkündür. vtkCoordinate ve vtkCaptionActor2D kapsam dışıdır.

EN: GNU probe is not Axis-specific; export name parity is not full ABI validation. Camera/scale calls are smoke-tested. Direction captions are disabled; label overlap may occur at some angles. vtkCoordinate and vtkCaptionActor2D are out of scope.
