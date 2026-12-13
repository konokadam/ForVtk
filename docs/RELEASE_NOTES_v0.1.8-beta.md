# ForVtk v0.1.8-beta

## English

This source-only beta adds surface processing and numerical analysis workflows for Fortran applications using VTK 9.6.

- Read and write STL, extract a triangulated exterior from VTU, check ASCII and binary PLY colors, and convert OBJ to VTP while preserving normals and texture seams in the tested fixtures.
- Sample line profiles and PVD time histories, compute time-weighted statistics, surface flux and integrals, and compare point-based isovolumes with whole-cell selection.
- Compute velocity gradients, divergence, vorticity and Q. Export derived fields to VTU. Apply displacement vectors to a mesh.
- Use vtkPolyDataNormals for orientation and splitting, vtkFeatureEdges for edge classification, and vtkCubeAxesActor and vtkScalarBarActor for custom labels.

Windows x64 Release passed 132 standalone tests, 9 source consumer tests and 9 installed SDK consumer tests. The three build routes matched 1,099 DLL export names. GNU Fortran passed separate runtime checks. Rebuild applications with matching compiler modules and libraries. The Windows SDK uses Intel ifx. Install VTK and compiler runtimes separately.

## Türkçe

Bu beta sürümü, VTK 9.6 kullanan Fortran uygulamalarına yüzey işleme ve sayısal analiz özellikleri ekler. Dağıtım yalnızca kaynak kod içerir.

- STL okuyup yazabilir ve VTU ağının dış yüzeyini üçgenlere ayırabilirsiniz. ASCII ve ikili PLY renkleri ile OBJ–VTP dönüşümünde normallerin ve UV dikişlerinin korunması örnek verilerle sınandı.
- Çizgi profili ve PVD zaman geçmişi çıkarabilir, zaman ağırlıklı istatistikleri, yüzey akısını ve integralleri hesaplayabilirsiniz. Nokta verisinden üretilen izohacim ile tüm hücrelerin seçimini karşılaştırabilirsiniz.
- Hız gradyanı, diverjans, rotasyonel ve Q hesaplanabilir. Türetilen alanlar VTU olarak yazılabilir. Yer değiştirme vektörleri ağa uygulanabilir.
- vtkPolyDataNormals yüzey yönünü ve keskin kenarlardaki nokta ayrımını, vtkFeatureEdges kenar sınıflandırmasını destekler. vtkCubeAxesActor ve vtkScalarBarActor için özel etiketler eklendi.

Windows x64 Release ortamında 132 ana test, kaynak kodu kullanan 9 test ve kurulu SDK ile 9 test geçti. Üç derleme yolunda 1.099 DLL sembol adı eşleşti. GNU Fortran ile ayrıca çalışma zamanı testleri yapıldı. Uygulamaları aynı derleyiciyle üretilmiş modül ve kütüphanelerle yeniden derleyin. Windows SDK Intel ifx kullanır. VTK ve derleyici çalışma zamanı bileşenlerini ayrıca kurun.
