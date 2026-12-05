! Constants from vtkDataSetAttributes.h (VTK 9.6).
! Class-scoped C++ enums; import selectively with USE, ONLY.
module vtkDataSetAttributes_m
    use vtk_precision_m, only: ip
    implicit none
    private

    ! AttributeTypes
    integer(ip), parameter, public :: SCALARS = 0_ip
    integer(ip), parameter, public :: VECTORS = 1_ip
    integer(ip), parameter, public :: NORMALS = 2_ip
    integer(ip), parameter, public :: TCOORDS = 3_ip
    integer(ip), parameter, public :: TENSORS = 4_ip
    integer(ip), parameter, public :: GLOBALIDS = 5_ip
    integer(ip), parameter, public :: PEDIGREEIDS = 6_ip
    integer(ip), parameter, public :: EDGEFLAG = 7_ip
    integer(ip), parameter, public :: TANGENTS = 8_ip
    integer(ip), parameter, public :: RATIONALWEIGHTS = 9_ip
    integer(ip), parameter, public :: HIGHERORDERDEGREES = 10_ip
    integer(ip), parameter, public :: PROCESSIDS = 11_ip
    integer(ip), parameter, public :: NUM_ATTRIBUTES = 12_ip

    ! AttributeLimitTypes
    integer(ip), parameter, public :: MAX = 0_ip
    integer(ip), parameter, public :: EXACT = 1_ip
    integer(ip), parameter, public :: NOLIMIT = 2_ip

    ! CellGhostTypes
    integer(ip), parameter, public :: DUPLICATECELL = 1_ip
    integer(ip), parameter, public :: HIGHCONNECTIVITYCELL = 2_ip
    integer(ip), parameter, public :: LOWCONNECTIVITYCELL = 4_ip
    integer(ip), parameter, public :: REFINEDCELL = 8_ip
    integer(ip), parameter, public :: EXTERIORCELL = 16_ip
    integer(ip), parameter, public :: HIDDENCELL = 32_ip

    ! PointGhostTypes
    integer(ip), parameter, public :: DUPLICATEPOINT = 1_ip
    integer(ip), parameter, public :: HIDDENPOINT = 2_ip

    ! AttributeCopyOperations
    integer(ip), parameter, public :: COPYTUPLE = 0_ip
    integer(ip), parameter, public :: INTERPOLATE = 1_ip
    integer(ip), parameter, public :: PASSDATA = 2_ip
    integer(ip), parameter, public :: ALLCOPY = 3_ip

end module vtkDataSetAttributes_m
