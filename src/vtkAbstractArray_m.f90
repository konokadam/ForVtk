module vtkAbstractArray_m
    use iso_c_binding, only: c_ptr, c_char, c_null_char, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkStringArray_m, only: vtkStringArray
    implicit none
    private
    public :: vtkAbstractArray, ForVtkGetStringArrayFromFieldData

    type, extends(vtkObjectHandle) :: vtkAbstractArray
    end type

    interface
        function c_get_abstract(field, name) bind(C, name="fv_bn_get_abstract_array") result(p)
            import :: c_ptr, c_char
            type(c_ptr), value :: field
            character(c_char), intent(in) :: name(*)
            type(c_ptr) :: p
        end function
    end interface

contains
    ! ForVtk helper, pending native-style GetAbstractArray type-bound integration.
    subroutine ForVtkGetStringArrayFromFieldData(field, name, array)
        class(vtkObjectHandle), intent(in) :: field
        character(*), intent(in) :: name
        type(vtkStringArray), intent(inout) :: array
        call array%Delete()
        if (.not. c_associated(field%GetInternalHandle())) return
        call array%AdoptInternalHandle( &
            c_get_abstract(field%GetInternalHandle(), trim(name)//c_null_char))
    end subroutine
end module
