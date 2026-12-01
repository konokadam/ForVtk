# ForVtk tutorials / Öğretici örnekler

TR: Her örnek dosyayı okur, seçili verileri Fortran dizilerine aktarır, bağımsız nesne oluşturur, yazar ve yeniden okur. Temperature 10 artırılır. `gui` görselleştirir, `nogui` yalnızca veri denetimi yapar. Çıktı için yazılabilir ayrı bir yol seçin. VTI eksen hizalıdır; VTR/VTS sıfır başlangıçlı extent ile sınırlıdır. VTM dokuz ayrı yaprak görünümü sunar. Bunlar genel kayıpsız kopyalayıcı değildir.

EN: Each tutorial reads, extracts selected arrays, rebuilds independently, writes and reloads. Temperature increases by 10. Use `gui` for visualization or `nogui` for data checks. Choose a separate writable output path. VTI is axis-aligned; VTR/VTS assume zero-start extents. VTM displays nine individual leaf views. These are not general lossless copiers.

Build / Derleme: configure the root CMake project with `-DFORVTK_BUILD_TUTORIALS=ON`, then build the desired target. Run from the source root, for example (Windows Release):

```powershell
& <build>/bin/Release/example_unstructured_grid.exe examples/tutorials/data/unstructured_grid.vtu output.vtu gui
```

Targets and input files / Hedefler ve girdiler:
- `example_unstructured_grid` — `data/unstructured_grid.vtu`
- `example_polydata` — `data/polydata.vtp`
- `example_rectilinear_grid` — `data/rectilinear_grid.vtr`
- `example_structured_grid` — `data/structured_grid.vts`
- `example_image_data` — `data/image_data.vti`
- `example_multiblock` — `data/multiblock.vtm`
