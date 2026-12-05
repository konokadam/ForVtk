# PRECISION-06C-FIX1

The Code::Blocks PVD target and standalone GNU PVD probe now consume the main GNU Fortran precision module. The workspace declares the PVD dependency; direct scripts build the main target if the module is missing. Clean and rebuild the main target after compiler or precision changes. No Fortran or ABI changes. Windows PowerShell and Code::Blocks validation pending.
