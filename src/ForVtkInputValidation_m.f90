! ForVtk-specific convenience helpers; not native VTK APIs.
module ForVtk_input_validation_m
 implicit none
 private
 public :: ForVtk_valid_display_mode, ForVtk_valid_contour_switch
 public :: ForVtk_valid_data_association, ForVtk_valid_scalar_index
contains
 pure logical function ForVtk_valid_display_mode(mode)
  integer, intent(in) :: mode
  ForVtk_valid_display_mode = mode >= 1 .and. mode <= 3
 end function
 pure logical function ForVtk_valid_contour_switch(value)
  integer, intent(in) :: value
  ForVtk_valid_contour_switch = value == 0 .or. value == 1
 end function
 pure logical function ForVtk_valid_data_association(value, allow_geometry)
  integer, intent(in) :: value
  logical, intent(in), optional :: allow_geometry
  logical :: geometry
  geometry = .false.
  if (present(allow_geometry)) geometry = allow_geometry
  ForVtk_valid_data_association = (value == 1 .or. value == 2)
  if (geometry) ForVtk_valid_data_association = ForVtk_valid_data_association .or. value == 0
 end function
 pure logical function ForVtk_valid_scalar_index(index, count)
  integer, intent(in) :: index, count
  ForVtk_valid_scalar_index = count > 0 .and. index >= 0 .and. index < count
 end function
end module
