program example_lookup_table
    use vtk_precision_m, only: rp
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    implicit none
    type(vtkLookupTable) :: lut
    type(vtkDataSetMapper) :: mapper
    real(rp) :: rgba(4), rgb(3), range(2)
    real(rp),parameter :: tol=1.e-10_rp
    ! vtkLookupTable stores RGBA channels as 8-bit values.
    ! 0.5 alpha is rounded to an integer byte and read back quantized.
    real(rp),parameter :: alpha_tol=1._rp/255._rp + tol
    call lut%New()
    call lut%SetRange(10._rp,30._rp)
    call lut%SetNumberOfTableValues(2)
    call lut%Build()
    call lut%SetTableValue(0,1._rp,0._rp,0._rp,1._rp)
    call lut%SetTableValue(1,0._rp,0._rp,1._rp,0.5_rp)
    call lut%GetRange(range)
    if(any(abs(range-[10._rp,30._rp])>tol)) error stop 'RC3-D9 range'
    call lut%GetTableValue(0,rgba)
    if(any(abs(rgba-[1._rp,0._rp,0._rp,1._rp])>tol)) &
        error stop 'RC3-D9 first table entry'
    call lut%GetTableValue(1,rgba)
    if(any(abs(rgba(1:3)-[0._rp,0._rp,1._rp])>tol) .or. &
       abs(rgba(4)-0.5_rp)>alpha_tol) &
        error stop 'RC3-D9 second table entry'
    call lut%GetColor(10._rp,rgb)
    if(any(abs(rgb-[1._rp,0._rp,0._rp])>tol)) error stop 'RC3-D9 lower color'
    call lut%GetColor(30._rp,rgb)
    if(any(abs(rgb-[0._rp,0._rp,1._rp])>tol)) error stop 'RC3-D9 upper color'
    call lut%GetColor(0._rp,rgb)
    if(any(abs(rgb-[1._rp,0._rp,0._rp])>tol)) error stop 'RC3-D9 below range'
    call lut%GetColor(40._rp,rgb)
    if(any(abs(rgb-[0._rp,0._rp,1._rp])>tol)) error stop 'RC3-D9 above range'
    if(abs(lut%GetOpacity(10._rp)-1._rp)>tol) error stop 'RC3-D9 lower opacity'
    if(abs(lut%GetOpacity(30._rp)-0.5_rp)>alpha_tol) error stop 'RC3-D9 upper opacity'
    call mapper%New()
    call mapper%SetLookupTable(lut)
    call mapper%SetScalarRange(10._rp,30._rp)
    call mapper%SetScalarModeToUsePointFieldData()
    call mapper%SetColorModeToMapScalars()
    print *, 'RC3-D9 LUT RGBA AND MAPPER LINK PASS'
    call mapper%Delete()
    call lut%Delete()
end program
