! VTK 9.6.0 cell type identifiers from Common/DataModel/vtkCellType.h.
! https://gitlab.kitware.com/vtk/vtk/-/blob/v9.6.0/Common/DataModel/vtkCellType.h
! Upstream VTK: BSD-3-Clause. These identifiers do not imply binding support.
module vtkCellType_m

    implicit none
    private

    ! Linear cells
    integer, parameter, public :: VTK_EMPTY_CELL = 0
    integer, parameter, public :: VTK_VERTEX = 1
    integer, parameter, public :: VTK_POLY_VERTEX = 2
    integer, parameter, public :: VTK_LINE = 3
    integer, parameter, public :: VTK_POLY_LINE = 4
    integer, parameter, public :: VTK_TRIANGLE = 5
    integer, parameter, public :: VTK_TRIANGLE_STRIP = 6
    integer, parameter, public :: VTK_POLYGON = 7
    integer, parameter, public :: VTK_PIXEL = 8
    integer, parameter, public :: VTK_QUAD = 9
    integer, parameter, public :: VTK_TETRA = 10
    integer, parameter, public :: VTK_VOXEL = 11
    integer, parameter, public :: VTK_HEXAHEDRON = 12
    integer, parameter, public :: VTK_WEDGE = 13
    integer, parameter, public :: VTK_PYRAMID = 14
    integer, parameter, public :: VTK_PENTAGONAL_PRISM = 15
    integer, parameter, public :: VTK_HEXAGONAL_PRISM = 16

    ! Quadratic and cubic cells
    integer, parameter, public :: VTK_QUADRATIC_EDGE = 21
    integer, parameter, public :: VTK_QUADRATIC_TRIANGLE = 22
    integer, parameter, public :: VTK_QUADRATIC_QUAD = 23
    integer, parameter, public :: VTK_QUADRATIC_TETRA = 24
    integer, parameter, public :: VTK_QUADRATIC_HEXAHEDRON = 25
    integer, parameter, public :: VTK_QUADRATIC_WEDGE = 26
    integer, parameter, public :: VTK_QUADRATIC_PYRAMID = 27
    integer, parameter, public :: VTK_BIQUADRATIC_QUAD = 28
    integer, parameter, public :: VTK_TRIQUADRATIC_HEXAHEDRON = 29
    integer, parameter, public :: VTK_QUADRATIC_LINEAR_QUAD = 30
    integer, parameter, public :: VTK_QUADRATIC_LINEAR_WEDGE = 31
    integer, parameter, public :: VTK_BIQUADRATIC_QUADRATIC_WEDGE = 32
    integer, parameter, public :: VTK_BIQUADRATIC_QUADRATIC_HEXAHEDRON = 33
    integer, parameter, public :: VTK_BIQUADRATIC_TRIANGLE = 34
    integer, parameter, public :: VTK_CUBIC_LINE = 35
    integer, parameter, public :: VTK_QUADRATIC_POLYGON = 36
    integer, parameter, public :: VTK_TRIQUADRATIC_PYRAMID = 37

    ! Other cell types
    integer, parameter, public :: VTK_CONVEX_POINT_SET = 41
    integer, parameter, public :: VTK_POLYHEDRON = 42

    ! Parametric cells
    integer, parameter, public :: VTK_PARAMETRIC_CURVE = 51
    integer, parameter, public :: VTK_PARAMETRIC_SURFACE = 52
    integer, parameter, public :: VTK_PARAMETRIC_TRI_SURFACE = 53
    integer, parameter, public :: VTK_PARAMETRIC_QUAD_SURFACE = 54
    integer, parameter, public :: VTK_PARAMETRIC_TETRA_REGION = 55
    integer, parameter, public :: VTK_PARAMETRIC_HEX_REGION = 56

    ! Higher order cells
    integer, parameter, public :: VTK_HIGHER_ORDER_EDGE = 60
    integer, parameter, public :: VTK_HIGHER_ORDER_TRIANGLE = 61
    integer, parameter, public :: VTK_HIGHER_ORDER_QUAD = 62
    integer, parameter, public :: VTK_HIGHER_ORDER_POLYGON = 63
    integer, parameter, public :: VTK_HIGHER_ORDER_TETRAHEDRON = 64
    integer, parameter, public :: VTK_HIGHER_ORDER_WEDGE = 65
    integer, parameter, public :: VTK_HIGHER_ORDER_PYRAMID = 66
    integer, parameter, public :: VTK_HIGHER_ORDER_HEXAHEDRON = 67

    ! Lagrange cells
    integer, parameter, public :: VTK_LAGRANGE_CURVE = 68
    integer, parameter, public :: VTK_LAGRANGE_TRIANGLE = 69
    integer, parameter, public :: VTK_LAGRANGE_QUADRILATERAL = 70
    integer, parameter, public :: VTK_LAGRANGE_TETRAHEDRON = 71
    integer, parameter, public :: VTK_LAGRANGE_HEXAHEDRON = 72
    integer, parameter, public :: VTK_LAGRANGE_WEDGE = 73
    integer, parameter, public :: VTK_LAGRANGE_PYRAMID = 74

    ! Bezier cells
    integer, parameter, public :: VTK_BEZIER_CURVE = 75
    integer, parameter, public :: VTK_BEZIER_TRIANGLE = 76
    integer, parameter, public :: VTK_BEZIER_QUADRILATERAL = 77
    integer, parameter, public :: VTK_BEZIER_TETRAHEDRON = 78
    integer, parameter, public :: VTK_BEZIER_HEXAHEDRON = 79
    integer, parameter, public :: VTK_BEZIER_WEDGE = 80
    integer, parameter, public :: VTK_BEZIER_PYRAMID = 81

    ! Enumeration limit (not a cell type)
    integer, parameter, public :: VTK_NUMBER_OF_CELL_TYPES = 82

    ! Additional names in the installed VTK 9.6 header.
    integer, parameter, public :: VTK_HIGHER_ORDER_CURVE = 60
    integer, parameter, public :: VTK_HIGHER_ORDER_QUADRILATERAL = 62

end module vtkCellType_m
