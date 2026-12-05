# Validation / Doğrulama

Validated environment / Doğrulanan ortam: Windows 10 x64, Release, VTK 9.6, Intel ifx 2025.2.1 and MSVC; GNU Fortran via Code::Blocks.

| Scope / Kapsam | v0.1.5-beta | v0.1.6-beta |
|---|---:|---:|
| CMake CTest | 48/48 | 82/82 |
| DLL export name parity (three build routes) / Üç derleme yolunda export adı eşitliği | 729 | 1000 |
| GNU source compilation / GNU kaynak derlemesi | 102 | 113 |
| GNU general OOP/offscreen smoke test / Genel OOP testi | PASS | PASS |

EN: The GNU smoke test is not Axis-, Polar Axis- Clip- or Slice-specific. Export name parity is not full ABI signature validation. No complete FBS-1.0 certification or upstream coverage percentage is claimed. The SDK runtime was not fully isolated. Previously compiled applications using the renamed legacy ABI symbols must be rebuilt.

TR: GNU temel çalışma testi Axis, Polar Axis, Clip veya Slice'a özel değildir. Export adı eşitliği tam ABI imza doğrulaması değildir. Tam FBS-1.0 sertifikasyonu veya upstream kapsam yüzdesi iddia edilmez. SDK çalışma ortamı tamamen izole edilmemiştir. Yeniden adlandırılan eski ABI sembollerini kullanan uygulamalar yeniden derlenmelidir.

EN: VTI tutorial assumes axis alignment; VTR/VTS assume zero-start extents; VTM uses selected leaves and arrays. General lossless comparison of nonnumeric and large int64 arrays is not guaranteed. Camera directions, vectors, projection and keyboard callbacks passed on ifx and GNU.

TR: VTI öğreticisi eksen hizalıdır; VTR/VTS sıfır başlangıçlı extent kullanır; VTM seçili yaprak ve dizileri kapsar. Sayısal olmayan ve büyük int64 dizilerinin genel kayıpsız karşılaştırması garanti edilmez. Kamera yönleri, vektörleri, projeksiyon ve klavye callback testleri ifx ve GNU ile başarılı.

EN: The two separate PVD Fortran helper libraries are built by CMake, not by the native IDE main-library source lists. Full native VS rebuild summary and mouse interaction-specific evidence were not supplied.

TR: İki ayrı PVD Fortran yardımcı kütüphanesi CMake ile derlenir; native IDE ana kütüphane listelerinde yoktur. Tam native VS rebuild özeti ve fare etkileşimine özel kanıt paylaşılmadı.

[Detailed evidence / Ayrıntılı kanıtlar](development/TEST_EVIDENCE.md) · [FBS draft / FBS taslağı](FBS-1.0_SPECIFICATION.md)
