! Constants from vtkDataObject.h (VTK 9.6).
! Class-scoped C++ enums; import selectively with USE, ONLY.
module vtkDataObject_m
    implicit none
    private

    ! FieldAssociations
    integer, parameter, public :: FIELD_ASSOCIATION_POINTS = 0
    integer, parameter, public :: FIELD_ASSOCIATION_CELLS = 1
    integer, parameter, public :: FIELD_ASSOCIATION_NONE = 2
    integer, parameter, public :: FIELD_ASSOCIATION_POINTS_THEN_CELLS = 3
    integer, parameter, public :: FIELD_ASSOCIATION_VERTICES = 4
    integer, parameter, public :: FIELD_ASSOCIATION_EDGES = 5
    integer, parameter, public :: FIELD_ASSOCIATION_ROWS = 6
    integer, parameter, public :: NUMBER_OF_ASSOCIATIONS = 7

    ! AttributeTypes
    integer, parameter, public :: POINT = 0
    integer, parameter, public :: CELL = 1
    integer, parameter, public :: FIELD = 2
    integer, parameter, public :: POINT_THEN_CELL = 3
    integer, parameter, public :: VERTEX = 4
    integer, parameter, public :: EDGE = 5
    integer, parameter, public :: ROW = 6
    integer, parameter, public :: NUMBER_OF_ATTRIBUTE_TYPES = 7

    ! FieldOperations
    integer, parameter, public :: FIELD_OPERATION_PRESERVED = 0
    integer, parameter, public :: FIELD_OPERATION_REINTERPOLATED = 1
    integer, parameter, public :: FIELD_OPERATION_MODIFIED = 2
    integer, parameter, public :: FIELD_OPERATION_REMOVED = 3

end module vtkDataObject_m
