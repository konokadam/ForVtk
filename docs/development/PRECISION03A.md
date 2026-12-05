# PRECISION-03A — Array and point integer kinds

Public tuple and point IDs/counts use integer(id); component counts and indices use integer(ip). Existing default-width convenience overloads remain available at ip=int32. C ABI declarations remain unchanged; explicit conversions are applied at the boundary. No change to ownership or indexing.

Validation: GNU compilation of the three modules with existing object-handle dependencies and freshly compiled generic array ABI succeeded. Windows regression and full clean build remain pending. Alternate integer widths are not supported by this change.
