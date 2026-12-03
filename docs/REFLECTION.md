# Reflection

TR: vtkReflectionFilter ile X, Y, Z veya veri sınırlarına göre yansıma yapılır. Mevcut binding vtkUnstructuredGrid ile sınırlıdır.

EN: vtkReflectionFilter reflects across X, Y, Z or dataset bounds. The current binding is limited to vtkUnstructuredGrid.

[Example / Örnek](../examples/example_reflection.f90) · [Validation / Doğrulama](VALIDATION.md) · [API](CLASS_METHOD_MATRIX_TR_EN.md)

## Usage / Kullanım

```fortran
call filter%New()
call filter%SetInputData(input_grid)
call filter%SetPlaneToX()
call filter%SetCenter(0._rp)
call filter%CopyInputOn()
call filter%FlipAllInputArraysOn()
call filter%Update()
call filter%GetOutput(output_grid)
```

TR: CopyInputOff yalnız yansımayı üretir. Aktif vektör, normal ve tensörler FlipAllInputArraysOff iken de dönüşür. Aktif alan seçimi için public Fortran metotları henüz yoktur.

EN: CopyInputOff produces only the reflected mesh. Active vectors, normals and tensors are transformed even with FlipAllInputArraysOff. Public Fortran active-attribute selection methods are not yet available.

TR/EN: VTK 9.6, Windows IFX: 33/33 CTest PASS (2026-12-03); visual example accepted by user / görsel örnek kullanıcı tarafından onaylandı.

## Plane modes / Düzlem seçenekleri

`SetPlaneToX/Y/Z` with `SetCenter` selects a custom plane; `SetPlaneToXMin/YMin/ZMin/XMax/YMax/ZMax` selects dataset bounds. / Özel düzlem için SetCenter, veri sınırları için Min/Max metotları kullanılır.

`GetOutput` retains the output reference independently of the filter. / Çıktı referansı filtre silindikten sonra korunur.

Native VS and GNU integration pending / Native VS ve GNU entegrasyonu doğrulama bekliyor.
