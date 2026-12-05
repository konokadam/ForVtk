# PRECISION-04B — XML regression precision

Six XML roundtrip programs (VTU, VTP, VTR, VTS, VTI, VTM) use central rp for comparison tolerance and ip for local status values. The tolerance remains 1e-10; explicit conversion to c_double occurs at the existing C comparison boundary. BIND(C) declarations, test markers, fixtures and comparison logic are unchanged.

GNU Fortran syntax checks against the PRECISION-04A module set passed for all six programs. Windows build and CTest remain pending. Callback C kinds are intentional and unchanged. No claim of alternate kind support or full precision compliance is made.
