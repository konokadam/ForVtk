# Examples / Örnekler

32 main CMake targets (29 in v0.1.5-beta) and one independent SDK consumer. / 32 ana CMake hedefi (v0.1.5-beta sürümünde 29) ve bir bağımsız SDK örneği. Run from the source root. / Kaynak kökünden çalıştırın.

[Six XML tutorials / Altı XML öğreticisi](../examples/tutorials/README.md)

| Target | Source |
|---|---|
| `example_background` | [source](../examples/example_background.f90) |
| `example_reflection` | [source](../examples/example_reflection.f90) |
| `example_threshold` | [source](../examples/example_threshold.f90) |
| `example_array_metadata` | [source](../examples/example_array_metadata.f90) |
| `example_cell_contour_gui` | [source](../examples/example_cell_contour_gui.f90) |
| `example_cell_to_point` | [source](../examples/example_cell_to_point.f90) |
| `example_fbs_classes` | [source](../examples/example_fbs_classes.f90) |
| `example_interactive_hotkeys` | [source](../examples/example_interactive_hotkeys.f90) |
| `example_lookup_table` | [source](../examples/example_lookup_table.f90) |
| `example_mesh_and_contour` | [source](../examples/example_mesh_and_contour.f90) |
| `example_mixed_vtu_topology` | [source](../examples/example_mixed_vtu_topology.f90) |
| `example_multicomponent_dataarray` | [source](../examples/example_multicomponent_dataarray.f90) |
| `example_offscreen_render` | [source](../examples/example_offscreen_render.f90) |
| `example_point_cell_coloring` | [source](../examples/example_point_cell_coloring.f90) |
| `example_pvd_arrays` | [source](../examples/example_pvd_arrays.f90) |
| `example_pvd_interactive_gui` | [source](../examples/example_pvd_interactive_gui.f90) |
| `example_scalar_bar` | [source](../examples/example_scalar_bar.f90) |
| `example_standard_arrays` | [source](../examples/example_standard_arrays.f90) |
| `example_structured_vectors_cells` | [source](../examples/example_structured_vectors_cells.f90) |
| `example_tetra_volume_contour` | [source](../examples/example_tetra_volume_contour.f90) |
| `example_vtu_topology` | [source](../examples/example_vtu_topology.f90) |

PVD examples require two distinct VTU paths with compatible Temperature arrays; use the tutorial input and its generated output. / PVD örnekleri uyumlu Temperature dizileri içeren iki farklı VTU yolu ister; öğretici girdi ve üretilen çıktıyı kullanın.

SDK consumer: [build instructions](../README.md).

## Axis examples / Eksen örnekleri

| Target | Source | Description / Açıklama |
|---|---|---|
| `example_axes_3d` | [source](../examples/example_axes_3d.f90) | Cube axes, grid, independent ticks / Küp eksenleri, grid, bağımsız işaretler |
| `example_axes_2d` | [source](../examples/example_axes_2d.f90) | Screen axes and external Y title / Ekran eksenleri ve dış Y başlığı |
| `example_polar_axes` | [source](../examples/example_polar_axes.f90) | Circular and elliptical polar axes / Dairesel ve eliptik polar eksenler |

Axis examples are CMake targets. Polar axes are included in v0.1.6-beta. / Eksen örnekleri CMake hedefleridir. Polar eksenler v0.1.6-beta kapsamındadır. See [AXIS.md](AXIS.md) and [POLAR_AXIS.md](POLAR_AXIS.md).

## Clip examples / Kesme örnekleri

| Target | Source | Description / Açıklama |
|---|---|---|
| `example_clip` | [source](../examples/example_clip.f90) | Plane clipping / Düzlemle kesme |
| `example_clip_geometry` | [source](../examples/example_clip_geometry.f90) | Box, sphere, cylinder and Boolean clipping / Kutu, küre, silindir ve birleşik kesme |

See [CLIP.md](CLIP.md) for usage / Kullanım için CLIP.md.

## Slice examples / Kesit örnekleri

| Target | Source | Description / Açıklama |
|---|---|---|
| `example_slice_geometry` | [source](../examples/example_slice_geometry.f90) | Single X section / Tek X kesiti |
| `example_slice_directions` | [source](../examples/example_slice_directions.f90) | Multiple X, Y or Z sections / Çoklu X, Y veya Z kesitleri |

CMake targets only. See [SLICE.md](SLICE.md).

## Camera examples / Kamera örnekleri

| Target | Source | Description / Açıklama |
|---|---|---|
| `example_camera_directions` | [source](../examples/example_camera_directions.f90) | Eight fixed views / Sekiz sabit yön |
| `example_camera_interactive` | [source](../examples/example_camera_interactive.f90) | Keys 1–8, Fortran callback / Tuşlarla yön seçimi |

CMake targets only. See [CAMERA.md](CAMERA.md).
