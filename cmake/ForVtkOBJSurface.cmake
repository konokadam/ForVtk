add_executable(test_obj_surface tests/test_obj_surface.f90)
target_link_libraries(test_obj_surface PRIVATE forvtk_fortran forvtk)
set_target_properties(test_obj_surface PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
add_test(NAME test_obj_surface COMMAND $<TARGET_FILE:test_obj_surface>
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/folded_surface.obj")

add_test(NAME test_obj_relative_indices COMMAND $<TARGET_FILE:test_obj_surface>
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/folded_surface_relative.obj")

add_executable(example_obj_to_vtp examples/example_obj_to_vtp.f90)
target_link_libraries(example_obj_to_vtp PRIVATE forvtk_fortran forvtk)
set_target_properties(example_obj_to_vtp PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
add_test(NAME test_obj_to_vtp COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_obj_to_vtp.py"
  "$<TARGET_FILE:example_obj_to_vtp>" "$<TARGET_FILE:test_obj_surface>"
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/folded_surface_relative.obj")

add_test(NAME test_obj_attributes COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_obj_attributes.py"
  "$<TARGET_FILE:example_obj_to_vtp>" "$<TARGET_FILE:test_obj_surface>"
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/folded_surface_uv.obj")

add_test(NAME test_obj_seam COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_obj_attributes.py"
  "$<TARGET_FILE:example_obj_to_vtp>" "$<TARGET_FILE:test_obj_surface>"
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/folded_surface_seam.obj" seam)

add_test(NAME test_obj_relative_seam COMMAND "${CMAKE_COMMAND}" -E env python
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/check_obj_attributes.py"
  "$<TARGET_FILE:example_obj_to_vtp>" "$<TARGET_FILE:test_obj_surface>"
  "${CMAKE_CURRENT_SOURCE_DIR}/tests/data/folded_surface_relative_seam.obj" seam)
