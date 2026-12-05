# PRECISION-04A

Convert five examples and six ownership tests to vtk_precision_m kinds. Rename local id variables to element_id to avoid collision with the imported kind. Preserve callback and ABI tests. No C++ or build changes. GNU Fortran: all 133 source modules compiled from a fresh module directory; all 11 changed programs passed syntax checks. No linking or runtime validation performed. Windows regression pending. XML roundtrip tests and remaining default kinds are deferred to 04B.
