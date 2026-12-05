# PRECISION-02F — final real-kind review

Baseline: PRECISION02D_SOURCE plus PRECISION02E_PATCH. User regression: 82/82.

- ArraySelection, ContourOptions and ScalarRange use rp rather than real64.
- vtkDataExtraction uses rp for local coordinate buffers passed to public getters.
- PVDCollection public timestep remains real(8) pending separate CMake-only target dependency review; not a native VTK API. Do not claim complete real-kind closure until resolved.
- C ABI declarations and native temporary buffers remain unchanged.
- GNU compilation of four modified modules against existing module files passed; full build and runtime pending.
- Integer kinds, examples, alternate rp configurations and automated semantic audit remain pending.
