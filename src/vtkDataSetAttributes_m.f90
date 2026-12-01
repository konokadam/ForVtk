! Constants from vtkDataSetAttributes.h (VTK 9.6).
! Class-scoped C++ enums; import selectively with USE, ONLY.
module vtkDataSetAttributes_m
    implicit none
    private

    ! AttributeTypes
    integer, parameter, public :: SCALARS = 0
    integer, parameter, public :: VECTORS = 1
    integer, parameter, public :: NORMALS = 2
    integer, parameter, public :: TCOORDS = 3
    integer, parameter, public :: TENSORS = 4
    integer, parameter, public :: GLOBALIDS = 5
    integer, parameter, public :: PEDIGREEIDS = 6
    integer, parameter, public :: EDGEFLAG = 7
    integer, parameter, public :: TANGENTS = 8
    integer, parameter, public :: RATIONALWEIGHTS = 9
    integer, parameter, public :: HIGHERORDERDEGREES = 10
    integer, parameter, public :: PROCESSIDS = 11
    integer, parameter, public :: NUM_ATTRIBUTES = 12

    ! AttributeLimitTypes
    integer, parameter, public :: MAX = 0
    integer, parameter, public :: EXACT = 1
    integer, parameter, public :: NOLIMIT = 2

    ! CellGhostTypes
    integer, parameter, public :: DUPLICATECELL = 1
    integer, parameter, public :: HIGHCONNECTIVITYCELL = 2
    integer, parameter, public :: LOWCONNECTIVITYCELL = 4
    integer, parameter, public :: REFINEDCELL = 8
    integer, parameter, public :: EXTERIORCELL = 16
    integer, parameter, public :: HIDDENCELL = 32

    ! PointGhostTypes
    integer, parameter, public :: DUPLICATEPOINT = 1
    integer, parameter, public :: HIDDENPOINT = 2

    ! AttributeCopyOperations
    integer, parameter, public :: COPYTUPLE = 0
    integer, parameter, public :: INTERPOLATE = 1
    integer, parameter, public :: PASSDATA = 2
    integer, parameter, public :: ALLCOPY = 3

end module vtkDataSetAttributes_m
