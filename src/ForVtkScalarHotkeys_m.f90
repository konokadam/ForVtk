module ForVtkScalarHotkeys_m
    use iso_c_binding, only: c_ptr, c_int
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    implicit none
    private
    public :: ForVtkEnableScalarHotkeys, ForVtkEnableRangeHotkeys, ForVtkEnableAssociationHotkeys
    interface
        function enable_c(i, m, l, b) bind(c, name='fv_c2b_enable_scalar_hotkeys') result(ok)
            import c_ptr, c_int
            type(c_ptr), value :: i, m, l, b
            integer(c_int) :: ok
        end function
        function association_c(i,m) bind(c,name='ForVtkScalarHotkeys_EnableAssociationHotkeys') result(ok)
            import c_ptr,c_int
            type(c_ptr), value :: i,m
            integer(c_int) :: ok
        end function
        function range_c(i,m,l,b) bind(c,name='ForVtkScalarHotkeys_EnableRangeHotkeys') result(ok)
            import c_ptr,c_int
            type(c_ptr), value :: i,m,l,b
            integer(c_int) :: ok
        end function
    end interface
contains
    logical function ForVtkEnableScalarHotkeys(interactor, mapper, lut, bar) result(ok)
        type(vtkRenderWindowInteractor), intent(in) :: interactor
        type(vtkDataSetMapper), intent(in) :: mapper
        type(vtkLookupTable), intent(in) :: lut
        type(vtkScalarBarActor), intent(in) :: bar
        ok = enable_c(interactor%GetInternalHandle(), mapper%GetInternalHandle(), &
            lut%GetInternalHandle(), bar%GetInternalHandle()) /= 0
    end function
    logical function ForVtkEnableAssociationHotkeys(interactor, mapper) result(ok)
        type(vtkRenderWindowInteractor), intent(in) :: interactor
        type(vtkDataSetMapper), intent(in) :: mapper
        ok = association_c(interactor%GetInternalHandle(), mapper%GetInternalHandle()) /= 0
    end function
    logical function ForVtkEnableRangeHotkeys(interactor,mapper,lut,bar) result(ok)
        type(vtkRenderWindowInteractor), intent(in) :: interactor
        type(vtkDataSetMapper), intent(in) :: mapper
        type(vtkLookupTable), intent(in) :: lut
        type(vtkScalarBarActor), intent(in) :: bar
        ok=range_c(interactor%GetInternalHandle(),mapper%GetInternalHandle(), &
            lut%GetInternalHandle(),bar%GetInternalHandle()) /= 0
    end function
end module
