# v0.1.6-beta source review (REL-01)

Static review of the supplied 447-file working-tree archive. No Windows build was performed in this review.

- 75 C++ source entries match CMake and native Visual Studio.
- 113 main Fortran sources match the native VS and Code::Blocks/GNU lists by filename. CMake additionally builds two separate PVD helper libraries, absent from those IDE lists; full feature parity is not established.
- Camera and interactor callbacks use interoperable C signatures, native observer tags and VTK-owned command objects. Callback context is borrowed and must remain valid until removal. This is a targeted review, not a complete ABI or lifetime audit.
- FBS-1.0 specification is explicitly draft.2, approval pending; no full compliance certification is claimed. Existing procedural PVD helpers are outside the native OOP API and require separate policy review.
- MIT LICENSE present; no compiled DLL, EXE, OBJ, MOD, LIB, PDB, O, A or ZIP files found in archive.
- CMake and README still identify v0.1.5-beta; version update deferred to REL-03.
- REL-02 extends the existing GNU probe with four existing camera/callback tests. Windows execution pending.
