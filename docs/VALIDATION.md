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

EN: For v0.1.6-beta, the two separate PVD Fortran helper libraries were outside the native IDE main-library source lists. Full native VS rebuild summary and mouse interaction-specific evidence were not supplied for that release.

TR: v0.1.6-beta için iki ayrı PVD yardımcı kütüphanesi native IDE ana kaynak listelerinin dışındaydı. O sürüm için tam native VS rebuild özeti ve fare etkileşimine özel kanıt paylaşılmadı.

[Detailed evidence / Ayrıntılı kanıtlar](development/TEST_EVIDENCE.md) · [FBS draft / FBS taslağı](FBS-1.0_SPECIFICATION.md)

## v0.1.7-beta candidate / Yayın adayı

See / Bkz. [release notes](RELEASE_NOTES_v0.1.7-beta.md). Final source candidate: CTest 83/83 (12.55 s); native VS rebuild 9/9; Code::Blocks build scripts: bridge, 113 GNU sources, PVD and six XML examples PASS. All three DLL export name sets match (1000). Code::Blocks GUI workspace rebuild passed in the development tree, not independently in the extracted candidate.

Nihai kaynak adayı: CTest 83/83 (12,55 sn); native VS 9/9; Code::Blocks betikleri: köprü, 113 GNU kaynak, PVD ve altı XML örneği PASS. Üç DLL export adı kümesi eşit (1000). Code::Blocks GUI workspace derlemesi geliştirme dizininde başarılı; açılan adayda bağımsız olarak doğrulanmadı.
