<p align="center">
  <img src="../assets/ForVtk.webp" alt="ForVtk logo" width="720">
</p>

[English](../README.md) | Türkçe

# ForVtk v0.1.2-beta

VTK 9.6 için nesne yönelimli Fortran binding. Native VTK isimleri önceliklidir; ForVtk önekli yardımcılar projeye özgüdür.

## VTK Hakkında

ForVtk, bilimsel görselleştirme, görüntü işleme ve hesaplamalı geometri için geliştirilmiş açık kaynaklı Visualization Toolkit (VTK) kütüphanesinin bağımsız bir Fortran binding projesidir. VTK veya Kitware’in resmî bir bileşeni değildir.

- [Resmî web sitesi](https://vtk.org/)
- [Kaynak kodu deposu](https://gitlab.kitware.com/vtk/vtk)
- [İndirme sayfası](https://vtk.org/download/)
- [Dokümantasyon](https://docs.vtk.org/)
- [C++ API referansı (nightly)](https://vtk.org/doc/nightly/html/)
- [Örnekler](https://examples.vtk.org/)

Nightly API referansı, doğrulanan VTK 9.6 sürümünden farklılık gösterebilir.

## Yetenekler

- VTK 9.6 için nesne yönelimli Fortran API; özgün VTK sınıf ve metot adlarına öncelik.
- VTU, VTP, VTR, VTS, VTI ve VTM seri XML okuma/yazma.
- Geometri, topoloji, PointData ve CellData erişimi; seçili alanların Fortran dizilerine aktarılması ve bağımsız veri setlerinin oluşturulması.
- Mesh, kontur, scalar bar, lookup table, etkileşimli görüntüleme ve PVD zaman serisi örnekleri.
- 24 ana örnek hedefi ve bir bağımsız SDK örneği.

## VTK isimlendirilmiş sabitleri

Altı modülde 231 VTK 9.6 sabiti public Fortran integer parameter olarak sunulur. Değerler native C++ başlıklarıyla karşılaştırılmış ve kurulu SDK üzerinden doğrulanmıştır.

| Modül | Sabit sayısı |
|---|---:|
| `vtkCellType_m` | 67 |
| `vtkType_m` | 86 |
| `vtkDataObject_m` | 20 |
| `vtkDataSetAttributes_m` | 28 |
| `vtkMapper_m` | 18 |
| `vtkProperty_m` | 12 |

```fortran
use vtkCellType_m, only: VTK_TETRA
use vtkMapper_m, only: VTK_SCALAR_MODE_USE_POINT_FIELD_DATA
use vtkProperty_m, only: VTK_SURFACE
```

Ayrıntılar: [VTK sabitleri](VTK_CONSTANTS.md). İsim çakışmalarını önlemek için seçici `use, only:` kullanın. Bu liste tüm VTK enum veya metot kapsamını temsil etmez.

## Kütüphane mimarisi

Fortran uygulaması, derleyiciye özgü `forvtk_fortran.lib` static library ve `.mod` dosyalarını kullanır. C++ köprüsü `forvtk.dll` ve import library üzerinden ayrı kurulan VTK kütüphanelerine bağlanır. Bu sürümde doğrulanmış yol CMake + Visual Studio + Intel ifx Release x64 yapılandırmasıdır.

## Kurulum ve derleme

Windows x64, Visual Studio 2022 C++ araçları, Intel ifx 2025.2.x, CMake 3.24+ ve uyumlu MSVC ile derlenmiş VTK 9.6 gerekir. Intel/Visual Studio ortamını başlatın; yolları kurulumunuza göre değiştirin. Komutları kaynak kökünde çalıştırın. VTK ve derleyici çalışma zamanı DLL dosyaları ayrıca edinilmelidir.

```powershell
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DVTK_DIR="C:/Program Files (x86)/VTK/lib/cmake/vtk-9.6" -T "fortran=ifx" -DFORVTK_ENABLE_RELEASE_INSTALL=ON
cmake --build build --config Release
$env:Path = "$PWD\build\bin\Release;C:\Program Files (x86)\VTK\bin;" + $env:Path
ctest --test-dir build -C Release --output-on-failure
.\build\bin\Release\example_unstructured_grid.exe examples/tutorials/data/unstructured_grid.vtu output.vtu nogui
cmake --install build --config Release --prefix "$PWD/sdk"
cmake -S examples/sdk_consumer -B consumer-build -G "Visual Studio 17 2022" -A x64 -T "fortran=ifx" -DCMAKE_PREFIX_PATH="$PWD/sdk"
cmake --build consumer-build --config Release
$env:Path = "$PWD\sdk\bin;C:\Program Files (x86)\VTK\bin;" + $env:Path
.\consumer-build\Release\forvtk_installed_sdk_smoke.exe
```

## Kapsam

VTU, VTP, VTR, VTS, VTI, VTM seri XML okuma/yazma. Altı öğretici örnek seçili dizileri Fortran'a aktarır, bağımsız nesne oluşturur, yazar ve yeniden okur. Görselleştirme için `gui` kullanın. [Örnekler](EXAMPLES.md), [sınıf envanteri](CLASS_METHOD_MATRIX_TR_EN.md), [doğrulama](VALIDATION.md). SDK Windows Release ve derleyiciye özgüdür; uyumlu ifx modülleri gerekir. Linux/GFortran doğrulanmadı. Legacy ve paralel formatlar doğrulanmış yayın kapsamı dışındadır. VTK indeksleri sıfır tabanlıdır. Özgün ForVtk katkıları MIT lisanslıdır.

## Fortran Binding Standard (FBS-1.0)

ForVtk, C ve C++ kütüphaneleri için tutarlı ve özgün API semantiğine sadık Fortran binding'leri geliştirmeyi amaçlayan **Fortran Binding Standard (FBS-1.0)** taslağına mümkün olduğunca uyularak geliştirilmiştir. Standart; özgün API isimlendirmesini, nesne yönelimli tasarımı, birlikte çalışabilirliği, nesne sahipliğini ve yaşam süresi semantiğini önceliklendirir.

[FBS-1.0 spesifikasyonu](FBS-1.0_SPECIFICATION.md), diğer Fortran binding geliştiricilerine açık bir teknik başvuru kaynağı olarak sunulmaktadır. ForVtk ve FBS-1.0 gelişmeye devam etmektedir; taslağın tüm hükümlerine tam uyumluluk iddia edilmemektedir.

## Teşekkür ve yapay zekâ destekli geliştirme

ForVtk, ChatGPT (OpenAI) yardımıyla geliştirilmiştir. ChatGPT; mimari, Fortran binding’leri, C++ birlikte çalışabilirliği, kod üretimi, hata giderme, test ve dokümantasyon süreçlerine katkı sağlamıştır. Proje geliştiricisi hedefleri, tasarım kararlarını, teknik gereksinimleri, doğrulama ve yayın yönetimini yönlendirir.
