cmake_minimum_required(VERSION 3.24)
project(CoreContract LANGUAGES CXX Fortran)
enable_testing()
if(MODE STREQUAL "SOURCE")
  set(FORVTK_BUILD_TUTORIALS OFF)
  set(FORVTK_BUILD_XML_REGRESSION OFF)
  set(FORVTK_ENABLE_RELEASE_INSTALL OFF)
  add_subdirectory("${CORE}" core)
elseif(MODE STREQUAL "SDK")
  find_package(ForVtk CONFIG REQUIRED)
  if(NOT ForVtk_RELEASE_VERSION STREQUAL EXPECTED_RELEASE)
    message(FATAL_ERROR "SDK release mismatch: ${ForVtk_RELEASE_VERSION}")
  endif()
else()
  message(FATAL_ERROR "Select SOURCE or SDK")
endif()
foreach(name IN ITEMS bridge fortran pvd)
  if(NOT TARGET ForVtk::${name})
    message(FATAL_ERROR "Missing ForVtk::${name}")
  endif()
endforeach()
foreach(name IN ITEMS actor_mapper pvd_precision scalar_bar_custom_labels)
  add_executable(${name} "${CORE}/tests/test_${name}.f90")
  target_link_libraries(${name} PRIVATE ForVtk::pvd)
  add_test(NAME ${name} COMMAND ${name})
  set_property(TEST ${name} PROPERTY ENVIRONMENT_MODIFICATION
    "PATH=path_list_prepend:${VTK_BIN}"
    "PATH=path_list_prepend:$<TARGET_FILE_DIR:ForVtk::bridge>")
endforeach()

if(EXISTS "${CORE}/tests/test_flip_normals.f90")
add_executable(flip_normals "${CORE}/tests/test_flip_normals.f90")
target_link_libraries(flip_normals PRIVATE ForVtk::fortran)
add_test(NAME flip_normals COMMAND flip_normals "${CORE}/tests/data/tilted_patch.vtp")
set_property(TEST flip_normals PROPERTY ENVIRONMENT_MODIFICATION
  "PATH=path_list_prepend:${VTK_BIN}"
  "PATH=path_list_prepend:$<TARGET_FILE_DIR:ForVtk::bridge>")
endif()
add_executable(auto_orient_normals "${CORE}/tests/test_auto_orient_normals.f90")
target_link_libraries(auto_orient_normals PRIVATE ForVtk::fortran)
add_test(NAME auto_orient_normals COMMAND auto_orient_normals "${CORE}/tests/data/inward_tetra.vtp")
set_property(TEST auto_orient_normals PROPERTY ENVIRONMENT_MODIFICATION
  "PATH=path_list_prepend:${VTK_BIN}"
  "PATH=path_list_prepend:$<TARGET_FILE_DIR:ForVtk::bridge>")
add_executable(normals_traversal "${CORE}/tests/test_normals_traversal.f90")
target_link_libraries(normals_traversal PRIVATE ForVtk::fortran)
add_test(NAME normals_traversal COMMAND normals_traversal "${CORE}/tests/data/branched_patch.vtp")
set_property(TEST normals_traversal PROPERTY ENVIRONMENT_MODIFICATION
  "PATH=path_list_prepend:${VTK_BIN}"
  "PATH=path_list_prepend:$<TARGET_FILE_DIR:ForVtk::bridge>")
add_executable(feature_edges "${CORE}/tests/test_feature_edges.f90")
target_link_libraries(feature_edges PRIVATE ForVtk::fortran)
add_test(NAME feature_edges COMMAND feature_edges
    "${CORE}/tests/data/folded_patch.vtp"
    "${CORE}/tests/data/inward_tetra.vtp"
    "${CORE}/tests/data/branched_patch.vtp")
set_property(TEST feature_edges PROPERTY ENVIRONMENT_MODIFICATION
  "PATH=path_list_prepend:${VTK_BIN}"
  "PATH=path_list_prepend:$<TARGET_FILE_DIR:ForVtk::bridge>")
add_executable(surface_normals "${CORE}/tests/test_surface_normals.f90")
target_link_libraries(surface_normals PRIVATE ForVtk::fortran)
add_test(NAME surface_normals COMMAND surface_normals "${CORE}/tests/data/tilted_patch.vtp")
set_property(TEST surface_normals PROPERTY ENVIRONMENT_MODIFICATION
  "PATH=path_list_prepend:${VTK_BIN}"
  "PATH=path_list_prepend:$<TARGET_FILE_DIR:ForVtk::bridge>")

add_executable(feature_angle "${CORE}/tests/test_feature_angle.f90")
target_link_libraries(feature_angle PRIVATE ForVtk::fortran)
add_test(NAME feature_angle COMMAND feature_angle "${CORE}/tests/data/folded_patch.vtp")
set_property(TEST feature_angle PROPERTY ENVIRONMENT_MODIFICATION
  "PATH=path_list_prepend:${VTK_BIN}"
  "PATH=path_list_prepend:$<TARGET_FILE_DIR:ForVtk::bridge>")
