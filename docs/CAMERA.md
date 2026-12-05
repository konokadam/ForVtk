# Camera / Kamera

## Camera vectors / Kamera vektörleri

`vtkCamera` exposes `SetPosition`, `SetFocalPoint`, `SetViewUp` with three scalar arguments or a three-element `real(rp)` array. Getters copy into a caller-owned three-element array. Native VTK normalizes ViewUp.

Setter metotları üç scalar veya üç elemanlı `real(rp)` dizi kabul eder. Getter metotları kullanıcı dizisine kopyalar. ViewUp normalizasyonu native VTK tarafından yapılır.

```fortran
call camera%SetFocalPoint([6._rp, 3._rp, 2._rp])
call camera%SetPosition(36._rp, 3._rp, 2._rp)
call camera%SetViewUp([0._rp, 0._rp, 1._rp])
call camera%GetPosition(position)
```

+X denotes camera location relative to the focal point; the viewing direction is -X. / +X kamera konumunu, -X bakış doğrultusunu belirtir.

Runtime validation: `test_camera_vectors` (Windows ifx PASS; 79/79 CTest).

## Direction and projection / Bakış doğrultusu ve projeksiyon

`GetDirectionOfProjection(direction)` copies the unit vector from camera to focal point.
`SetDistance(distance)` moves the focal point, not the camera position; distance must be positive.
`OrthogonalizeViewUp()` makes ViewUp perpendicular to the viewing direction.
`SetParallelProjection(logical)`, `GetParallelProjection()` (logical),
`ParallelProjectionOn()` and `ParallelProjectionOff()` select/query projection.

Bakış doğrultusu kullanıcıya ait üç elemanlı `real(rp)` diziye kopyalanır.
`SetDistance` pozitif uzaklık alır ve kamera konumunu değil bakış merkezini değiştirir.
Projeksiyon seçimi Fortran `logical` ile yapılır.

Validation: `test_camera_projection` (Windows ifx PASS; 80/80 CTest).

## Direction validation / Yön doğrulaması

`test_camera_directions` checks six axial views, isometric and custom views, preserving focal point, distance and parallel scale. ViewUp is checked against its normalized projection onto the viewing plane.

Sekiz yön için kamera merkezi, uzaklık, paralel ölçek ve dikleştirilmiş ViewUp doğrulanır. Windows ifx PASS: eight directions, 81/81 CTest (11.30 s).

## Visual example / Görsel örnek

`example_camera_directions` accepts +X, -X, +Y, -Y, +Z, -Z, isometric or custom (fixed offset 2,-3,4). Optional second argument `--no-edges`. Uses the same 2304-cell mesh, scalar range 0–100 and parallel scale 11 in every view. GUI validation PASS: all eight views accepted.

## VIEW-06A: Keyboard observer adapter

`vtkRenderWindowInteractor%ForVtkAddKeyPressObserver(callback [, context])`
returns an `integer(id)` observer tag (zero on failure). The callback must be
an interoperable module or external `bind(C)` subroutine with a
`integer(c_int), value` key code (0–255) and `type(c_ptr), value` context.
The context is borrowed; keep it alive until `RemoveObserver(tag)` or
interactor destruction. Remove the observer before releasing callback state.
Callbacks run synchronously on the event thread; do not destroy the caller
or modify observer registrations from inside the callback.

`SetKeyCode`, `KeyPressEvent` and `RemoveObserver` retain native names.
`ForVtkInvokeKeyPressEvent` dispatches the native observer event directly for
headless testing (it bypasses the normal enabled-state event gate).
The adapter does not consume events or replace the interactor style.
Only single-character key codes are supported in this first adapter.

VIEW-06A adds `test_interactor_key_observer` for registration, delivery,
context forwarding and removal. Native Windows runtime validation PASS.

## Interactive camera example (VIEW-06B)

Run `example_camera_interactive`. Keys 1–8 select +X, -X, +Y, -Y, +Z, -Z, isometric and custom. Each selection resets the camera to the model center, distance 30 and parallel scale 11; mouse interaction remains available between selections. The observer is removed before object cleanup. All eight keys must be pressed for `VIEW06B_ALL_KEYS_PASS`. Windows GUI validation PASS: all eight views accepted.

## VIEW-06C: Consumable character events
`ForVtkAddCharObserver` registers a high-priority native CharEvent observer. Its interoperable callback returns integer(c_int): zero passes the event through, nonzero aborts it. Both observer callbacks use integer(c_int) key codes. `ForVtkInvokeCharEvent` returns whether the native event was aborted, for headless tests. The interactive example uses CharEvent instead of KeyPressEvent to avoid default stereo shortcuts. Cleanup diagnostics identify the last attempted object release; normal shutdown verified (exit 0).


## VIEW-06D: Character event test fixture
VIEW-06C GUI: eight directions passed, no stereo warning, normal exit 0; user accepted visuals. The synthetic CharEvent test failed with an access violation in vtkRenderingCore. VIEW-06D attaches a render window and renderer without initializing or rendering, uses neutral characters (~ and !) and checks callback counts before and after removal. This tests consumption and propagation without invoking native shortcuts. Windows runtime validation PASS; the fixture changes resolved the failure, but the individual root cause was not isolated.

## Final validation / Son doğrulama

Windows ifx: 82/82 CTest (12.55 s); eight interactive directions accepted, no stereo warning, exit 0. Export name parity: 1000 across three build routes. GNU 113 sources and general OOP probe PASS; callback-specific GNU runtime was not yet verified at VIEW-08. / Sekiz yön ve normal kapanış doğrulandı; GNU callback çalışma zamanı ayrıca doğrulanmadı.

The CharEvent callback has the same borrowed context and lifetime rules as the KeyPress adapter. `ForVtkInvokeCharEvent()` returns Fortran logical. Do not invoke unconsumed synthetic events on an interactor without a suitable render window and renderer. / CharEvent için aynı bağlam ve yaşam süresi kuralları geçerlidir.

### REL-02B callback ABI / Callback ABI düzeltmesi

Both observer callbacks now receive `integer(c_int), value` key codes; compare with `iachar` or convert with `achar` when appropriate. `SetKeyCode` retains its public character argument but converts it to an integer at the C boundary. Rebuild the bridge, Fortran modules and consumers together: the unpublished callback ABI has changed. / Her iki callback tamsayı karakter kodu alır; SetKeyCode public karakter argümanını korur. DLL ve Fortran tüketicileri birlikte yeniden derlenmelidir. REL-02B/02C: ifx and GNU callback tests PASS; 82/82 CTest (11.92 s); all eight interactive keys and cleanup PASS.
