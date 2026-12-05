! VTK 9.6.0 cell type identifiers from Common/DataModel/vtkCellType.h.
! https://gitlab.kitware.com/vtk/vtk/-/blob/v9.6.0/Common/DataModel/vtkCellType.h
! Upstream VTK: BSD-3-Clause. These identifiers do not imply binding support.
module vtkCellType_m

    use vtk_precision_m, only: ip

    implicit none
    private

    ! Linear cells
    integer(ip), parameter, public :: VTK_EMPTY_CELL = 0_ip
    integer(ip), parameter, public :: VTK_VERTEX = 1_ip
    integer(ip), parameter, public :: VTK_POLY_VERTEX = 2_ip
    integer(ip), parameter, public :: VTK_LINE = 3_ip
    integer(ip), parameter, public :: VTK_POLY_LINE = 4_ip
    integer(ip), parameter, public :: VTK_TRIANGLE = 5_ip
    integer(ip), parameter, public :: VTK_TRIANGLE_STRIP = 6_ip
    integer(ip), parameter, public :: VTK_POLYGON = 7_ip
    integer(ip), parameter, public :: VTK_PIXEL = 8_ip
    integer(ip), parameter, public :: VTK_QUAD = 9_ip
    integer(ip), parameter, public :: VTK_TETRA = 10_ip
    integer(ip), parameter, public :: VTK_VOXEL = 11_ip
    integer(ip), parameter, public :: VTK_HEXAHEDRON = 12_ip
    integer(ip), parameter, public :: VTK_WEDGE = 13_ip
    integer(ip), parameter, public :: VTK_PYRAMID = 14_ip
    integer(ip), parameter, public :: VTK_PENTAGONAL_PRISM = 15_ip
    integer(ip), parameter, public :: VTK_HEXAGONAL_PRISM = 16_ip

    ! Quadratic and cubic cells
    integer(ip), parameter, public :: VTK_QUADRATIC_EDGE = 21_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_TRIANGLE = 22_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_QUAD = 23_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_TETRA = 24_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_HEXAHEDRON = 25_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_WEDGE = 26_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_PYRAMID = 27_ip
    integer(ip), parameter, public :: VTK_BIQUADRATIC_QUAD = 28_ip
    integer(ip), parameter, public :: VTK_TRIQUADRATIC_HEXAHEDRON = 29_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_LINEAR_QUAD = 30_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_LINEAR_WEDGE = 31_ip
    integer(ip), parameter, public :: VTK_BIQUADRATIC_QUADRATIC_WEDGE = 32_ip
    integer(ip), parameter, public :: VTK_BIQUADRATIC_QUADRATIC_HEXAHEDRON = 33_ip
    integer(ip), parameter, public :: VTK_BIQUADRATIC_TRIANGLE = 34_ip
    integer(ip), parameter, public :: VTK_CUBIC_LINE = 35_ip
    integer(ip), parameter, public :: VTK_QUADRATIC_POLYGON = 36_ip
    integer(ip), parameter, public :: VTK_TRIQUADRATIC_PYRAMID = 37_ip

    ! Other cell types
    integer(ip), parameter, public :: VTK_CONVEX_POINT_SET = 41_ip
    integer(ip), parameter, public :: VTK_POLYHEDRON = 42_ip

    ! Parametric cells
    integer(ip), parameter, public :: VTK_PARAMETRIC_CURVE = 51_ip
    integer(ip), parameter, public :: VTK_PARAMETRIC_SURFACE = 52_ip
    integer(ip), parameter, public :: VTK_PARAMETRIC_TRI_SURFACE = 53_ip
    integer(ip), parameter, public :: VTK_PARAMETRIC_QUAD_SURFACE = 54_ip
    integer(ip), parameter, public :: VTK_PARAMETRIC_TETRA_REGION = 55_ip
    integer(ip), parameter, public :: VTK_PARAMETRIC_HEX_REGION = 56_ip

    ! Higher order cells
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_EDGE = 60_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_TRIANGLE = 61_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_QUAD = 62_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_POLYGON = 63_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_TETRAHEDRON = 64_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_WEDGE = 65_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_PYRAMID = 66_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_HEXAHEDRON = 67_ip

    ! Lagrange cells
    integer(ip), parameter, public :: VTK_LAGRANGE_CURVE = 68_ip
    integer(ip), parameter, public :: VTK_LAGRANGE_TRIANGLE = 69_ip
    integer(ip), parameter, public :: VTK_LAGRANGE_QUADRILATERAL = 70_ip
    integer(ip), parameter, public :: VTK_LAGRANGE_TETRAHEDRON = 71_ip
    integer(ip), parameter, public :: VTK_LAGRANGE_HEXAHEDRON = 72_ip
    integer(ip), parameter, public :: VTK_LAGRANGE_WEDGE = 73_ip
    integer(ip), parameter, public :: VTK_LAGRANGE_PYRAMID = 74_ip

    ! Bezier cells
    integer(ip), parameter, public :: VTK_BEZIER_CURVE = 75_ip
    integer(ip), parameter, public :: VTK_BEZIER_TRIANGLE = 76_ip
    integer(ip), parameter, public :: VTK_BEZIER_QUADRILATERAL = 77_ip
    integer(ip), parameter, public :: VTK_BEZIER_TETRAHEDRON = 78_ip
    integer(ip), parameter, public :: VTK_BEZIER_HEXAHEDRON = 79_ip
    integer(ip), parameter, public :: VTK_BEZIER_WEDGE = 80_ip
    integer(ip), parameter, public :: VTK_BEZIER_PYRAMID = 81_ip

    ! Enumeration limit (not a cell type)
    integer(ip), parameter, public :: VTK_NUMBER_OF_CELL_TYPES = 82_ip

    ! Additional names in the installed VTK 9.6 header.
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_CURVE = 60_ip
    integer(ip), parameter, public :: VTK_HIGHER_ORDER_QUADRILATERAL = 62_ip

end module vtkCellType_m
