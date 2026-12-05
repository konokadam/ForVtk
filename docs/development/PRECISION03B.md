# PRECISION-03B — Dataset topology

Public dataset counts and point/cell identifiers use `integer(id)`; cell type, association and status use `integer(ip)`. Cell type constants retain their original values. Existing default-width index overloads are retained with `ip` (currently int32). C ABI declarations are unchanged; connectivity output uses a native temporary array before copying to the public array. No new class or method is introduced. The current source has no standalone vtkCellArray binding; connectivity is exposed through vtkUnstructuredGrid and vtkPolyData.

Validation: four modified modules compiled with GNU Fortran against existing dependency modules. Windows build and 83-test regression pending. Alternate integer widths and full clean builds are not validated.
