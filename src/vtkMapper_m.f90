! Mapper constants from vtkMapper.h and its included VTK headers.
module vtkMapper_m
    use vtk_precision_m, only: ip
    implicit none
    private

    integer(ip), parameter, public :: VTK_RESOLVE_OFF = 0_ip
    integer(ip), parameter, public :: VTK_RESOLVE_POLYGON_OFFSET = 1_ip
    integer(ip), parameter, public :: VTK_RESOLVE_SHIFT_ZBUFFER = 2_ip
    integer(ip), parameter, public :: VTK_GET_ARRAY_BY_ID = 0_ip
    integer(ip), parameter, public :: VTK_GET_ARRAY_BY_NAME = 1_ip
    integer(ip), parameter, public :: VTK_MATERIALMODE_DEFAULT = 0_ip
    integer(ip), parameter, public :: VTK_MATERIALMODE_AMBIENT = 1_ip
    integer(ip), parameter, public :: VTK_MATERIALMODE_DIFFUSE = 2_ip
    integer(ip), parameter, public :: VTK_MATERIALMODE_AMBIENT_AND_DIFFUSE = 3_ip
    integer(ip), parameter, public :: VTK_SCALAR_MODE_DEFAULT = 0_ip
    integer(ip), parameter, public :: VTK_SCALAR_MODE_USE_POINT_DATA = 1_ip
    integer(ip), parameter, public :: VTK_SCALAR_MODE_USE_CELL_DATA = 2_ip
    integer(ip), parameter, public :: VTK_SCALAR_MODE_USE_POINT_FIELD_DATA = 3_ip
    integer(ip), parameter, public :: VTK_SCALAR_MODE_USE_CELL_FIELD_DATA = 4_ip
    integer(ip), parameter, public :: VTK_SCALAR_MODE_USE_FIELD_DATA = 5_ip
    integer(ip), parameter, public :: VTK_COLOR_MODE_DEFAULT = 0_ip
    integer(ip), parameter, public :: VTK_COLOR_MODE_MAP_SCALARS = 1_ip
    integer(ip), parameter, public :: VTK_COLOR_MODE_DIRECT_SCALARS = 2_ip
end module vtkMapper_m
