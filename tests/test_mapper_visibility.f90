program test_mapper_visibility
    use vtk_precision_m, only: rp
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkMapper_m, only: VTK_SCALAR_MODE_USE_POINT_FIELD_DATA
    implicit none

    type(vtkDataSetMapper) :: mapper, other
    type(vtkLookupTable) :: lut

    call mapper%New()
    call other%New()
    call other%ScalarVisibilityOff()
    call lut%New()
    call mapper%SetLookupTable(lut)
    call mapper%SetScalarModeToUsePointFieldData()
    call mapper%SelectColorArray('Temperature')
    call mapper%SetScalarRange(-10._rp, 50._rp)
    call mapper%ScalarVisibilityOn()
    call verify(.true.)
    call mapper%ScalarVisibilityOff()
    call verify(.false.)
    call mapper%ScalarVisibilityOn()
    call verify(.true.)
    call mapper%Delete()
    call other%Delete()
    call lut%Delete()
    print *, 'MAPPER_VISIBILITY01_PASS states=1,0,1 independent=1 field=1 range=1'

contains
    subroutine verify(expected)
        logical, intent(in) :: expected
        real(rp) :: limits(2)

        if (mapper%GetScalarVisibility() .neqv. expected) error stop 'Visibility'
        if (other%GetScalarVisibility()) error stop 'Other mapper'
        if (.not. mapper%ForVtkIsColorArraySelected('Temperature')) error stop 'Field'
        if (mapper%ForVtkGetScalarMode() /= VTK_SCALAR_MODE_USE_POINT_FIELD_DATA) error stop 'Mode'
        call mapper%ForVtkGetScalarRange(limits)
        if (.not. all(abs(limits-[-10._rp, 50._rp]) <= 1.e-6_rp)) error stop 'Range'
    end subroutine
end program
