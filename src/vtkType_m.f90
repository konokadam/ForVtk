module vtkType_m

    implicit none
    private

    ! Fixed identifiers from vtkType.h (VTK 9.6).
    ! Scalar type identifiers
    integer, parameter, public :: VTK_VOID = 0
    integer, parameter, public :: VTK_BIT = 1
    integer, parameter, public :: VTK_CHAR = 2
    integer, parameter, public :: VTK_SIGNED_CHAR = 15
    integer, parameter, public :: VTK_UNSIGNED_CHAR = 3
    integer, parameter, public :: VTK_SHORT = 4
    integer, parameter, public :: VTK_UNSIGNED_SHORT = 5
    integer, parameter, public :: VTK_INT = 6
    integer, parameter, public :: VTK_UNSIGNED_INT = 7
    integer, parameter, public :: VTK_LONG = 8
    integer, parameter, public :: VTK_UNSIGNED_LONG = 9
    integer, parameter, public :: VTK_FLOAT = 10
    integer, parameter, public :: VTK_DOUBLE = 11
    integer, parameter, public :: VTK_ID_TYPE = 12
    integer, parameter, public :: VTK_STRING = 13
    integer, parameter, public :: VTK_OPAQUE = 14
    integer, parameter, public :: VTK_LONG_LONG = 16
    integer, parameter, public :: VTK_UNSIGNED_LONG_LONG = 17
    integer, parameter, public :: VTK_VARIANT = 20
    integer, parameter, public :: VTK_OBJECT = 21

    ! vtkArrayTypes
    integer, parameter, public :: VTK_ABSTRACT_ARRAY = 0
    integer, parameter, public :: VTK_DATA_ARRAY = 1
    integer, parameter, public :: VTK_STRING_ARRAY = 2
    integer, parameter, public :: VTK_VARIANT_ARRAY = 3
    integer, parameter, public :: VTK_BIT_ARRAY = 4
    integer, parameter, public :: VTK_AOS_DATA_ARRAY = 5
    integer, parameter, public :: VTK_SOA_DATA_ARRAY = 6
    integer, parameter, public :: VTK_SCALED_SOA_DATA_ARRAY = 7
    integer, parameter, public :: VTKM_DATA_ARRAY = 8
    integer, parameter, public :: VTK_PERIODIC_DATA_ARRAY = 9
    integer, parameter, public :: VTK_IMPLICIT_ARRAY = 10
    integer, parameter, public :: VTK_AFFINE_ARRAY = 11
    integer, parameter, public :: VTK_COMPOSITE_ARRAY = 12
    integer, parameter, public :: VTK_CONSTANT_ARRAY = 13
    integer, parameter, public :: VTK_INDEXED_ARRAY = 14
    integer, parameter, public :: VTK_STD_FUNCTION_ARRAY = 15
    integer, parameter, public :: VTK_STRIDED_ARRAY = 16
    integer, parameter, public :: VTK_STRUCTURED_POINT_ARRAY = 17
    integer, parameter, public :: VTK_NUM_ARRAY_TYPES = 18

    ! vtkTypesDataObject
    integer, parameter, public :: VTK_POLY_DATA = 0
    integer, parameter, public :: VTK_STRUCTURED_POINTS = 1
    integer, parameter, public :: VTK_STRUCTURED_GRID = 2
    integer, parameter, public :: VTK_RECTILINEAR_GRID = 3
    integer, parameter, public :: VTK_UNSTRUCTURED_GRID = 4
    integer, parameter, public :: VTK_PIECEWISE_FUNCTION = 5
    integer, parameter, public :: VTK_IMAGE_DATA = 6
    integer, parameter, public :: VTK_DATA_OBJECT = 7
    integer, parameter, public :: VTK_DATA_SET = 8
    integer, parameter, public :: VTK_POINT_SET = 9
    integer, parameter, public :: VTK_UNIFORM_GRID = 10
    integer, parameter, public :: VTK_COMPOSITE_DATA_SET = 11
    integer, parameter, public :: VTK_MULTIBLOCK_DATA_SET = 13
    integer, parameter, public :: VTK_GENERIC_DATA_SET = 16
    integer, parameter, public :: VTK_TABLE = 19
    integer, parameter, public :: VTK_GRAPH = 20
    integer, parameter, public :: VTK_TREE = 21
    integer, parameter, public :: VTK_SELECTION = 22
    integer, parameter, public :: VTK_DIRECTED_GRAPH = 23
    integer, parameter, public :: VTK_UNDIRECTED_GRAPH = 24
    integer, parameter, public :: VTK_MULTIPIECE_DATA_SET = 25
    integer, parameter, public :: VTK_DIRECTED_ACYCLIC_GRAPH = 26
    integer, parameter, public :: VTK_ARRAY_DATA = 27
    integer, parameter, public :: VTK_REEB_GRAPH = 28
    integer, parameter, public :: VTK_UNIFORM_GRID_AMR = 29
    integer, parameter, public :: VTK_NON_OVERLAPPING_AMR = 30
    integer, parameter, public :: VTK_OVERLAPPING_AMR = 31
    integer, parameter, public :: VTK_HYPER_TREE_GRID = 32
    integer, parameter, public :: VTK_MOLECULE = 33
    integer, parameter, public :: VTK_PATH = 35
    integer, parameter, public :: VTK_UNSTRUCTURED_GRID_BASE = 36
    integer, parameter, public :: VTK_PARTITIONED_DATA_SET = 37
    integer, parameter, public :: VTK_PARTITIONED_DATA_SET_COLLECTION = 38
    integer, parameter, public :: VTK_UNIFORM_HYPER_TREE_GRID = 39
    integer, parameter, public :: VTK_EXPLICIT_STRUCTURED_GRID = 40
    integer, parameter, public :: VTK_DATA_OBJECT_TREE = 41
    integer, parameter, public :: VTK_ABSTRACT_ELECTRONIC_DATA = 42
    integer, parameter, public :: VTK_OPEN_QUBE_ELECTRONIC_DATA = 43
    integer, parameter, public :: VTK_ANNOTATION = 44
    integer, parameter, public :: VTK_ANNOTATION_LAYERS = 45
    integer, parameter, public :: VTK_BSP_CUTS = 46
    integer, parameter, public :: VTK_GEO_JSON_FEATURE = 47
    integer, parameter, public :: VTK_IMAGE_STENCIL_DATA = 48
    integer, parameter, public :: VTK_CELL_GRID = 49
    integer, parameter, public :: VTK_AMR_DATA_OBJECT = 50
    integer, parameter, public :: VTK_CARTESIAN_GRID = 51
    integer, parameter, public :: VTK_STATISTICAL_MODEL = 52

end module vtkType_m
