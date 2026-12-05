# PRECISION-03E — Integer kinds in data access helpers

Use ip for existing 32-bit array indices, status/type results and cell type arrays; use id for the existing 64-bit MultiBlock overloads and count. Preserve both MultiBlock overloads and the existing C ABI. MultiBlock is not a vtkIdType API in native VTK; the existing wrapper's 64-bit overload is retained for compatibility, not a claim of native 64-bit block capacity. EnSight helper remains limited to the existing 32-bit bridge. No new methods or exports.

Five modified modules compiled with GNU Fortran against existing dependency modules, using the default free-form line length. Windows rebuild and 83-test regression pending. Full clean build and final audit remain pending.
