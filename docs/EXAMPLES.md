# Examples / Örnekler

27 root build targets and one independent SDK consumer. / 27 ana derleme hedefi ve bir bağımsız SDK örneği. Run from source root; interactive examples prompt for options. / Kaynak kökünden çalıştırın; etkileşimli örnekler seçenekleri sorar.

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

Both visually verified on Windows VTK 9.6; CMake tutorial targets only. / İkisi de Windows VTK 9.6 ortamında görsel olarak doğrulandı; yalnızca CMake öğretici hedefleri. See [AXIS.md](AXIS.md).
