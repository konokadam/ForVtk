# opt-in installation of the two core libraries.
# This does not install VTK or Intel runtime DLLs, and does not yet certify a consumer SDK.
include(GNUInstallDirs)
if(NOT TARGET forvtk OR NOT TARGET forvtk_fortran)
  message(FATAL_ERROR "ForVtk release install requires forvtk and forvtk_fortran")
endif()
install(TARGETS forvtk forvtk_fortran
  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}")
if(EXISTS "${CMAKE_SOURCE_DIR}/LICENSE")
  install(FILES "${CMAKE_SOURCE_DIR}/LICENSE" DESTINATION "share/forvtk")
endif()
install(FILES "${CMAKE_SOURCE_DIR}/THIRD_PARTY_NOTICES.md"
  DESTINATION "share/forvtk")
install(FILES "${CMAKE_SOURCE_DIR}/LICENSES/VTK-BSD-3-Clause.txt"
  DESTINATION "share/forvtk/LICENSES")
if(EXISTS "${CMAKE_SOURCE_DIR}/README.md")
  install(FILES "${CMAKE_SOURCE_DIR}/README.md" DESTINATION "share/forvtk")
endif()
# Do not install .mod files until their producer directories and module dependencies
# have been audited. The installed libraries alone are NOT a complete Fortran SDK.

# FORTRAN_MODULE_INSTALL_BEGIN
# Install only the audited Fortran module producer directories for Release builds.
# Other configurations and standalone SDK consumption are NOT yet certified.
if(CMAKE_INSTALL_CONFIG_NAME STREQUAL "Release")
  # Actual file presence is validated before install by CMake install(FILES).
endif()
install(DIRECTORY "${CMAKE_BINARY_DIR}/Release/"
  DESTINATION "include/forvtk" CONFIGURATIONS Release
  FILES_MATCHING PATTERN "*.mod")
install(DIRECTORY "${CMAKE_BINARY_DIR}/forvtk_pvd_mod/Release/"
  DESTINATION "include/forvtk" CONFIGURATIONS Release
  FILES_MATCHING PATTERN "*.mod")
install(TARGETS forvtk_pvd_collection
  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}" CONFIGURATIONS Release)
# FORTRAN_MODULE_INSTALL_END

# CMAKE_PACKAGE_INSTALL_BEGIN
# Release-only SDK; no VTK/Intel DLL redistribution.
include(CMakePackageConfigHelpers)
configure_package_config_file(
  "${CMAKE_CURRENT_SOURCE_DIR}/cmake/ForVtkConfig.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/ForVtkConfig.cmake"
  INSTALL_DESTINATION "lib/cmake/ForVtk")
configure_file(
  "${CMAKE_CURRENT_SOURCE_DIR}/cmake/ForVtkTargets.cmake.in"
  "${CMAKE_CURRENT_BINARY_DIR}/ForVtkTargets.cmake" @ONLY)
write_basic_package_version_file(
  "${CMAKE_CURRENT_BINARY_DIR}/ForVtkConfigVersion.cmake"
  VERSION "${PROJECT_VERSION}" COMPATIBILITY SameMajorVersion)
install(FILES
  "${CMAKE_CURRENT_BINARY_DIR}/ForVtkConfig.cmake"
  "${CMAKE_CURRENT_BINARY_DIR}/ForVtkConfigVersion.cmake"
  "${CMAKE_CURRENT_BINARY_DIR}/ForVtkTargets.cmake"
  DESTINATION "lib/cmake/ForVtk" CONFIGURATIONS Release)
# CMAKE_PACKAGE_INSTALL_END
