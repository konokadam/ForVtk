! Constants from vtkDataObject.h (VTK 9.6).
! Class-scoped C++ enums; import selectively with USE, ONLY.
module vtkDataObject_m
    use vtk_precision_m, only: ip
    implicit none
    private

    ! FieldAssociations
    integer(ip), parameter, public :: FIELD_ASSOCIATION_POINTS = 0_ip
    integer(ip), parameter, public :: FIELD_ASSOCIATION_CELLS = 1_ip
    integer(ip), parameter, public :: FIELD_ASSOCIATION_NONE = 2_ip
    integer(ip), parameter, public :: FIELD_ASSOCIATION_POINTS_THEN_CELLS = 3_ip
    integer(ip), parameter, public :: FIELD_ASSOCIATION_VERTICES = 4_ip
    integer(ip), parameter, public :: FIELD_ASSOCIATION_EDGES = 5_ip
    integer(ip), parameter, public :: FIELD_ASSOCIATION_ROWS = 6_ip
    integer(ip), parameter, public :: NUMBER_OF_ASSOCIATIONS = 7_ip

    ! AttributeTypes
    integer(ip), parameter, public :: POINT = 0_ip
    integer(ip), parameter, public :: CELL = 1_ip
    integer(ip), parameter, public :: FIELD = 2_ip
    integer(ip), parameter, public :: POINT_THEN_CELL = 3_ip
    integer(ip), parameter, public :: VERTEX = 4_ip
    integer(ip), parameter, public :: EDGE = 5_ip
    integer(ip), parameter, public :: ROW = 6_ip
    integer(ip), parameter, public :: NUMBER_OF_ATTRIBUTE_TYPES = 7_ip

    ! FieldOperations
    integer(ip), parameter, public :: FIELD_OPERATION_PRESERVED = 0_ip
    integer(ip), parameter, public :: FIELD_OPERATION_REINTERPOLATED = 1_ip
    integer(ip), parameter, public :: FIELD_OPERATION_MODIFIED = 2_ip
    integer(ip), parameter, public :: FIELD_OPERATION_REMOVED = 3_ip

end module vtkDataObject_m
