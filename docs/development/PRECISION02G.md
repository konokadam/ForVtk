# PRECISION-02G — PVD timestep

PVD metadata uses the central `rp` kind. The CMake PVD target depends on the existing core Fortran target; the precision module is not compiled twice. The existing XML serialization format and public helper names are retained. A new regression checks default values, kind, and metadata roundtrip.

GNU standalone compilation and execution passed with rp=real64. Full Windows CMake build and CTest are pending. The existing 17-significant-digit XML format is retained; real128 roundtrip is not certified. No C ABI or native IDE source list changes.
