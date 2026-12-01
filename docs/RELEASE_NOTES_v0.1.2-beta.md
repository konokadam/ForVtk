# ForVtk v0.1.2-beta

## English

- Adds 231 named VTK 9.6 integer constants across six Fortran modules (cell types, data types, associations, attributes, mapper and property settings).
- Uses named constants in selected examples and corrects the tetrahedral example's reported mesh point count.
- Adds native C++/Fortran constant comparisons and installed SDK constant checks.
- Documents constant naming, integer kinds and upstream provenance in [VTK constants](VTK_CONSTANTS.md).

Development validation: 20 regression tests passed; all 231 constants passed native and installed SDK checks on Windows x64 with Visual Studio 2022, Intel ifx 2025.2.x and VTK 9.6. Offscreen and two interactive contour examples ran successfully. Final release build verification is separate.

Source-only beta; VTK and compiler runtimes are not bundled. This is not complete VTK coverage or full FBS certification.

## Türkçe

- Altı Fortran modülünde 231 isimlendirilmiş VTK 9.6 integer sabiti ekler (eleman ve veri türleri, ilişkilendirme, öznitelik, mapper ve property ayarları).
- Seçili örneklerde isimlendirilmiş sabitleri kullanır ve tetrahedral örneğin yazdırdığı nokta sayısını düzeltir.
- Native C++/Fortran sabit karşılaştırmalarını ve kurulu SDK sabit kontrollerini ekler.
- Sabit isimlerini, integer türlerini ve upstream kaynak bilgilerini [VTK sabitleri](VTK_CONSTANTS.md) belgesinde açıklar.

Geliştirme doğrulaması: Windows x64, Visual Studio 2022, Intel ifx 2025.2.x ve VTK 9.6 ile 20 regresyon testi, 231 native sabit ve kurulu SDK sabit kontrolü başarılıdır. Offscreen ve iki etkileşimli kontur örneği çalışmıştır. Son yayın derlemesi ayrıca doğrulanır.

Yalnızca kaynak kod içeren beta sürümüdür; VTK ve derleyici çalışma zamanı ikilileri dahil değildir. Tam VTK kapsamı veya tam FBS uygunluğu iddiası değildir.
