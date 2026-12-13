add_test(NAME test_stl_closed_surface COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_stl_closed_surface.py" "$<TARGET_FILE:example_vtu_to_stl>"
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/probe_two_cells.vtu")
add_test(NAME test_stl_tetra_surface COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_stl_tetra_surface.py" "$<TARGET_FILE:example_vtu_to_stl>"
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/tetra_pair.vtu")
