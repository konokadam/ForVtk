program forvtk_installed_sdk_smoke
    use vtkXMLUnstructuredGridReader_m, only : vtkXMLUnstructuredGridReader
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader

    call reader%New()
    print '(a)', 'EO_FIX8G32E_EXTERNAL_SDK_CONSUMER_PASS'
    call reader%Delete()
end program forvtk_installed_sdk_smoke
