# v0.1.8-beta validation / Doğrulama

Windows x64 Release · Visual Studio 2022 · Intel ifx · VTK 9.6

| Run / Çalışma | Passed / Geçti | Skipped / Atlandı |
|---|---:|---:|
| Standalone CTest | 132/132 | 0 |
| SOURCE consumer | 9/9 | 0 |
| SDK consumer | 9/9 | 0 |

The two consumer runs execute the same nine cases. The standalone suite includes normal and negative XML tests for VTU, VTP, VTR, VTS, VTI and VTM. These results cover the clean build inputs. Packaging and documentation followed the run.

İki tüketici koşusu aynı dokuz testi çalıştırır. Ana test grubu VTU, VTP, VTR, VTS, VTI ve VTM için normal ve olumsuz XML senaryolarını içerir. Sonuçlar temiz derleme girdilerini kapsar. Paketleme ve belgelendirme daha sonra yapıldı.

## Consumer tests / Tüketici testleri

After the README build and install steps, run the following in PowerShell from the source root. Set VTK_BIN to the directory containing the VTK DLLs. Use a fresh build directory for each mode.

README derleme ve kurulum adımlarından sonra kaynak kökünde PowerShell ile çalıştırın. VTK_BIN için VTK DLL dizinini kullanın. Her kip için ayrı, temiz bir derleme dizini seçin.

```powershell
cmake -S tests/consumer -B check-source -G "Visual Studio 17 2022" -A x64 -T fortran=ifx -DMODE=SOURCE "-DCORE=$PWD" "-DVTK_DIR=C:/Program Files (x86)/VTK/lib/cmake/vtk-9.6" "-DVTK_BIN=C:/Program Files (x86)/VTK/bin"
cmake --build check-source --config Release
ctest --test-dir check-source -C Release --output-on-failure --no-tests=error
cmake -S tests/consumer -B check-sdk -G "Visual Studio 17 2022" -A x64 -T fortran=ifx -DMODE=SDK "-DCORE=$PWD" "-DForVtk_DIR=$PWD/sdk/lib/cmake/ForVtk" -DEXPECTED_RELEASE=0.1.8-beta "-DVTK_BIN=C:/Program Files (x86)/VTK/bin"
cmake --build check-sdk --config Release
ctest --test-dir check-sdk -C Release --output-on-failure --no-tests=error
```

## Scope / Kapsam

- CMake, Visual Studio and Code::Blocks produced identical sets of 1,099 exported DLL names. The active Fortran targets declare 1,078 distinct external names in 123 sources. GNU compiled 121 main sources plus the two PVD sources separately. Export comparison alone cannot establish signature compatibility.
- CMake, Visual Studio ve Code::Blocks ile 1.099 DLL sembol adı eşleşti. Etkin Fortran hedeflerindeki 123 kaynak 1.078 ayrı dış ad bildiriyor. GNU ile 121 ana kaynak ve ayrıca iki PVD kaynağı derlendi. Sembol karşılaştırması tek başına imza uyumluluğunu kanıtlamaz.
- FBS-1.0 review covered selected type-bound names, precision, registration and ownership of returned objects. The draft includes proposals. Full conformance and nondefault precision configurations remain unverified.
- FBS-1.0 incelemesi seçili metot adlarını, hassasiyeti, referans kaydını ve döndürülen nesnelerin sahipliğini kapsadı. Taslakta öneriler de bulunuyor. Tam uygunluk ve varsayılan dışındaki hassasiyetler doğrulanmadı.
- The 27 historical source files outside the active CMake targets remain available for continuity. Tests do not establish their runtime behavior.
- Etkin CMake hedefleri dışında kalan 27 eski kaynak dosyası uyumluluk için korunmuştur. Bu dosyaların çalışma zamanı davranışı sınanmadı.
