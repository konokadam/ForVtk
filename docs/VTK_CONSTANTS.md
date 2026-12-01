# VTK named constants / VTK isimlendirilmiş sabitleri

VTK 9.6 identifiers are exposed as public Fortran integer parameters. Use selective `use, only:` imports to avoid collisions between class scopes. Scoped C++ enums in vtkProperty retain their enum type name as a prefix. These constants do not imply that all corresponding class methods are bound.

VTK 9.6 sabitleri public Fortran integer parameter olarak sunulur. Sınıf kapsamları arasındaki çakışmaları önlemek için `use, only:` kullanın. vtkProperty kapsamlı enum adları tür ön ekini korur. Sabitlerin varlığı ilgili bütün metotların bağlandığı anlamına gelmez.

| Module | Constants |
|---|---:|
| `vtkCellType_m` | 67 |
| `vtkType_m` | 86 |
| `vtkDataObject_m` | 20 |
| `vtkDataSetAttributes_m` | 28 |
| `vtkMapper_m` | 18 |
| `vtkProperty_m` | 12 |
| Total | 231 |

```fortran
use vtkCellType_m, only: VTK_TETRA
use vtkMapper_m, only: VTK_SCALAR_MODE_USE_POINT_FIELD_DATA
use vtkProperty_m, only: VTK_SURFACE
```

Native values are checked by `test_native_enum_values` against the installed VTK headers. The installed SDK consumer independently checks the exported module constants. This is not a claim of complete VTK enum coverage or full FBS certification.

Native değerler kurulu VTK başlıklarına karşı `test_native_enum_values` ile sınanır. Kurulu SDK örneği dışa aktarılan modül sabitlerini ayrıca kontrol eder. Bu, tüm VTK enum kapsamının veya tam FBS uyumunun doğrulandığı anlamına gelmez.

## Upstream references / Kaynaklar

- [VTK source](https://gitlab.kitware.com/vtk/vtk): `vtkCellType.h`, `vtkType.h`, `vtkDataObject.h`, `vtkDataSetAttributes.h`, `vtkMapper.h`, `vtkProperty.h` and their included headers.

## Type mapping and naming / Tür eşleştirmesi ve isimlendirme

The first five modules use default Fortran integer parameters; vtkProperty_m uses integer(c_int). The validated ifx configuration uses 32-bit default integers. Nondefault integer-kind compiler options are not validated. Constants are compile-time values, not C ABI entry points. Equal numeric values may represent distinct native enum names or aliases.

İlk beş modül varsayılan integer, vtkProperty_m ise integer(c_int) kullanır. Doğrulanan ifx yapılandırmasında varsayılan integer 32 bittir. Varsayılan integer türünü değiştiren derleyici seçenekleri doğrulanmamıştır. Sabitler derleme zamanı değerleridir, C ABI giriş noktaları değildir.

| Native scoped name | Fortran name | Reason |
|---|---|---|
| `vtkProperty::Point2DShapeType::Round` | `Point2DShapeType_Round` | Preserve enum scope in a flat module |
| `vtkProperty::Point2DShapeType::Square` | `Point2DShapeType_Square` | Preserve enum scope in a flat module |
| `vtkProperty::LineJoinType::RoundCapRoundJoin` | `LineJoinType_RoundCapRoundJoin` | Preserve enum scope in a flat module |
| `vtkProperty::LineJoinType::MiterJoin` | `LineJoinType_MiterJoin` | Preserve enum scope in a flat module |
| `vtkProperty::LineJoinType::NoJoin` | `LineJoinType_NoJoin` | Preserve enum scope in a flat module |

## Header provenance / Başlık kökeni

SHA-256 hashes of the six supplied installed VTK headers used during development (not hashes of independently retrieved upstream files). Transitive headers were not included in the supplied snapshot; their hashes remain unverified.

| Header | SHA-256 |
|---|---|
| `vtkCellType.h` | `6f16972ddbf84a2cf7cbff63b1deca2908818ade37828a422fa1fa017d584138` |
| `vtkDataObject.h` | `cfa18604ac2fc6b62687d395cf80b2ac6b82202735989a6ebe666375c6f15d3f` |
| `vtkDataSetAttributes.h` | `2442c9c501349a72761bcf72d0e1bd87952e26eb1aec199a07563dbc443f7603` |
| `vtkMapper.h` | `2d21a8e029e0ae07412d42e0621d56933688671eeec9e4be9fb8fa67ee964ba5` |
| `vtkProperty.h` | `7a298adf02b868c05fd746a0c408b3eb0a659e89725193a494b9b3a411d8cbba` |
| `vtkType.h` | `c6d173037f203bab6435d6e502c7b20285703b9890c9b977d1e733d0463832fd` |

Upstream copyright: Copyright (c) Ken Martin, Will Schroeder, Bill Lorensen. See [VTK license](https://gitlab.kitware.com/vtk/vtk/-/blob/v9.6.0/Copyright.txt). Full applicable notice review remains required before publication.
