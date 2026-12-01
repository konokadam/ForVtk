! Mapper constants from vtkMapper.h and its included VTK headers.
module vtkMapper_m
    implicit none
    private

    integer, parameter, public :: VTK_RESOLVE_OFF = 0
    integer, parameter, public :: VTK_RESOLVE_POLYGON_OFFSET = 1
    integer, parameter, public :: VTK_RESOLVE_SHIFT_ZBUFFER = 2
    integer, parameter, public :: VTK_GET_ARRAY_BY_ID = 0
    integer, parameter, public :: VTK_GET_ARRAY_BY_NAME = 1
    integer, parameter, public :: VTK_MATERIALMODE_DEFAULT = 0
    integer, parameter, public :: VTK_MATERIALMODE_AMBIENT = 1
    integer, parameter, public :: VTK_MATERIALMODE_DIFFUSE = 2
    integer, parameter, public :: VTK_MATERIALMODE_AMBIENT_AND_DIFFUSE = 3
    integer, parameter, public :: VTK_SCALAR_MODE_DEFAULT = 0
    integer, parameter, public :: VTK_SCALAR_MODE_USE_POINT_DATA = 1
    integer, parameter, public :: VTK_SCALAR_MODE_USE_CELL_DATA = 2
    integer, parameter, public :: VTK_SCALAR_MODE_USE_POINT_FIELD_DATA = 3
    integer, parameter, public :: VTK_SCALAR_MODE_USE_CELL_FIELD_DATA = 4
    integer, parameter, public :: VTK_SCALAR_MODE_USE_FIELD_DATA = 5
    integer, parameter, public :: VTK_COLOR_MODE_DEFAULT = 0
    integer, parameter, public :: VTK_COLOR_MODE_MAP_SCALARS = 1
    integer, parameter, public :: VTK_COLOR_MODE_DIRECT_SCALARS = 2
end module vtkMapper_m
