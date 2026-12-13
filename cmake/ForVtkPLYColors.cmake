add_executable(test_ply_colors tests/test_ply_colors.f90)
target_link_libraries(test_ply_colors PRIVATE forvtk_fortran forvtk)
set_target_properties(test_ply_colors PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
add_test(NAME test_ply_colors COMMAND $<TARGET_FILE:test_ply_colors>
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/colored_patch.vtp" "${CMAKE_CURRENT_BINARY_DIR}/colored_patch.ply")

add_test(NAME test_ply_binary_surface COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_binary_ply.py" "$<TARGET_FILE:test_ply_colors>"
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/colored_patch.vtp")

add_test(NAME test_ply_ascii_surface COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_ascii_ply.py" "$<TARGET_FILE:test_ply_colors>"
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/colored_patch.vtp")
