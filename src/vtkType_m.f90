module vtkType_m
    use vtk_precision_m, only: ip

    implicit none
    private

    ! Fixed identifiers from vtkType.h (VTK 9.6).
    ! Scalar type identifiers
    integer(ip), parameter, public :: VTK_VOID = 0_ip
    integer(ip), parameter, public :: VTK_BIT = 1_ip
    integer(ip), parameter, public :: VTK_CHAR = 2_ip
    integer(ip), parameter, public :: VTK_SIGNED_CHAR = 15_ip
    integer(ip), parameter, public :: VTK_UNSIGNED_CHAR = 3_ip
    integer(ip), parameter, public :: VTK_SHORT = 4_ip
    integer(ip), parameter, public :: VTK_UNSIGNED_SHORT = 5_ip
    integer(ip), parameter, public :: VTK_INT = 6_ip
    integer(ip), parameter, public :: VTK_UNSIGNED_INT = 7_ip
    integer(ip), parameter, public :: VTK_LONG = 8_ip
    integer(ip), parameter, public :: VTK_UNSIGNED_LONG = 9_ip
    integer(ip), parameter, public :: VTK_FLOAT = 10_ip
    integer(ip), parameter, public :: VTK_DOUBLE = 11_ip
    integer(ip), parameter, public :: VTK_ID_TYPE = 12_ip
    integer(ip), parameter, public :: VTK_STRING = 13_ip
    integer(ip), parameter, public :: VTK_OPAQUE = 14_ip
    integer(ip), parameter, public :: VTK_LONG_LONG = 16_ip
    integer(ip), parameter, public :: VTK_UNSIGNED_LONG_LONG = 17_ip
    integer(ip), parameter, public :: VTK_VARIANT = 20_ip
    integer(ip), parameter, public :: VTK_OBJECT = 21_ip

    ! vtkArrayTypes
    integer(ip), parameter, public :: VTK_ABSTRACT_ARRAY = 0_ip
    integer(ip), parameter, public :: VTK_DATA_ARRAY = 1_ip
    integer(ip), parameter, public :: VTK_STRING_ARRAY = 2_ip
    integer(ip), parameter, public :: VTK_VARIANT_ARRAY = 3_ip
    integer(ip), parameter, public :: VTK_BIT_ARRAY = 4_ip
    integer(ip), parameter, public :: VTK_AOS_DATA_ARRAY = 5_ip
    integer(ip), parameter, public :: VTK_SOA_DATA_ARRAY = 6_ip
    integer(ip), parameter, public :: VTK_SCALED_SOA_DATA_ARRAY = 7_ip
    integer(ip), parameter, public :: VTKM_DATA_ARRAY = 8_ip
    integer(ip), parameter, public :: VTK_PERIODIC_DATA_ARRAY = 9_ip
    integer(ip), parameter, public :: VTK_IMPLICIT_ARRAY = 10_ip
    integer(ip), parameter, public :: VTK_AFFINE_ARRAY = 11_ip
    integer(ip), parameter, public :: VTK_COMPOSITE_ARRAY = 12_ip
    integer(ip), parameter, public :: VTK_CONSTANT_ARRAY = 13_ip
    integer(ip), parameter, public :: VTK_INDEXED_ARRAY = 14_ip
    integer(ip), parameter, public :: VTK_STD_FUNCTION_ARRAY = 15_ip
    integer(ip), parameter, public :: VTK_STRIDED_ARRAY = 16_ip
    integer(ip), parameter, public :: VTK_STRUCTURED_POINT_ARRAY = 17_ip
    integer(ip), parameter, public :: VTK_NUM_ARRAY_TYPES = 18_ip

    ! vtkTypesDataObject
    integer(ip), parameter, public :: VTK_POLY_DATA = 0_ip
    integer(ip), parameter, public :: VTK_STRUCTURED_POINTS = 1_ip
    integer(ip), parameter, public :: VTK_STRUCTURED_GRID = 2_ip
    integer(ip), parameter, public :: VTK_RECTILINEAR_GRID = 3_ip
    integer(ip), parameter, public :: VTK_UNSTRUCTURED_GRID = 4_ip
    integer(ip), parameter, public :: VTK_PIECEWISE_FUNCTION = 5_ip
    integer(ip), parameter, public :: VTK_IMAGE_DATA = 6_ip
    integer(ip), parameter, public :: VTK_DATA_OBJECT = 7_ip
    integer(ip), parameter, public :: VTK_DATA_SET = 8_ip
    integer(ip), parameter, public :: VTK_POINT_SET = 9_ip
    integer(ip), parameter, public :: VTK_UNIFORM_GRID = 10_ip
    integer(ip), parameter, public :: VTK_COMPOSITE_DATA_SET = 11_ip
    integer(ip), parameter, public :: VTK_MULTIBLOCK_DATA_SET = 13_ip
    integer(ip), parameter, public :: VTK_GENERIC_DATA_SET = 16_ip
    integer(ip), parameter, public :: VTK_TABLE = 19_ip
    integer(ip), parameter, public :: VTK_GRAPH = 20_ip
    integer(ip), parameter, public :: VTK_TREE = 21_ip
    integer(ip), parameter, public :: VTK_SELECTION = 22_ip
    integer(ip), parameter, public :: VTK_DIRECTED_GRAPH = 23_ip
    integer(ip), parameter, public :: VTK_UNDIRECTED_GRAPH = 24_ip
    integer(ip), parameter, public :: VTK_MULTIPIECE_DATA_SET = 25_ip
    integer(ip), parameter, public :: VTK_DIRECTED_ACYCLIC_GRAPH = 26_ip
    integer(ip), parameter, public :: VTK_ARRAY_DATA = 27_ip
    integer(ip), parameter, public :: VTK_REEB_GRAPH = 28_ip
    integer(ip), parameter, public :: VTK_UNIFORM_GRID_AMR = 29_ip
    integer(ip), parameter, public :: VTK_NON_OVERLAPPING_AMR = 30_ip
    integer(ip), parameter, public :: VTK_OVERLAPPING_AMR = 31_ip
    integer(ip), parameter, public :: VTK_HYPER_TREE_GRID = 32_ip
    integer(ip), parameter, public :: VTK_MOLECULE = 33_ip
    integer(ip), parameter, public :: VTK_PATH = 35_ip
    integer(ip), parameter, public :: VTK_UNSTRUCTURED_GRID_BASE = 36_ip
    integer(ip), parameter, public :: VTK_PARTITIONED_DATA_SET = 37_ip
    integer(ip), parameter, public :: VTK_PARTITIONED_DATA_SET_COLLECTION = 38_ip
    integer(ip), parameter, public :: VTK_UNIFORM_HYPER_TREE_GRID = 39_ip
    integer(ip), parameter, public :: VTK_EXPLICIT_STRUCTURED_GRID = 40_ip
    integer(ip), parameter, public :: VTK_DATA_OBJECT_TREE = 41_ip
    integer(ip), parameter, public :: VTK_ABSTRACT_ELECTRONIC_DATA = 42_ip
    integer(ip), parameter, public :: VTK_OPEN_QUBE_ELECTRONIC_DATA = 43_ip
    integer(ip), parameter, public :: VTK_ANNOTATION = 44_ip
    integer(ip), parameter, public :: VTK_ANNOTATION_LAYERS = 45_ip
    integer(ip), parameter, public :: VTK_BSP_CUTS = 46_ip
    integer(ip), parameter, public :: VTK_GEO_JSON_FEATURE = 47_ip
    integer(ip), parameter, public :: VTK_IMAGE_STENCIL_DATA = 48_ip
    integer(ip), parameter, public :: VTK_CELL_GRID = 49_ip
    integer(ip), parameter, public :: VTK_AMR_DATA_OBJECT = 50_ip
    integer(ip), parameter, public :: VTK_CARTESIAN_GRID = 51_ip
    integer(ip), parameter, public :: VTK_STATISTICAL_MODEL = 52_ip

end module vtkType_m
