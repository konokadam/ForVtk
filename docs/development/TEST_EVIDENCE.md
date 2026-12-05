# Test evidence / Test kanıtları

2026-12-03: REF-05B six scenarios PASS; reflection 5/5; full CTest 33/33, 4.04 s. Windows VTK 9.6 / IFX.

2026-12-03: REF-06 example built with zero errors/warnings; input=5 output=10; render returned; example completed; user visual acceptance; CTest 33/33, 3.95 s.

2026-12-03: REF-07 native VS rebuild 9/9; exact export name parity 388/388 for both native VS and Code::Blocks against CMake. GNU 96 modules and general OOP probe PASS.

Background screenshot checker: standard-library-only FIX4; five screenshots, Windows PASS. Checker limitations: non-interlaced 8-bit RGB/RGBA PNG only; alpha ignored; not a general PNG reader or framebuffer test.

## Axis validation / Eksen doğrulaması (2026-12-03)

TR: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6,42 s; AXIS_VISUAL_OPTIONS_PASS. 3B örnek FIX3 ve 2B örnek FIX2 görsel PASS. Native VS Release x64 Rebuild 9/9, GNU 102 kaynak ve genel OOP/offscreen dört render modu PASS. CMake, native VS ve Code::Blocks DLL export isimleri 729/729 eşit.

EN: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6.42 s; AXIS_VISUAL_OPTIONS_PASS. 3D FIX3 and 2D FIX2 examples passed visual checks. Native VS Release x64 rebuild 9/9, GNU 102 sources and general OOP/offscreen four render modes passed. Exact export name parity: 729 across CMake, native VS and Code::Blocks.

TR: GNU testi Axis'e özel değildir; export eşitliği tam ABI doğrulaması değildir. Kamera/ölçek çağrıları smoke test kapsamındadır. Yön oklarının harfleri kapalıdır; bazı açılarda etiket örtüşmesi mümkündür. vtkCoordinate ve vtkCaptionActor2D kapsam dışıdır.

EN: GNU probe is not Axis-specific; export name parity is not full ABI validation. Camera/scale calls are smoke-tested. Direction captions are disabled; label overlap may occur at some angles. vtkCoordinate and vtkCaptionActor2D are out of scope.

## Polar axes (2026-12-04)

POLAR-06B FIX1: 86/86 build, 7/7 polar tests, 55/55 regression (7.30 s). POLAR-07: POLAR_AXES_RENDER_RETURNED and POLAR_AXES_EXAMPLE_COMPLETED; screenshot visually accepted. Native VS and Code::Blocks export name parity confirmed: 870/870 against CMake. GNU 103 sources and general OOP/offscreen smoke test passed. Full native VS solution build summary not supplied.

## Clip (2026-12-05)

CMake/IFX Release x64: 108/108 build, 75/75 CTest (10.72 s). Plane example: 2304 input cells, 1344 output cells, 1755 output points. Geometry example completed for box, sphere, cylinder and Boolean; output cells 2036, 2352, 2080 and 2110 respectively. Visual screenshots show expected cut shapes. Code::Blocks bridge: 0 warnings/errors; GNU 112 sources and general OOP/offscreen four modes PASS. Exact export name parity: 962/962 against both Code::Blocks and native VS. Full native VS solution rebuild summary not supplied; GNU runtime probe is not Clip-specific.

## Slice (2026-12-05)

CMake/IFX Release x64: 78/78 CTest PASS (10.20 s), including test_cutter_basic, test_cutter_options and test_cutter_geometry. Visual input: 2304 hexahedra; single X section 96 cells/117 points; multi-X 288/351, Y 192/225, Z 288/325. All directional data checks and render completion passed. Single X and multi-X screenshots reviewed; Y and Z visuals accepted by the user. Both viewports report parallel scale 11 and final clipping range [17.1780257851377, 44.3000975827334]. Exact DLL export name parity: 980/980 against native VS and Code::Blocks. Code::Blocks MSVC bridge: zero warnings/errors; GNU 113 sources and general OOP/offscreen four-mode probe PASS. The GNU probe is not Cutter-specific; full native VS solution rebuild summary was not supplied. Export name parity is not full ABI validation.

## Camera directions (2026-12-05)

VIEW-05: eight fixed views accepted. VIEW-06C: eight interactive keys passed, no stereo warning, cleanup completed, exit 0. Synthetic CharEvent test initially failed; VIEW-06D fixture corrected it. Both callback markers PASS; 82/82 CTest (12.55 s). VIEW-08: exact export name parity 1000 across CMake, native VS and Code::Blocks; Code::Blocks bridge zero warnings/errors; GNU 113 sources and four general offscreen modes PASS. Full native VS rebuild summary not supplied; GNU callback-specific runtime not verified. Export parity is not full ABI validation.

## Release preparation (2026-12-05)

REL-02B/02C (2026-12-05): ifx and GNU callback codes 49, 50, 126, 33; both observer tests PASS. GNU 113 sources, camera tests and general OOP PASS. MSVC bridge zero warnings/errors. CTest 82/82 in 11.92 s. Interactive eight keys and cleanup PASS; visuals accepted. Native VS export comparison 1000/1000 PASS; full solution rebuild summary not supplied.
