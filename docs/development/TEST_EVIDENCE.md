# Test evidence / Test kanıtları

2026-12-03: REF-05B six scenarios PASS; reflection 5/5; full CTest 33/33, 4.04 s. Windows VTK 9.6 / IFX.

2026-12-03: REF-06 example built with zero errors/warnings; input=5 output=10; render returned; example completed; user visual acceptance; CTest 33/33, 3.95 s.

2026-12-03: REF-07 native VS rebuild 9/9; exact export name parity 388/388 for both native VS and Code::Blocks against CMake. GNU 96 modules and general OOP probe PASS.

Background screenshot checker: standard-library-only FIX4; five screenshots, Windows PASS. See BACKGROUND.md for limitations.

## Axis validation / Eksen doğrulaması (2026-12-03)

TR: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6,42 s; AXIS_VISUAL_OPTIONS_PASS. 3B örnek FIX3 ve 2B örnek FIX2 görsel PASS. Native VS Release x64 Rebuild 9/9, GNU 102 kaynak ve genel OOP/offscreen dört render modu PASS. CMake, native VS ve Code::Blocks DLL export isimleri 729/729 eşit.

EN: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6.42 s; AXIS_VISUAL_OPTIONS_PASS. 3D FIX3 and 2D FIX2 examples passed visual checks. Native VS Release x64 rebuild 9/9, GNU 102 sources and general OOP/offscreen four render modes passed. Exact export name parity: 729 across CMake, native VS and Code::Blocks.

TR: GNU testi Axis'e özel değildir; export eşitliği tam ABI doğrulaması değildir. Kamera/ölçek çağrıları smoke test kapsamındadır. Yön oklarının harfleri kapalıdır; bazı açılarda etiket örtüşmesi mümkündür. vtkCoordinate ve vtkCaptionActor2D kapsam dışıdır.

EN: GNU probe is not Axis-specific; export name parity is not full ABI validation. Camera/scale calls are smoke-tested. Direction captions are disabled; label overlap may occur at some angles. vtkCoordinate and vtkCaptionActor2D are out of scope.
