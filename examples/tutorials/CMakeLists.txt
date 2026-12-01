foreach(example IN ITEMS
    example_unstructured_grid
    example_polydata
    example_rectilinear_grid
    example_structured_grid
    example_image_data
    example_multiblock
)
    add_executable(${example} ${example}.f90)
    target_link_libraries(${example} PRIVATE forvtk_fortran forvtk)
    set_target_properties(${example} PROPERTIES
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
endforeach()
