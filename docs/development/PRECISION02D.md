# PRECISION-02D — Dataset and structured geometry

Baseline: v0.1.6-beta plus PRECISION-01 through 02C. The reported 02C regression passed 82/82 in 11.68 s.

- vtkDataSet: GetPoint and ForVtkGetScalarValue, including default-integer overloads, use real(rp) outputs; native temporaries retain real(c_double). Failed reads return zero and false.
- vtkStructuredBase: SetOrigin and SetSpacing use real(rp) with explicit conversion at the ABI boundary.
- vtkImageData: GetOrigin and GetSpacing use real(rp) outputs with native temporaries.
- No C++ or C ABI changes. Integer types remain unchanged.

GNU Fortran compilation of the three changed modules passed against existing dependency modules. Windows runtime regression and alternate rp configurations remain unverified. ForVtkStructured*, ForVtkVTUVTPContourVisual and ForVtkEnSightGoldVariables helper APIs require separate review; this patch does not close the real API audit.
