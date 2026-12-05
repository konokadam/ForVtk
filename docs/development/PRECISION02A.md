# PRECISION-02A — Contour and mapper real API

Public real arguments/results use `rp`; C interfaces retain `c_double`.
Scope: vtkContourFilter SetValue/GetValue/GenerateValues, vtkPolyDataMapper SetScalarRange, vtkDataSetMapper SetScalarRange/GetScalarRange. Integer declarations are intentionally unchanged. No C++ changes or export additions. Other real APIs and helper modules remain to be reviewed.

Validation: rebuild and run all 82 existing CTest tests. Alternate precision support is not established by this patch.
