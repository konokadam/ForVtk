add_executable(example_velocity_gradient examples/example_velocity_gradient.f90)
target_link_libraries(example_velocity_gradient PRIVATE forvtk_fortran forvtk)
set_target_properties(example_velocity_gradient PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
add_test(NAME test_velocity_gradient COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/affine_velocity.vtu" --check)

add_test(NAME test_velocity_rotation COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/velocity_rotation.vtu" --rotation)

add_test(NAME test_velocity_extension COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/velocity_extension.vtu" --extension)

add_test(NAME test_velocity_shear COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/velocity_shear.vtu" --shear)

add_test(NAME test_velocity_export COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/affine_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/affine_velocity_derived.vtu")

add_test(NAME test_velocity_bilinear COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/bilinear_velocity.vtu" --bilinear
  "${CMAKE_CURRENT_BINARY_DIR}/bilinear_velocity_derived.vtu")

add_test(NAME test_velocity_skew_bilinear COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/skew_bilinear_velocity.vtu" --bilinear
  "${CMAKE_CURRENT_BINARY_DIR}/skew_bilinear_velocity_derived.vtu")

add_test(NAME test_velocity_tetra_affine COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/tetra_affine_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/tetra_affine_velocity_derived.vtu")

add_test(NAME test_velocity_mixed_affine COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/mixed_affine_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/mixed_affine_velocity_derived.vtu")

add_test(NAME test_velocity_shifted_affine COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/shifted_affine_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/shifted_affine_velocity_derived.vtu")

add_test(NAME test_velocity_named_array COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/named_array_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/named_array_velocity_derived.vtu")

add_test(NAME test_velocity_point_association COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/point_association_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/point_association_velocity_derived.vtu")

add_test(NAME test_velocity_float32 COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/float32_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/float32_velocity_derived.vtu")

add_test(NAME test_velocity_binary_float32 COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/binary_float32_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/binary_float32_velocity_derived.vtu")

add_test(NAME test_velocity_appended_float32 COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/appended_float32_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/appended_float32_velocity_derived.vtu")

add_test(NAME test_velocity_zlib_float32 COMMAND $<TARGET_FILE:example_velocity_gradient>
  "${CMAKE_CURRENT_SOURCE_DIR}/examples/data/zlib_float32_velocity.vtu" --check
  "${CMAKE_CURRENT_BINARY_DIR}/zlib_float32_velocity_derived.vtu")
