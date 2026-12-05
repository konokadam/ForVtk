# PRECISION-02E

Source baseline: user-supplied PRECISION02D source archive, regression 82/82.
Seven supplemental procedural helper modules now use real(rp) for public real arguments. Native C interfaces retain c_double; inputs are explicitly converted and output buffers are converted on success. Existing helper names, integer arguments and ownership are unchanged.

GNU compilation of seven changed modules succeeded using existing dependency modules and a freshly compiled structured format module. This is not a full clean build or runtime test. Some legacy helpers may not be included in the default build targets. Alternate rp configurations and exhaustive public API audit remain pending. No C++ or build manifest changes.
