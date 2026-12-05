# PRECISION-01 — lexical inventory

Baseline: v0.1.6-beta release candidate; inventory before patch. Hits include valid ABI uses, imports and conversions; not violations. Manual classification pending.

| Directory | Fortran files | Files with hits | Matching lines |
|---|---:|---:|---:|
| src | 133 | 100 | 2398 |
| examples | 37 | 2 | 9 |
| tests | 76 | 15 | 356 |

First patch: vtkProperty public real arguments/results and enum/representation kinds; explicit conversions at native boundary; background example uses rp. No bind(C) signature or C++ change. Alternate rp configurations not certified.

Full lexical hit list follows.

```text
src/ForVtkDemoScalars_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_associated
src/ForVtkDemoScalars_m.f90:9: import c_ptr,c_int
src/ForVtkDemoScalars_m.f90:11: integer(c_int) :: ok
src/ForVtkDisplayHotkeys_m.f90:2: use iso_c_binding, only: c_ptr, c_int
src/ForVtkDisplayHotkeys_m.f90:10: import c_ptr, c_int
src/ForVtkDisplayHotkeys_m.f90:12: integer(c_int) :: ok
src/ForVtkEnSightGoldVariables_m.f90:5: use iso_c_binding, only: c_int,c_double,c_null_char,c_associated
src/ForVtkEnSightGoldVariables_m.f90:22: real(c_double),intent(out)::x0
src/ForVtkEnSightGoldVariables_m.f90:24: integer(c_int)::a,b
src/ForVtkEnSightGoldVariables_m.f90:27: ok=es_part_info(reader%GetInternalHandle(),int(i,c_int),a,b,x0)==1
src/ForVtkEnSightGoldVariables_m.f90:36: real(c_double),intent(out)::value
src/ForVtkEnSightGoldVariables_m.f90:40: ok=es_scalar(reader%GetInternalHandle(),int(i,c_int),int(association,c_int), &
src/ForVtkEnSightGoldVariables_m.f90:41: trim(name)//c_null_char,int(tuple,c_int),value)==1
src/ForVtkLifecycleDiagnostics_m.f90:2: use iso_c_binding, only: c_ptr, c_int
src/ForVtkLifecycleDiagnostics_m.f90:10: import c_ptr, c_int
src/ForVtkLifecycleDiagnostics_m.f90:12: integer(c_int), value :: stage
src/ForVtkLifecycleDiagnostics_m.f90:20: call diag_c(window%GetInternalHandle(), interactor%GetInternalHandle(), int(stage,c_int))
src/ForVtkPLYRGB_m.f90:4: use iso_c_binding,only:c_associated,c_int,c_signed_char,c_null_char
src/ForVtkPLYRGB_m.f90:19: ok=jd_poly_set_rgb(mesh%GetInternalHandle(),rgb,int(size(rgb,2),c_int))==1
src/ForVtkPLYRGB_m.f90:28: ok=jd_poly_get_rgb(mesh%GetInternalHandle(),rgb,int(size(rgb,2),c_int))==1
src/ForVtkPVDSeriesViewer_m.f90:5: use, intrinsic :: iso_c_binding, only: c_ptr,c_int,c_char,c_null_char
src/ForVtkPVDSeriesViewer_m.f90:231: import c_ptr,c_int,c_char
src/ForVtkPVDSeriesViewer_m.f90:235: integer(c_int) :: status
src/ForVtkScalarHotkeys_m.f90:2: use iso_c_binding, only: c_ptr, c_int
src/ForVtkScalarHotkeys_m.f90:12: import c_ptr, c_int
src/ForVtkScalarHotkeys_m.f90:14: integer(c_int) :: ok
src/ForVtkScalarHotkeys_m.f90:17: import c_ptr,c_int
src/ForVtkScalarHotkeys_m.f90:19: integer(c_int) :: ok
src/ForVtkScalarHotkeys_m.f90:22: import c_ptr,c_int
src/ForVtkScalarHotkeys_m.f90:24: integer(c_int) :: ok
src/ForVtkStructuredColor_m.f90:3: use iso_c_binding, only: c_char,c_int,c_null_char
src/ForVtkStructuredColor_m.f90:9: import :: c_char,c_int
src/ForVtkStructuredColor_m.f90:11: integer(c_int),value :: fmt,display,association,index
src/ForVtkStructuredColor_m.f90:12: integer(c_int) :: ok
src/ForVtkStructuredColor_m.f90:19: ok = native_render(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int),int(association,c_int),int(index,c_int)) /= 0
src/ForVtkStructuredContourVisual_m.f90:3: use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
src/ForVtkStructuredContourVisual_m.f90:11: import :: c_char,c_int,c_double,c_long_long
src/ForVtkStructuredContourVisual_m.f90:13: integer(c_int),value :: fmt,display,color_assoc,color_index,contour_on,contour_assoc,contour_index
src/ForVtkStructuredContourVisual_m.f90:14: real(c_double),intent(in) :: levels(*)
src/ForVtkStructuredContourVisual_m.f90:15: integer(c_int),value :: nlevels,show_gui,contour_visible,scalarbar_visible
src/ForVtkStructuredContourVisual_m.f90:16: real(c_double),intent(in) :: rgb(*)
src/ForVtkStructuredContourVisual_m.f90:17: real(c_double),value :: line_width
src/ForVtkStructuredContourVisual_m.f90:19: integer(c_int) :: status
src/ForVtkStructuredContourVisual_m.f90:28: real(c_double),intent(in) :: levels(:),rgb(3),line_width
src/ForVtkStructuredContourVisual_m.f90:30: integer(c_int) :: status
src/ForVtkStructuredContourVisual_m.f90:35: status=native_visual(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int), &
src/ForVtkStructuredContourVisual_m.f90:36: int(color_assoc,c_int),int(color_index,c_int),merge(1_c_int,0_c_int,contour_on), &
src/ForVtkStructuredContourVisual_m.f90:37: int(contour_assoc,c_int),int(contour_index,c_int),levels,int(size(levels),c_int), &
src/ForVtkStructuredContourVisual_m.f90:38: merge(1_c_int,0_c_int,show_gui),merge(1_c_int,0_c_int,contour_visible), &
src/ForVtkStructuredContourVisual_m.f90:39: merge(1_c_int,0_c_int,scalarbar_visible),rgb,line_width,points,cells)
src/ForVtkStructuredContour_m.f90:3: use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
src/ForVtkStructuredContour_m.f90:10: import :: c_char,c_int,c_double,c_long_long
src/ForVtkStructuredContour_m.f90:12: integer(c_int),value :: fmt,association,index,show_gui
src/ForVtkStructuredContour_m.f90:13: real(c_double),value :: level
src/ForVtkStructuredContour_m.f90:15: integer(c_int) :: status
src/ForVtkStructuredContour_m.f90:22: real(c_double),intent(in) :: level
src/ForVtkStructuredContour_m.f90:25: integer(c_int) :: status
src/ForVtkStructuredContour_m.f90:26: status=native_contour(trim(path)//c_null_char,int(fmt,c_int),int(association,c_int), &
src/ForVtkStructuredContour_m.f90:27: int(index,c_int),level,merge(1_c_int,0_c_int,show_gui),points,cells)
src/ForVtkStructuredMulticontour_m.f90:3: use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
src/ForVtkStructuredMulticontour_m.f90:10: import :: c_char,c_int,c_double,c_long_long
src/ForVtkStructuredMulticontour_m.f90:12: integer(c_int),value :: fmt,display,color_assoc,color_index,contour_on,contour_assoc,contour_index,nlevels,show_gui
src/ForVtkStructuredMulticontour_m.f90:13: real(c_double),intent(in) :: levels(*)
src/ForVtkStructuredMulticontour_m.f90:15: integer(c_int) :: status
src/ForVtkStructuredMulticontour_m.f90:24: real(c_double),intent(in) :: levels(:)
src/ForVtkStructuredMulticontour_m.f90:26: integer(c_int) :: status
src/ForVtkStructuredMulticontour_m.f90:31: status=native_multicontour(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int), &
src/ForVtkStructuredMulticontour_m.f90:32: int(color_assoc,c_int),int(color_index,c_int),merge(1_c_int,0_c_int,contour_on), &
src/ForVtkStructuredMulticontour_m.f90:33: int(contour_assoc,c_int),int(contour_index,c_int),levels,int(size(levels),c_int), &
src/ForVtkStructuredMulticontour_m.f90:34: merge(1_c_int,0_c_int,show_gui),points,cells)
src/ForVtkStructuredReader_m.f90:3: use iso_c_binding, only: c_char,c_null_char,c_int,c_long_long
src/ForVtkStructuredReader_m.f90:9: integer(c_int) function native_probe(path,fmt,points,cells,pa,ca) bind(C,name='ForVtk_probe_structured_file')
src/ForVtkStructuredReader_m.f90:10: import :: c_char,c_int,c_long_long
src/ForVtkStructuredReader_m.f90:12: integer(c_int),value :: fmt
src/ForVtkStructuredReader_m.f90:14: integer(c_int),intent(out) :: pa,ca
src/ForVtkStructuredReader_m.f90:22: integer(c_int),intent(out) :: point_arrays,cell_arrays
src/ForVtkStructuredReader_m.f90:23: integer(c_int) :: fmt,rc
src/ForVtkStructuredReader_m.f90:26: fmt=int(ForVtk_detect_structured_format(trim(path)),c_int)
src/ForVtkStructuredRender_m.f90:3: use iso_c_binding, only: c_char,c_int,c_null_char
src/ForVtkStructuredRender_m.f90:9: import :: c_char,c_int
src/ForVtkStructuredRender_m.f90:11: integer(c_int),value :: fmt,display
src/ForVtkStructuredRender_m.f90:12: integer(c_int) :: ok
src/ForVtkStructuredRender_m.f90:19: ok = native_render(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int)) /= 0
src/ForVtkStructuredScalar_m.f90:3: use iso_c_binding, only: c_char,c_null_char,c_int,c_double
src/ForVtkStructuredScalar_m.f90:9: integer(c_int) function native_scalar(path,fmt,assoc,idx,name,capacity,minimum,maximum) &
src/ForVtkStructuredScalar_m.f90:11: import :: c_char,c_int,c_double
src/ForVtkStructuredScalar_m.f90:13: integer(c_int),value :: fmt,assoc,idx,capacity
src/ForVtkStructuredScalar_m.f90:15: real(c_double),intent(out) :: minimum,maximum
src/ForVtkStructuredScalar_m.f90:24: real(c_double),intent(out) :: minimum,maximum
src/ForVtkStructuredScalar_m.f90:26: integer(c_int) :: fmt,rc
src/ForVtkStructuredScalar_m.f90:28: name='';minimum=0.0_c_double;maximum=0.0_c_double;ok=.false.
src/ForVtkStructuredScalar_m.f90:30: fmt=int(ForVtk_detect_structured_format(trim(path)),c_int)
src/ForVtkStructuredScalar_m.f90:33: rc=native_scalar(trim(path)//c_null_char,fmt,int(association,c_int),int(index,c_int), &
src/ForVtkStructuredScalar_m.f90:34: buffer,int(size(buffer),c_int),minimum,maximum)
src/ForVtkStructuredUnified_m.f90:3: use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
src/ForVtkStructuredUnified_m.f90:10: import :: c_char,c_int,c_double,c_long_long
src/ForVtkStructuredUnified_m.f90:12: integer(c_int),value :: fmt,display,color_assoc,color_index,contour_on,contour_assoc,contour_index,show_gui
src/ForVtkStructuredUnified_m.f90:13: real(c_double),value :: level
src/ForVtkStructuredUnified_m.f90:15: integer(c_int) :: status
src/ForVtkStructuredUnified_m.f90:24: real(c_double),intent(in) :: level
src/ForVtkStructuredUnified_m.f90:26: integer(c_int) :: status
src/ForVtkStructuredUnified_m.f90:27: status=native_unified(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int), &
src/ForVtkStructuredUnified_m.f90:28: int(color_assoc,c_int),int(color_index,c_int),merge(1_c_int,0_c_int,contour_on), &
src/ForVtkStructuredUnified_m.f90:29: int(contour_assoc,c_int),int(contour_index,c_int),level,merge(1_c_int,0_c_int,show_gui),points,cells)
src/ForVtkVTUVTPContourVisual_m.f90:3: use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
src/ForVtkVTUVTPContourVisual_m.f90:11: import :: c_char,c_int,c_double,c_long_long
src/ForVtkVTUVTPContourVisual_m.f90:13: integer(c_int),value :: fmt,display,color_assoc,color_index,contour_on,contour_assoc,contour_index
src/ForVtkVTUVTPContourVisual_m.f90:14: real(c_double),intent(in) :: levels(*)
src/ForVtkVTUVTPContourVisual_m.f90:15: integer(c_int),value :: nlevels,show_gui,contour_visible,scalarbar_visible
src/ForVtkVTUVTPContourVisual_m.f90:16: real(c_double),intent(in) :: rgb(*)
src/ForVtkVTUVTPContourVisual_m.f90:17: real(c_double),value :: line_width
src/ForVtkVTUVTPContourVisual_m.f90:19: integer(c_int) :: status
src/ForVtkVTUVTPContourVisual_m.f90:28: real(c_double),intent(in) :: levels(:),rgb(3),line_width
src/ForVtkVTUVTPContourVisual_m.f90:30: integer(c_int) :: status
src/ForVtkVTUVTPContourVisual_m.f90:35: status=native_visual(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int), &
src/ForVtkVTUVTPContourVisual_m.f90:36: int(color_assoc,c_int),int(color_index,c_int),merge(1_c_int,0_c_int,contour_on), &
src/ForVtkVTUVTPContourVisual_m.f90:37: int(contour_assoc,c_int),int(contour_index,c_int),levels,int(size(levels),c_int), &
src/ForVtkVTUVTPContourVisual_m.f90:38: merge(1_c_int,0_c_int,show_gui),merge(1_c_int,0_c_int,contour_visible), &
src/ForVtkVTUVTPContourVisual_m.f90:39: merge(1_c_int,0_c_int,scalarbar_visible),rgb,line_width,points,cells)
src/vtkActor_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_associated
src/vtkActor_m.f90:29: import c_ptr, c_int
src/vtkActor_m.f90:31: integer(c_int) :: ok
src/vtkAxesActor_m.f90:2: use iso_c_binding, only: c_ptr, c_double, c_int, c_associated, c_char, c_null_char
src/vtkAxesActor_m.f90:69: import c_ptr, c_double
src/vtkAxesActor_m.f90:71: real(c_double), intent(in) :: v(3)
src/vtkAxesActor_m.f90:74: import c_ptr, c_double
src/vtkAxesActor_m.f90:76: real(c_double), intent(out) :: v(3)
src/vtkAxesActor_m.f90:79: import c_ptr, c_double
src/vtkAxesActor_m.f90:81: real(c_double), intent(in) :: v(3)
src/vtkAxesActor_m.f90:84: import c_ptr, c_double
src/vtkAxesActor_m.f90:86: real(c_double), intent(out) :: v(3)
src/vtkAxesActor_m.f90:89: import c_ptr, c_double
src/vtkAxesActor_m.f90:91: real(c_double), intent(in) :: v(3)
src/vtkAxesActor_m.f90:94: import c_ptr, c_double
src/vtkAxesActor_m.f90:96: real(c_double), intent(out) :: v(3)
src/vtkAxesActor_m.f90:99: import c_ptr, c_double
src/vtkAxesActor_m.f90:101: real(c_double), intent(in) :: v(3)
src/vtkAxesActor_m.f90:104: import c_ptr, c_double
src/vtkAxesActor_m.f90:106: real(c_double), intent(out) :: v(3)
src/vtkAxesActor_m.f90:109: import c_ptr, c_int
src/vtkAxesActor_m.f90:111: integer(c_int), value :: v
src/vtkAxesActor_m.f90:113: integer(c_int) function get_coneresolution_c(p) bind(c,name='vtkAxesActor_GetConeResolution')
src/vtkAxesActor_m.f90:114: import c_ptr, c_int
src/vtkAxesActor_m.f90:118: import c_ptr, c_int
src/vtkAxesActor_m.f90:120: integer(c_int), value :: v
src/vtkAxesActor_m.f90:122: integer(c_int) function get_sphereresolution_c(p) bind(c,name='vtkAxesActor_GetSphereResolution')
src/vtkAxesActor_m.f90:123: import c_ptr, c_int
src/vtkAxesActor_m.f90:127: import c_ptr, c_int
src/vtkAxesActor_m.f90:129: integer(c_int), value :: v
src/vtkAxesActor_m.f90:131: integer(c_int) function get_cylinderresolution_c(p) bind(c,name='vtkAxesActor_GetCylinderResolution')
src/vtkAxesActor_m.f90:132: import c_ptr, c_int
src/vtkAxesActor_m.f90:136: import c_ptr, c_double
src/vtkAxesActor_m.f90:138: real(c_double), value :: v
src/vtkAxesActor_m.f90:140: real(c_double) function get_coneradius_c(p) bind(c,name='vtkAxesActor_GetConeRadius')
src/vtkAxesActor_m.f90:141: import c_ptr, c_double
src/vtkAxesActor_m.f90:145: import c_ptr, c_double
src/vtkAxesActor_m.f90:147: real(c_double), value :: v
src/vtkAxesActor_m.f90:149: real(c_double) function get_sphereradius_c(p) bind(c,name='vtkAxesActor_GetSphereRadius')
src/vtkAxesActor_m.f90:150: import c_ptr, c_double
src/vtkAxesActor_m.f90:154: import c_ptr, c_double
src/vtkAxesActor_m.f90:156: real(c_double), value :: v
src/vtkAxesActor_m.f90:158: real(c_double) function get_cylinderradius_c(p) bind(c,name='vtkAxesActor_GetCylinderRadius')
src/vtkAxesActor_m.f90:159: import c_ptr, c_double
src/vtkAxesActor_m.f90:163: import c_ptr, c_int
src/vtkAxesActor_m.f90:165: integer(c_int), value :: v
src/vtkAxesActor_m.f90:167: integer(c_int) function get_shafttype_c(p) bind(c,name='vtkAxesActor_GetShaftType')
src/vtkAxesActor_m.f90:168: import c_ptr, c_int
src/vtkAxesActor_m.f90:172: import c_ptr, c_int
src/vtkAxesActor_m.f90:174: integer(c_int), value :: v
src/vtkAxesActor_m.f90:176: integer(c_int) function get_tiptype_c(p) bind(c,name='vtkAxesActor_GetTipType')
src/vtkAxesActor_m.f90:177: import c_ptr, c_int
src/vtkAxesActor_m.f90:181: import c_ptr, c_int
src/vtkAxesActor_m.f90:183: integer(c_int), value :: v
src/vtkAxesActor_m.f90:185: integer(c_int) function get_axislabels_c(p) bind(c,name='vtkAxesActor_GetAxisLabels')
src/vtkAxesActor_m.f90:186: import c_ptr, c_int
src/vtkAxesActor_m.f90:194: integer(c_int) function get_xaxislabeltext_c(p,v,cap) bind(c,name='vtkAxesActor_GetXAxisLabelText')
src/vtkAxesActor_m.f90:195: import c_ptr,c_char,c_int
src/vtkAxesActor_m.f90:198: integer(c_int), value :: cap
src/vtkAxesActor_m.f90:205: integer(c_int) function get_yaxislabeltext_c(p,v,cap) bind(c,name='vtkAxesActor_GetYAxisLabelText')
src/vtkAxesActor_m.f90:206: import c_ptr,c_char,c_int
src/vtkAxesActor_m.f90:209: integer(c_int), value :: cap
src/vtkAxesActor_m.f90:216: integer(c_int) function get_zaxislabeltext_c(p,v,cap) bind(c,name='vtkAxesActor_GetZAxisLabelText')
src/vtkAxesActor_m.f90:217: import c_ptr,c_char,c_int
src/vtkAxesActor_m.f90:220: integer(c_int), value :: cap
src/vtkAxesActor_m.f90:262: call set_totallength_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxesActor_m.f90:268: real(c_double) :: tmp(3)
src/vtkAxesActor_m.f90:269: tmp = 0.0_c_double
src/vtkAxesActor_m.f90:279: call set_normalizedshaftlength_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxesActor_m.f90:285: real(c_double) :: tmp(3)
src/vtkAxesActor_m.f90:286: tmp = 0.0_c_double
src/vtkAxesActor_m.f90:296: call set_normalizedtiplength_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxesActor_m.f90:302: real(c_double) :: tmp(3)
src/vtkAxesActor_m.f90:303: tmp = 0.0_c_double
src/vtkAxesActor_m.f90:313: call set_normalizedlabelposition_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxesActor_m.f90:319: real(c_double) :: tmp(3)
src/vtkAxesActor_m.f90:320: tmp = 0.0_c_double
src/vtkAxesActor_m.f90:329: call set_coneresolution_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxesActor_m.f90:340: call set_sphereresolution_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxesActor_m.f90:351: call set_cylinderresolution_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxesActor_m.f90:362: call set_coneradius_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxesActor_m.f90:373: call set_sphereradius_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxesActor_m.f90:384: call set_cylinderradius_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxesActor_m.f90:395: call set_shafttype_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxesActor_m.f90:406: call set_tiptype_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxesActor_m.f90:417: call set_axislabels_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxesActor_m.f90:422: v = get_axislabels_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxesActor_m.f90:466: integer(c_int) :: n,copied
src/vtkAxesActor_m.f90:468: n = get_xaxislabeltext_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkAxesActor_m.f90:473: copied = get_xaxislabeltext_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkAxesActor_m.f90:490: integer(c_int) :: n,copied
src/vtkAxesActor_m.f90:492: n = get_yaxislabeltext_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkAxesActor_m.f90:497: copied = get_yaxislabeltext_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkAxesActor_m.f90:514: integer(c_int) :: n,copied
src/vtkAxesActor_m.f90:516: n = get_zaxislabeltext_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkAxesActor_m.f90:521: copied = get_zaxislabeltext_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkAxisActor2D_m.f90:2: use iso_c_binding, only: c_ptr, c_double, c_int, c_associated, c_char, c_null_char
src/vtkAxisActor2D_m.f90:97: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:99: real(c_double), intent(in) :: v(2)
src/vtkAxisActor2D_m.f90:102: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:104: real(c_double), intent(out) :: v(2)
src/vtkAxisActor2D_m.f90:107: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:109: real(c_double), intent(in) :: v(2)
src/vtkAxisActor2D_m.f90:112: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:114: real(c_double), intent(out) :: v(2)
src/vtkAxisActor2D_m.f90:117: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:119: real(c_double), intent(in) :: v(2)
src/vtkAxisActor2D_m.f90:122: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:124: real(c_double), intent(out) :: v(2)
src/vtkAxisActor2D_m.f90:127: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:129: real(c_double), value :: v
src/vtkAxisActor2D_m.f90:132: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:134: real(c_double) :: v
src/vtkAxisActor2D_m.f90:137: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:139: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:142: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:144: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:147: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:149: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:152: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:154: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:157: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:159: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:162: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:164: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:167: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:169: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:172: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:174: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:177: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:179: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:182: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:184: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:187: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:189: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:192: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:194: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:197: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:199: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:202: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:204: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:207: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:209: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:212: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:214: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:217: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:219: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:222: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:224: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:227: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:229: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:232: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:234: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:237: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:239: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:242: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:244: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:247: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:249: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:252: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:254: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:257: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:259: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:262: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:264: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:267: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:269: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:272: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:274: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:277: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:279: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:282: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:284: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:291: integer(c_int) function get_title_c(p,v,cap) bind(c,name="vtkAxisActor2D_GetTitle")
src/vtkAxisActor2D_m.f90:292: import c_ptr,c_char,c_int
src/vtkAxisActor2D_m.f90:295: integer(c_int), value :: cap
src/vtkAxisActor2D_m.f90:302: integer(c_int) function get_labelformat_c(p,v,cap) bind(c,name="vtkAxisActor2D_GetLabelFormat")
src/vtkAxisActor2D_m.f90:303: import c_ptr,c_char,c_int
src/vtkAxisActor2D_m.f90:306: integer(c_int), value :: cap
src/vtkAxisActor2D_m.f90:327: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:329: real(c_double), value :: v
src/vtkAxisActor2D_m.f90:332: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:334: real(c_double) :: v
src/vtkAxisActor2D_m.f90:337: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:339: real(c_double), value :: v
src/vtkAxisActor2D_m.f90:342: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:344: real(c_double) :: v
src/vtkAxisActor2D_m.f90:347: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:349: real(c_double), value :: v
src/vtkAxisActor2D_m.f90:352: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:354: real(c_double) :: v
src/vtkAxisActor2D_m.f90:357: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:359: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:362: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:364: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:367: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:369: integer(c_int), value :: v
src/vtkAxisActor2D_m.f90:372: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:374: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:377: import c_ptr, c_double
src/vtkAxisActor2D_m.f90:379: real(c_double), intent(out) :: v(2)
src/vtkAxisActor2D_m.f90:382: import c_ptr, c_int
src/vtkAxisActor2D_m.f90:384: integer(c_int) :: v
src/vtkAxisActor2D_m.f90:397: call set_point1_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor2D_m.f90:403: real(c_double) :: tmp(2)
src/vtkAxisActor2D_m.f90:404: tmp = 0.0_c_double
src/vtkAxisActor2D_m.f90:414: call set_point2_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor2D_m.f90:420: real(c_double) :: tmp(2)
src/vtkAxisActor2D_m.f90:421: tmp = 0.0_c_double
src/vtkAxisActor2D_m.f90:431: call set_range_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor2D_m.f90:437: real(c_double) :: tmp(2)
src/vtkAxisActor2D_m.f90:438: tmp = 0.0_c_double
src/vtkAxisActor2D_m.f90:448: call set_rulerdistance_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor2D_m.f90:463: call set_numberoflabels_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor2D_m.f90:478: call set_numberofminorticks_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor2D_m.f90:493: call set_ticklength_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor2D_m.f90:508: call set_minorticklength_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor2D_m.f90:523: call set_tickoffset_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor2D_m.f90:538: call set_precision_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor2D_m.f90:553: call set_notation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor2D_m.f90:568: call set_rulermode_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:576: v = get_rulermode_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:593: call set_adjustlabels_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:601: v = get_adjustlabels_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:618: call set_snaplabelstogrid_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:626: v = get_snaplabelstogrid_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:643: call set_skipfirsttick_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:651: v = get_skipfirsttick_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:668: call set_axisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:676: v = get_axisvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:693: call set_tickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:701: v = get_tickvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:718: call set_labelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:726: v = get_labelvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:743: call set_titlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:751: v = get_titlevisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:776: integer(c_int) :: n, copied
src/vtkAxisActor2D_m.f90:779: n = get_title_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkAxisActor2D_m.f90:784: copied = get_title_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkAxisActor2D_m.f90:802: integer(c_int) :: n, copied
src/vtkAxisActor2D_m.f90:805: n = get_labelformat_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkAxisActor2D_m.f90:810: copied = get_labelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkAxisActor2D_m.f90:854: call set_titleposition_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor2D_m.f90:869: call set_fontfactor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor2D_m.f90:884: call set_labelfactor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor2D_m.f90:899: call set_sizefontrelativetoaxis_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:907: v = get_sizefontrelativetoaxis_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:924: call set_usefontsizefromproperty_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor2D_m.f90:932: v = get_usefontsizefromproperty_c(this%GetInternalHandle()) /= 0_c_int
src/vtkAxisActor2D_m.f90:947: real(c_double) :: tmp(2)
src/vtkAxisActor2D_m.f90:948: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double, c_int, c_char, c_null_char
src/vtkAxisActor_m.f90:162: import c_ptr,c_double
src/vtkAxisActor_m.f90:164: real(c_double), intent(in) :: b(6)
src/vtkAxisActor_m.f90:167: import c_ptr,c_double
src/vtkAxisActor_m.f90:169: real(c_double), intent(out) :: b(6)
src/vtkAxisActor_m.f90:172: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:174: real(c_double), intent(in) :: v(3)
src/vtkAxisActor_m.f90:177: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:179: real(c_double), intent(out) :: v(3)
src/vtkAxisActor_m.f90:182: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:184: real(c_double), intent(in) :: v(3)
src/vtkAxisActor_m.f90:187: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:189: real(c_double), intent(out) :: v(3)
src/vtkAxisActor_m.f90:192: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:194: real(c_double), intent(in) :: v(2)
src/vtkAxisActor_m.f90:197: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:199: real(c_double), intent(out) :: v(2)
src/vtkAxisActor_m.f90:202: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:204: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:207: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:209: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:212: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:214: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:217: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:219: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:222: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:224: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:227: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:229: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:232: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:234: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:237: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:239: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:242: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:244: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:247: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:249: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:252: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:254: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:257: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:259: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:262: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:264: integer(c_int), value :: a
src/vtkAxisActor_m.f90:265: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:268: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:270: integer(c_int), value :: a
src/vtkAxisActor_m.f90:271: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:274: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:276: integer(c_int), value :: a
src/vtkAxisActor_m.f90:277: real(c_double), intent(in), value :: v
src/vtkAxisActor_m.f90:280: import c_ptr, c_double, c_int
src/vtkAxisActor_m.f90:282: integer(c_int), value :: a
src/vtkAxisActor_m.f90:283: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:286: import c_ptr, c_int
src/vtkAxisActor_m.f90:288: integer(c_int), value :: v
src/vtkAxisActor_m.f90:291: import c_ptr, c_int
src/vtkAxisActor_m.f90:293: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:296: import c_ptr, c_int
src/vtkAxisActor_m.f90:298: integer(c_int), value :: v
src/vtkAxisActor_m.f90:301: import c_ptr, c_int
src/vtkAxisActor_m.f90:303: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:306: import c_ptr, c_int
src/vtkAxisActor_m.f90:308: integer(c_int), value :: v
src/vtkAxisActor_m.f90:311: import c_ptr, c_int
src/vtkAxisActor_m.f90:313: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:316: import c_ptr, c_int
src/vtkAxisActor_m.f90:318: integer(c_int), value :: v
src/vtkAxisActor_m.f90:321: import c_ptr, c_int
src/vtkAxisActor_m.f90:323: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:326: import c_ptr, c_int
src/vtkAxisActor_m.f90:328: integer(c_int), value :: v
src/vtkAxisActor_m.f90:331: import c_ptr, c_int
src/vtkAxisActor_m.f90:333: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:336: import c_ptr, c_int
src/vtkAxisActor_m.f90:338: integer(c_int), value :: v
src/vtkAxisActor_m.f90:341: import c_ptr, c_int
src/vtkAxisActor_m.f90:343: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:346: import c_ptr, c_int
src/vtkAxisActor_m.f90:348: integer(c_int), value :: v
src/vtkAxisActor_m.f90:351: import c_ptr, c_int
src/vtkAxisActor_m.f90:353: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:356: import c_ptr, c_int
src/vtkAxisActor_m.f90:358: integer(c_int), value :: v
src/vtkAxisActor_m.f90:361: import c_ptr, c_int
src/vtkAxisActor_m.f90:363: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:366: import c_ptr, c_int
src/vtkAxisActor_m.f90:368: integer(c_int), value :: v
src/vtkAxisActor_m.f90:371: import c_ptr, c_int
src/vtkAxisActor_m.f90:373: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:376: import c_ptr, c_int
src/vtkAxisActor_m.f90:378: integer(c_int), value :: v
src/vtkAxisActor_m.f90:381: import c_ptr, c_int
src/vtkAxisActor_m.f90:383: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:386: import c_ptr, c_int
src/vtkAxisActor_m.f90:388: integer(c_int), value :: v
src/vtkAxisActor_m.f90:391: import c_ptr, c_int
src/vtkAxisActor_m.f90:393: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:396: import c_ptr, c_int
src/vtkAxisActor_m.f90:398: integer(c_int), value :: v
src/vtkAxisActor_m.f90:401: import c_ptr, c_int
src/vtkAxisActor_m.f90:403: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:406: import c_ptr, c_int
src/vtkAxisActor_m.f90:408: integer(c_int), value :: v
src/vtkAxisActor_m.f90:411: import c_ptr, c_int
src/vtkAxisActor_m.f90:413: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:416: import c_ptr, c_int
src/vtkAxisActor_m.f90:418: integer(c_int), value :: v
src/vtkAxisActor_m.f90:421: import c_ptr, c_int
src/vtkAxisActor_m.f90:423: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:426: import c_ptr, c_int
src/vtkAxisActor_m.f90:428: integer(c_int), value :: v
src/vtkAxisActor_m.f90:431: import c_ptr, c_int
src/vtkAxisActor_m.f90:433: integer(c_int), intent(out) :: v
src/vtkAxisActor_m.f90:436: import c_ptr, c_double
src/vtkAxisActor_m.f90:438: real(c_double), value :: v
src/vtkAxisActor_m.f90:441: import c_ptr, c_double
src/vtkAxisActor_m.f90:443: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:446: import c_ptr, c_double
src/vtkAxisActor_m.f90:448: real(c_double), value :: v
src/vtkAxisActor_m.f90:451: import c_ptr, c_double
src/vtkAxisActor_m.f90:453: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:456: import c_ptr, c_double
src/vtkAxisActor_m.f90:458: real(c_double), value :: v
src/vtkAxisActor_m.f90:461: import c_ptr, c_double
src/vtkAxisActor_m.f90:463: real(c_double), intent(out) :: v
src/vtkAxisActor_m.f90:470: integer(c_int) function get_title_c(p,v,cap) bind(c,name="vtkAxisActor_GetTitle")
src/vtkAxisActor_m.f90:471: import c_ptr,c_char,c_int
src/vtkAxisActor_m.f90:474: integer(c_int), value :: cap
src/vtkAxisActor_m.f90:481: integer(c_int) function get_labelformat_c(p,v,cap) bind(c,name="vtkAxisActor_GetLabelFormat")
src/vtkAxisActor_m.f90:482: import c_ptr,c_char,c_int
src/vtkAxisActor_m.f90:485: integer(c_int), value :: cap
src/vtkAxisActor_m.f90:569: import c_ptr, c_double
src/vtkAxisActor_m.f90:571: real(c_double), value :: v
src/vtkAxisActor_m.f90:574: import c_ptr, c_double
src/vtkAxisActor_m.f90:576: real(c_double), value :: v
src/vtkAxisActor_m.f90:608: call bounds_c(this%GetInternalHandle(),real(bounds,c_double))
src/vtkAxisActor_m.f90:614: real(c_double) :: b(6)
src/vtkAxisActor_m.f90:615: b = 0.0_c_double
src/vtkAxisActor_m.f90:623: call set_point1_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:629: real(c_double) :: tmp(3)
src/vtkAxisActor_m.f90:630: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:640: call set_point2_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:646: real(c_double) :: tmp(3)
src/vtkAxisActor_m.f90:647: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:657: call set_range_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:663: real(c_double) :: tmp(2)
src/vtkAxisActor_m.f90:664: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:674: call set_majorticksize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:680: real(c_double) :: tmp
src/vtkAxisActor_m.f90:681: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:691: call set_minorticksize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:697: real(c_double) :: tmp
src/vtkAxisActor_m.f90:698: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:708: call set_majorrangestart_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:714: real(c_double) :: tmp
src/vtkAxisActor_m.f90:715: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:725: call set_minorrangestart_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:731: real(c_double) :: tmp
src/vtkAxisActor_m.f90:732: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:742: call set_deltarangemajor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:748: real(c_double) :: tmp
src/vtkAxisActor_m.f90:749: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:759: call set_deltarangeminor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:765: real(c_double) :: tmp
src/vtkAxisActor_m.f90:766: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:777: call set_majorstart_c(this%GetInternalHandle(),int(a,c_int),real(v,c_double))
src/vtkAxisActor_m.f90:784: real(c_double) :: tmp
src/vtkAxisActor_m.f90:785: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:787: call get_majorstart_c(this%GetInternalHandle(),int(a,c_int),tmp)
src/vtkAxisActor_m.f90:796: call set_deltamajor_c(this%GetInternalHandle(),int(a,c_int),real(v,c_double))
src/vtkAxisActor_m.f90:803: real(c_double) :: tmp
src/vtkAxisActor_m.f90:804: tmp = 0.0_c_double
src/vtkAxisActor_m.f90:806: call get_deltamajor_c(this%GetInternalHandle(),int(a,c_int),tmp)
src/vtkAxisActor_m.f90:814: call set_axisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:820: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:824: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:841: call set_tickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:847: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:851: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:868: call set_labelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:874: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:878: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:895: call set_titlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:901: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:905: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:922: call set_exponentvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:928: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:932: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:949: call set_minorticksvisible_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:955: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:959: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:976: call set_drawgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:982: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:986: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:1003: call set_drawinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:1009: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1013: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:1030: call set_drawgridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:1036: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1040: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:1057: call set_drawgridlinesonly_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:1063: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1067: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:1084: call set_log_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkAxisActor_m.f90:1090: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1094: v = tmp /= 0_c_int
src/vtkAxisActor_m.f90:1111: call set_axistype_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor_m.f90:1117: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1128: call set_axisposition_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor_m.f90:1134: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1145: call set_ticklocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor_m.f90:1151: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1162: call set_drawgridlineslocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkAxisActor_m.f90:1168: integer(c_int) :: tmp
src/vtkAxisActor_m.f90:1179: call set_gridlinexlength_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:1185: real(c_double) :: tmp
src/vtkAxisActor_m.f90:1196: call set_gridlineylength_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:1202: real(c_double) :: tmp
src/vtkAxisActor_m.f90:1213: call set_gridlinezlength_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:1219: real(c_double) :: tmp
src/vtkAxisActor_m.f90:1238: integer(c_int) :: n, copied
src/vtkAxisActor_m.f90:1241: n = get_title_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkAxisActor_m.f90:1246: copied = get_title_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkAxisActor_m.f90:1264: integer(c_int) :: n, copied
src/vtkAxisActor_m.f90:1267: n = get_labelformat_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkAxisActor_m.f90:1272: copied = get_labelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkAxisActor_m.f90:1485: call visual_settitlescale_c(this%GetInternalHandle(),real(v,c_double))
src/vtkAxisActor_m.f90:1491: call visual_setlabelscale_c(this%GetInternalHandle(),real(v,c_double))
src/vtkBox_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double
src/vtkBox_m.f90:23: import c_ptr, c_double
src/vtkBox_m.f90:25: real(c_double), intent(in) :: v(6)
src/vtkBox_m.f90:29: import c_ptr, c_double
src/vtkBox_m.f90:31: real(c_double), intent(out) :: v(6)
src/vtkBox_m.f90:46: call setbounds_c(this%GetInternalHandle(), real(v,c_double))
src/vtkBox_m.f90:52: real(c_double) :: tmp(6)
src/vtkBox_m.f90:54: tmp = 0.0_c_double
src/vtkCamera_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double, c_int
src/vtkCamera_m.f90:47: import c_ptr, c_double
src/vtkCamera_m.f90:49: real(c_double), value :: v
src/vtkCamera_m.f90:52: import c_ptr, c_double
src/vtkCamera_m.f90:54: real(c_double), value :: v
src/vtkCamera_m.f90:57: import c_ptr, c_double
src/vtkCamera_m.f90:59: real(c_double), value :: v
src/vtkCamera_m.f90:62: import c_ptr,c_double
src/vtkCamera_m.f90:64: real(c_double), intent(in) :: v(2)
src/vtkCamera_m.f90:67: import c_ptr,c_double
src/vtkCamera_m.f90:69: real(c_double), intent(out) :: v(2)
src/vtkCamera_m.f90:76: import c_ptr,c_double
src/vtkCamera_m.f90:78: real(c_double), value :: v
src/vtkCamera_m.f90:81: import c_ptr,c_double
src/vtkCamera_m.f90:83: real(c_double) :: v
src/vtkCamera_m.f90:86: import c_ptr, c_double
src/vtkCamera_m.f90:88: real(c_double), intent(in) :: v(3)
src/vtkCamera_m.f90:92: import c_ptr, c_double
src/vtkCamera_m.f90:94: real(c_double), intent(out) :: v(3)
src/vtkCamera_m.f90:98: import c_ptr, c_double
src/vtkCamera_m.f90:100: real(c_double), intent(in) :: v(3)
src/vtkCamera_m.f90:104: import c_ptr, c_double
src/vtkCamera_m.f90:106: real(c_double), intent(out) :: v(3)
src/vtkCamera_m.f90:110: import c_ptr, c_double
src/vtkCamera_m.f90:112: real(c_double), intent(in) :: v(3)
src/vtkCamera_m.f90:116: import c_ptr, c_double
src/vtkCamera_m.f90:118: real(c_double), intent(out) :: v(3)
src/vtkCamera_m.f90:122: import c_ptr, c_double
src/vtkCamera_m.f90:124: real(c_double), intent(out) :: v(3)
src/vtkCamera_m.f90:128: import c_ptr, c_double
src/vtkCamera_m.f90:130: real(c_double), value :: v
src/vtkCamera_m.f90:134: import c_ptr, c_double
src/vtkCamera_m.f90:136: real(c_double) :: v
src/vtkCamera_m.f90:145: import c_ptr, c_int
src/vtkCamera_m.f90:147: integer(c_int), value :: v
src/vtkCamera_m.f90:151: import c_ptr, c_int
src/vtkCamera_m.f90:153: integer(c_int) :: v
src/vtkCamera_m.f90:170: call visual_azimuth_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCamera_m.f90:176: call visual_elevation_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCamera_m.f90:182: call visual_zoom_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCamera_m.f90:188: call set_range_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCamera_m.f90:194: real(c_double) :: tmp(2)
src/vtkCamera_m.f90:195: tmp = 0.0_c_double
src/vtkCamera_m.f90:210: call set_scale_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCamera_m.f90:226: call set_position_c(this%GetInternalHandle(), real(v, c_double))
src/vtkCamera_m.f90:239: real(c_double) :: tmp(3)
src/vtkCamera_m.f90:241: tmp = 0.0_c_double
src/vtkCamera_m.f90:252: call set_focal_point_c(this%GetInternalHandle(), real(v, c_double))
src/vtkCamera_m.f90:265: real(c_double) :: tmp(3)
src/vtkCamera_m.f90:267: tmp = 0.0_c_double
src/vtkCamera_m.f90:278: call set_view_up_c(this%GetInternalHandle(), real(v, c_double))
src/vtkCamera_m.f90:291: real(c_double) :: tmp(3)
src/vtkCamera_m.f90:293: tmp = 0.0_c_double
src/vtkCamera_m.f90:302: real(c_double) :: tmp(3)
src/vtkCamera_m.f90:304: tmp = 0.0_c_double
src/vtkCamera_m.f90:315: call set_distance_c(this%GetInternalHandle(), real(v, c_double))
src/vtkCamera_m.f90:339: call set_projection_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
src/vtkCamera_m.f90:348: v = get_projection_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCellData_m.f90:12: use iso_c_binding,only:c_associated,c_null_char,c_ptr,c_int
src/vtkCellData_m.f90:34: import c_ptr, c_int
src/vtkCellData_m.f90:36: integer(c_int), value :: index
src/vtkCellData_m.f90:51: integer(c_int) function c_add_string(field, array) bind(C, name="fv_br_add_string")
src/vtkCellData_m.f90:52: import :: c_ptr, c_int
src/vtkCellData_m.f90:58: integer(c_int) function vtkDataSetAttributes_GetNumberOfArrays(p) bind(C,name="vtkDataSetAttributes_GetNumberOfArrays")
src/vtkCellData_m.f90:59: import :: c_ptr,c_int
src/vtkCellData_m.f90:62: integer(c_int) function vtkDataSetAttributes_GetArrayName(p,idx,buf,capacity) bind(C,name="vtkDataSetAttributes_GetArrayName")
src/vtkCellData_m.f90:63: import :: c_ptr,c_int,c_signed_char
src/vtkCellData_m.f90:65: integer(c_int),value :: idx,capacity
src/vtkCellData_m.f90:108: call array%AdoptInternalHandle(c_get_indexed(this%GetInternalHandle(), int(index, c_int)))
src/vtkCellData_m.f90:153: n=vtkDataSetAttributes_GetArrayName(this%GetInternalHandle(),int(index,c_int),bytes,1024_c_int)
src/vtkClipDataSet_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_double, c_associated, c_char, c_null_char
src/vtkClipDataSet_m.f90:61: import c_ptr, c_int, c_char
src/vtkClipDataSet_m.f90:63: integer(c_int), value :: array_index, port, connection, association
src/vtkClipDataSet_m.f90:76: import c_ptr, c_double
src/vtkClipDataSet_m.f90:78: real(c_double), value :: v
src/vtkClipDataSet_m.f90:81: import c_ptr, c_double
src/vtkClipDataSet_m.f90:83: real(c_double) :: v
src/vtkClipDataSet_m.f90:86: import c_ptr, c_int
src/vtkClipDataSet_m.f90:88: integer(c_int), value :: v
src/vtkClipDataSet_m.f90:91: import c_ptr, c_int
src/vtkClipDataSet_m.f90:93: integer(c_int) :: v
src/vtkClipDataSet_m.f90:96: import c_ptr, c_int
src/vtkClipDataSet_m.f90:98: integer(c_int), value :: v
src/vtkClipDataSet_m.f90:101: import c_ptr, c_int
src/vtkClipDataSet_m.f90:103: integer(c_int) :: v
src/vtkClipDataSet_m.f90:106: import c_ptr, c_int
src/vtkClipDataSet_m.f90:108: integer(c_int), value :: v
src/vtkClipDataSet_m.f90:111: import c_ptr, c_int
src/vtkClipDataSet_m.f90:113: integer(c_int) :: v
src/vtkClipDataSet_m.f90:122: import c_ptr, c_int
src/vtkClipDataSet_m.f90:124: integer(c_int), value :: v
src/vtkClipDataSet_m.f90:128: import c_ptr, c_int
src/vtkClipDataSet_m.f90:130: integer(c_int) :: v
src/vtkClipDataSet_m.f90:134: import c_ptr, c_int
src/vtkClipDataSet_m.f90:136: integer(c_int), value :: v
src/vtkClipDataSet_m.f90:140: import c_ptr, c_int
src/vtkClipDataSet_m.f90:142: integer(c_int) :: v
src/vtkClipDataSet_m.f90:146: import c_ptr, c_int
src/vtkClipDataSet_m.f90:148: integer(c_int), value :: v
src/vtkClipDataSet_m.f90:152: import c_ptr, c_int
src/vtkClipDataSet_m.f90:154: integer(c_int) :: v
src/vtkClipDataSet_m.f90:186: call set_input_array_to_process_c(this%GetInternalHandle(), int(array_index, c_int), &
src/vtkClipDataSet_m.f90:187: int(port, c_int), int(connection, c_int), int(association, c_int), &
src/vtkClipDataSet_m.f90:204: if (c_associated(this%GetInternalHandle())) call set_Value_c(this%GetInternalHandle(), real(v,c_double))
src/vtkClipDataSet_m.f90:218: call set_inside_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipDataSet_m.f90:227: if (c_associated(this%GetInternalHandle())) v = get_inside_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipDataSet_m.f90:244: call set_scalars_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipDataSet_m.f90:253: v = get_scalars_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipDataSet_m.f90:271: call set_clipped_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipDataSet_m.f90:280: v = get_clipped_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipDataSet_m.f90:306: call set_usevalueasoffset_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipDataSet_m.f90:315: v = get_usevalueasoffset_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipDataSet_m.f90:333: call set_stableclipnonlinear_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipDataSet_m.f90:342: v = get_stableclipnonlinear_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipDataSet_m.f90:360: call set_outputpointsprecision_c(this%GetInternalHandle(), int(v,c_int))
src/vtkClipPolyData_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_double, c_associated, c_char, c_null_char
src/vtkClipPolyData_m.f90:53: import c_ptr, c_int, c_char
src/vtkClipPolyData_m.f90:55: integer(c_int), value :: array_index, port, connection, association
src/vtkClipPolyData_m.f90:68: import c_ptr, c_double
src/vtkClipPolyData_m.f90:70: real(c_double), value :: v
src/vtkClipPolyData_m.f90:73: import c_ptr, c_double
src/vtkClipPolyData_m.f90:75: real(c_double) :: v
src/vtkClipPolyData_m.f90:78: import c_ptr, c_int
src/vtkClipPolyData_m.f90:80: integer(c_int), value :: v
src/vtkClipPolyData_m.f90:83: import c_ptr, c_int
src/vtkClipPolyData_m.f90:85: integer(c_int) :: v
src/vtkClipPolyData_m.f90:88: import c_ptr, c_int
src/vtkClipPolyData_m.f90:90: integer(c_int), value :: v
src/vtkClipPolyData_m.f90:93: import c_ptr, c_int
src/vtkClipPolyData_m.f90:95: integer(c_int) :: v
src/vtkClipPolyData_m.f90:98: import c_ptr, c_int
src/vtkClipPolyData_m.f90:100: integer(c_int), value :: v
src/vtkClipPolyData_m.f90:103: import c_ptr, c_int
src/vtkClipPolyData_m.f90:105: integer(c_int) :: v
src/vtkClipPolyData_m.f90:114: import c_ptr, c_int
src/vtkClipPolyData_m.f90:116: integer(c_int), value :: v
src/vtkClipPolyData_m.f90:120: import c_ptr, c_int
src/vtkClipPolyData_m.f90:122: integer(c_int) :: v
src/vtkClipPolyData_m.f90:154: call set_input_array_to_process_c(this%GetInternalHandle(), int(array_index, c_int), &
src/vtkClipPolyData_m.f90:155: int(port, c_int), int(connection, c_int), int(association, c_int), &
src/vtkClipPolyData_m.f90:172: if (c_associated(this%GetInternalHandle())) call set_Value_c(this%GetInternalHandle(), real(v,c_double))
src/vtkClipPolyData_m.f90:186: call set_inside_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipPolyData_m.f90:195: if (c_associated(this%GetInternalHandle())) v = get_inside_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipPolyData_m.f90:212: call set_scalars_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipPolyData_m.f90:221: v = get_scalars_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipPolyData_m.f90:239: call set_clipped_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkClipPolyData_m.f90:248: v = get_clipped_c(this%GetInternalHandle()) /= 0_c_int
src/vtkClipPolyData_m.f90:274: call set_outputpointsprecision_c(this%GetInternalHandle(), int(v,c_int))
src/vtkContourFilter_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_double, c_associated, c_char, c_null_char
src/vtkContourFilter_m.f90:31: import c_ptr,c_int,c_double
src/vtkContourFilter_m.f90:33: integer(c_int), value :: i
src/vtkContourFilter_m.f90:34: real(c_double), value :: v
src/vtkContourFilter_m.f90:37: import c_ptr,c_int,c_double
src/vtkContourFilter_m.f90:39: integer(c_int), value :: i
src/vtkContourFilter_m.f90:40: real(c_double) :: v
src/vtkContourFilter_m.f90:43: import c_ptr,c_int
src/vtkContourFilter_m.f90:45: integer(c_int) :: n
src/vtkContourFilter_m.f90:48: import c_ptr,c_int,c_double
src/vtkContourFilter_m.f90:50: integer(c_int), value :: n
src/vtkContourFilter_m.f90:51: real(c_double), value :: lo,hi
src/vtkContourFilter_m.f90:55: import c_ptr, c_int, c_char
src/vtkContourFilter_m.f90:57: integer(c_int), value :: array_index, port, connection, association
src/vtkContourFilter_m.f90:83: real(c_double), intent(in) :: v
src/vtkContourFilter_m.f90:84: if(c_associated(this%GetInternalHandle())) call value_c(this%GetInternalHandle(),int(i,c_int),v)
src/vtkContourFilter_m.f90:89: real(c_double) :: v
src/vtkContourFilter_m.f90:90: v=0.0_c_double
src/vtkContourFilter_m.f90:91: if(c_associated(this%GetInternalHandle())) v=get_value_c(this%GetInternalHandle(),int(i,c_int))
src/vtkContourFilter_m.f90:102: real(c_double), intent(in) :: lo,hi
src/vtkContourFilter_m.f90:103: if(c_associated(this%GetInternalHandle())) call generate_c(this%GetInternalHandle(),int(n,c_int),lo,hi)
src/vtkContourFilter_m.f90:115: call set_input_array_to_process_c(this%GetInternalHandle(), int(array_index, c_int), &
src/vtkContourFilter_m.f90:116: int(port, c_int), int(connection, c_int), int(association, c_int), &
src/vtkCubeAxesActor_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double, c_char, c_null_char, c_int
src/vtkCubeAxesActor_m.f90:199: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:201: real(c_double), intent(in) :: b(6)
src/vtkCubeAxesActor_m.f90:204: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:206: real(c_double), intent(out) :: b(6)
src/vtkCubeAxesActor_m.f90:209: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:211: real(c_double), intent(in) :: v(2)
src/vtkCubeAxesActor_m.f90:214: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:216: real(c_double), intent(out) :: v(2)
src/vtkCubeAxesActor_m.f90:224: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:227: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:228: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:236: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:239: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:240: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:248: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:251: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:252: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:255: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:257: real(c_double), intent(in) :: v(2)
src/vtkCubeAxesActor_m.f90:260: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:262: real(c_double), intent(out) :: v(2)
src/vtkCubeAxesActor_m.f90:270: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:273: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:274: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:282: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:285: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:286: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:294: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:297: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:298: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:301: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:303: real(c_double), intent(in) :: v(2)
src/vtkCubeAxesActor_m.f90:306: import c_ptr,c_double
src/vtkCubeAxesActor_m.f90:308: real(c_double), intent(out) :: v(2)
src/vtkCubeAxesActor_m.f90:316: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:319: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:320: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:328: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:331: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:332: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:340: import c_ptr,c_char,c_int
src/vtkCubeAxesActor_m.f90:343: integer(c_int), value :: capacity
src/vtkCubeAxesActor_m.f90:344: integer(c_int) :: length
src/vtkCubeAxesActor_m.f90:347: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:349: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:352: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:354: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:357: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:359: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:362: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:364: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:367: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:369: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:372: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:374: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:377: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:379: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:382: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:384: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:387: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:389: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:392: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:394: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:397: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:399: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:402: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:404: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:407: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:409: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:412: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:414: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:417: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:419: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:422: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:424: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:427: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:429: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:432: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:434: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:437: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:439: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:442: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:444: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:447: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:449: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:452: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:454: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:457: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:459: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:462: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:464: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:467: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:469: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:472: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:474: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:477: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:479: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:482: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:484: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:487: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:489: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:492: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:494: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:497: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:499: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:502: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:504: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:507: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:509: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:512: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:514: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:517: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:519: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:522: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:524: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:527: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:529: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:532: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:534: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:537: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:539: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:542: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:544: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:547: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:549: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:552: import c_ptr,c_int
src/vtkCubeAxesActor_m.f90:554: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:557: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:559: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:562: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:564: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:567: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:569: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:572: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:574: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:577: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:579: integer(c_int), value :: v
src/vtkCubeAxesActor_m.f90:582: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:584: integer(c_int) :: v
src/vtkCubeAxesActor_m.f90:587: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:589: integer(c_int), value :: axis
src/vtkCubeAxesActor_m.f90:593: import c_ptr, c_int
src/vtkCubeAxesActor_m.f90:595: integer(c_int), value :: axis
src/vtkCubeAxesActor_m.f90:707: import c_ptr, c_double
src/vtkCubeAxesActor_m.f90:709: real(c_double), value :: v
src/vtkCubeAxesActor_m.f90:712: import c_ptr, c_double
src/vtkCubeAxesActor_m.f90:714: real(c_double), value :: v
src/vtkCubeAxesActor_m.f90:717: import c_ptr, c_double
src/vtkCubeAxesActor_m.f90:719: real(c_double) :: v
src/vtkCubeAxesActor_m.f90:747: call bounds_c(this%GetInternalHandle(),real(bounds,c_double))
src/vtkCubeAxesActor_m.f90:753: real(c_double) :: b(6)
src/vtkCubeAxesActor_m.f90:754: b = 0.0_c_double
src/vtkCubeAxesActor_m.f90:761: if (c_associated(this%GetInternalHandle())) call set_xaxisrange_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCubeAxesActor_m.f90:767: real(c_double) :: tmp(2)
src/vtkCubeAxesActor_m.f90:768: tmp = 0.0_c_double
src/vtkCubeAxesActor_m.f90:785: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:787: n = get_xtitle_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:791: copied = get_xtitle_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:809: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:811: n = get_xunits_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:815: copied = get_xunits_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:833: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:835: n = get_xlabelformat_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:839: copied = get_xlabelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:848: if (c_associated(this%GetInternalHandle())) call set_yaxisrange_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCubeAxesActor_m.f90:854: real(c_double) :: tmp(2)
src/vtkCubeAxesActor_m.f90:855: tmp = 0.0_c_double
src/vtkCubeAxesActor_m.f90:872: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:874: n = get_ytitle_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:878: copied = get_ytitle_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:896: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:898: n = get_yunits_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:902: copied = get_yunits_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:920: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:922: n = get_ylabelformat_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:926: copied = get_ylabelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:935: if (c_associated(this%GetInternalHandle())) call set_zaxisrange_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCubeAxesActor_m.f90:941: real(c_double) :: tmp(2)
src/vtkCubeAxesActor_m.f90:942: tmp = 0.0_c_double
src/vtkCubeAxesActor_m.f90:959: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:961: n = get_ztitle_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:965: copied = get_ztitle_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:983: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:985: n = get_zunits_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:989: copied = get_zunits_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:1007: integer(c_int) :: n, copied
src/vtkCubeAxesActor_m.f90:1009: n = get_zlabelformat_c(this%GetInternalHandle(),probe,0_c_int)
src/vtkCubeAxesActor_m.f90:1013: copied = get_zlabelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
src/vtkCubeAxesActor_m.f90:1022: call set_xaxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1027: v = get_xaxisvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1043: call set_xaxislabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1048: v = get_xaxislabelvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1064: call set_xaxistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1069: v = get_xaxistickvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1085: call set_xaxisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1090: v = get_xaxisminortickvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1106: call set_drawxgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1111: v = get_drawxgridlines_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1127: call set_drawxinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1132: v = get_drawxinnergridlines_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1148: call set_drawxgridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1153: v = get_drawxgridpolys_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1169: call set_yaxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1174: v = get_yaxisvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1190: call set_yaxislabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1195: v = get_yaxislabelvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1211: call set_yaxistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1216: v = get_yaxistickvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1232: call set_yaxisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1237: v = get_yaxisminortickvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1253: call set_drawygridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1258: v = get_drawygridlines_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1274: call set_drawyinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1279: v = get_drawyinnergridlines_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1295: call set_drawygridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1300: v = get_drawygridpolys_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1316: call set_zaxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1321: v = get_zaxisvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1337: call set_zaxislabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1342: v = get_zaxislabelvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1358: call set_zaxistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1363: v = get_zaxistickvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1379: call set_zaxisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1384: v = get_zaxisminortickvisibility_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1400: call set_drawzgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1405: v = get_drawzgridlines_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1421: call set_drawzinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1426: v = get_drawzinnergridlines_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1442: call set_drawzgridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkCubeAxesActor_m.f90:1447: v = get_drawzgridpolys_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCubeAxesActor_m.f90:1463: call set_flymode_c(this%GetInternalHandle(),int(v,c_int))
src/vtkCubeAxesActor_m.f90:1499: call set_ticklocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkCubeAxesActor_m.f90:1525: call set_gridlinelocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkCubeAxesActor_m.f90:1539: call property%AdoptInternalHandle(gettitletextproperty_c(this%GetInternalHandle(),int(axis,c_int)))
src/vtkCubeAxesActor_m.f90:1547: call property%AdoptInternalHandle(getlabeltextproperty_c(this%GetInternalHandle(),int(axis,c_int)))
src/vtkCubeAxesActor_m.f90:1756: call visual_setscreensize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCubeAxesActor_m.f90:1762: call visual_setlabeloffset_c(this%GetInternalHandle(),real(v,c_double))
src/vtkCutter_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_int64_t, c_double, c_associated
src/vtkCutter_m.f90:70: import c_ptr, c_int, c_double
src/vtkCutter_m.f90:72: integer(c_int), value :: i
src/vtkCutter_m.f90:73: real(c_double), value :: v
src/vtkCutter_m.f90:76: import c_ptr, c_int, c_double
src/vtkCutter_m.f90:78: integer(c_int), value :: i
src/vtkCutter_m.f90:79: real(c_double) :: v
src/vtkCutter_m.f90:82: import c_ptr, c_int
src/vtkCutter_m.f90:84: integer(c_int), value :: n
src/vtkCutter_m.f90:87: import c_ptr, c_int64_t
src/vtkCutter_m.f90:89: integer(c_int64_t) :: n
src/vtkCutter_m.f90:101: import c_ptr, c_int
src/vtkCutter_m.f90:103: integer(c_int), value :: v
src/vtkCutter_m.f90:106: import c_ptr, c_int
src/vtkCutter_m.f90:108: integer(c_int) :: v
src/vtkCutter_m.f90:111: import c_ptr, c_int
src/vtkCutter_m.f90:113: integer(c_int), value :: v
src/vtkCutter_m.f90:116: import c_ptr, c_int
src/vtkCutter_m.f90:118: integer(c_int) :: v
src/vtkCutter_m.f90:121: import c_ptr, c_int
src/vtkCutter_m.f90:123: integer(c_int), value :: v
src/vtkCutter_m.f90:126: import c_ptr, c_int
src/vtkCutter_m.f90:128: integer(c_int) :: v
src/vtkCutter_m.f90:131: import c_ptr, c_int
src/vtkCutter_m.f90:133: integer(c_int), value :: v
src/vtkCutter_m.f90:136: import c_ptr, c_int
src/vtkCutter_m.f90:138: integer(c_int) :: v
src/vtkCutter_m.f90:141: import c_ptr, c_int, c_double
src/vtkCutter_m.f90:143: integer(c_int), value :: n
src/vtkCutter_m.f90:144: real(c_double), value :: lo,hi
src/vtkCutter_m.f90:216: call set_value_c(this%GetInternalHandle(), int(i,c_int), real(v,c_double))
src/vtkCutter_m.f90:226: v = real(get_value_c(this%GetInternalHandle(), int(i,c_int)),rp)
src/vtkCutter_m.f90:234: call set_count_c(this%GetInternalHandle(), int(n,c_int))
src/vtkCutter_m.f90:265: call setgeneratetriangles_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkCutter_m.f90:274: v = getgeneratetriangles_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCutter_m.f90:294: call setgeneratecutscalars_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkCutter_m.f90:303: v = getgeneratecutscalars_c(this%GetInternalHandle()) /= 0_c_int
src/vtkCutter_m.f90:323: call setsortby_c(this%GetInternalHandle(), int(v,c_int))
src/vtkCutter_m.f90:352: call setoutputpointsprecision_c(this%GetInternalHandle(), int(v,c_int))
src/vtkCutter_m.f90:370: call generate_c(this%GetInternalHandle(), int(n,c_int), real(lo,c_double), real(hi,c_double))
src/vtkCylinder_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double
src/vtkCylinder_m.f90:27: import c_ptr, c_double
src/vtkCylinder_m.f90:29: real(c_double), intent(in) :: v(3)
src/vtkCylinder_m.f90:33: import c_ptr, c_double
src/vtkCylinder_m.f90:35: real(c_double), intent(out) :: v(3)
src/vtkCylinder_m.f90:39: import c_ptr, c_double
src/vtkCylinder_m.f90:41: real(c_double), intent(in) :: v(3)
src/vtkCylinder_m.f90:45: import c_ptr, c_double
src/vtkCylinder_m.f90:47: real(c_double), intent(out) :: v(3)
src/vtkCylinder_m.f90:51: import c_ptr, c_double
src/vtkCylinder_m.f90:53: real(c_double), intent(in), value :: v
src/vtkCylinder_m.f90:57: import c_ptr, c_double
src/vtkCylinder_m.f90:59: real(c_double), intent(out) :: v
src/vtkCylinder_m.f90:74: call setcenter_c(this%GetInternalHandle(), real(v,c_double))
src/vtkCylinder_m.f90:80: real(c_double) :: tmp(3)
src/vtkCylinder_m.f90:82: tmp = 0.0_c_double
src/vtkCylinder_m.f90:93: call setaxis_c(this%GetInternalHandle(), real(v,c_double))
src/vtkCylinder_m.f90:99: real(c_double) :: tmp(3)
src/vtkCylinder_m.f90:101: tmp = 0.0_c_double
src/vtkCylinder_m.f90:112: call setradius_c(this%GetInternalHandle(), real(v,c_double))
src/vtkCylinder_m.f90:118: real(c_double) :: tmp
src/vtkCylinder_m.f90:120: tmp = 0.0_c_double
src/vtkDataArray_m.f90:2: use iso_c_binding, only:c_ptr,c_associated,c_long_long,c_double,c_int
src/vtkDataArray_m.f90:21: integer(c_int) function c_range(p, component, bounds) bind(C, name="fv_dataarray_get_range")
src/vtkDataArray_m.f90:22: import c_ptr, c_int, c_double
src/vtkDataArray_m.f90:24: integer(c_int), value :: component
src/vtkDataArray_m.f90:25: real(c_double), intent(out) :: bounds(2)
src/vtkDataArray_m.f90:31: real(c_double), intent(out) :: bounds(2)
src/vtkDataArray_m.f90:34: integer(c_int) :: c, status
src/vtkDataArray_m.f90:37: if (present(component)) c = int(component, c_int)
src/vtkDataArray_m.f90:38: bounds = 0.0_c_double
src/vtkDataArray_m.f90:63: real(c_double)::v
src/vtkDataArray_m.f90:64: integer(c_int)::ok
src/vtkDataArray_m.f90:65: v=0._c_double
src/vtkDataArray_m.f90:67: ok=c_generic_component(this%GetInternalHandle(),i,int(j,c_int),v)
src/vtkDataArray_m.f90:73: real(c_double)::v
src/vtkDataArray_m.f90:79: real(c_double),intent(out)::xyz(3)
src/vtkDataArray_m.f90:89: real(c_double),intent(out)::xyz(3)
src/vtkDataExtraction_m.f90:7: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_long_long
src/vtkDataExtraction_m.f90:31: import :: c_ptr, c_long_long, c_int
src/vtkDataExtraction_m.f90:34: integer(c_int) :: kind
src/vtkDataExtraction_m.f90:52: import :: c_ptr, c_long_long, c_int
src/vtkDataExtraction_m.f90:55: integer(c_int) :: kind
src/vtkDataSetMapper_m.f90:2: use iso_c_binding, only: c_ptr, c_int64_t, c_associated, c_double, c_null_char, c_char, c_int
src/vtkDataSetMapper_m.f90:38: import c_ptr,c_char,c_int
src/vtkDataSetMapper_m.f90:41: integer(c_int) :: ok
src/vtkDataSetMapper_m.f90:52: import c_ptr, c_int64_t
src/vtkDataSetMapper_m.f90:54: integer(c_int64_t) :: n
src/vtkDataSetMapper_m.f90:79: import c_ptr,c_double
src/vtkDataSetMapper_m.f90:81: real(c_double), value :: lo,hi
src/vtkDataSetMapper_m.f90:92: import c_ptr,c_int
src/vtkDataSetMapper_m.f90:94: integer(c_int) :: v
src/vtkDataSetMapper_m.f90:97: import c_ptr,c_int
src/vtkDataSetMapper_m.f90:99: integer(c_int) :: v
src/vtkDataSetMapper_m.f90:102: import c_ptr,c_double
src/vtkDataSetMapper_m.f90:104: real(c_double),intent(out) :: rng(2)
src/vtkDataSetMapper_m.f90:150: integer(c_int64_t) :: n
src/vtkDataSetMapper_m.f90:181: real(c_double), intent(in) :: lo,hi
src/vtkDataSetMapper_m.f90:205: real(c_double),intent(out) :: rng(2)
src/vtkDataSetMapper_m.f90:206: rng=-huge(1.0_c_double)
src/vtkDataSetReader_m.f90:2: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkDataSetReader_m.f90:46: if(c_associated(this%GetInternalHandle()))call g%AdoptInternalHandle(hb_reader_output(this%GetInternalHandle(),1_c_int))
src/vtkDataSetReader_m.f90:52: if(c_associated(this%GetInternalHandle()))call g%AdoptInternalHandle(hb_reader_output(this%GetInternalHandle(),2_c_int))
src/vtkDataSetReader_m.f90:58: g%kind=3_c_int
src/vtkDataSetReader_m.f90:59: if(c_associated(this%GetInternalHandle()))call g%AdoptInternalHandle(hb_reader_output(this%GetInternalHandle(),3_c_int))
src/vtkDataSetWriter_m.f90:2: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkDataSetWriter_m.f90:35: call hb_writer_input(this%GetInternalHandle(),g%GetInternalHandle(),1_c_int)
src/vtkDataSetWriter_m.f90:41: call hb_writer_input(this%GetInternalHandle(),g%GetInternalHandle(),2_c_int)
src/vtkDataSetWriter_m.f90:47: call hb_writer_input(this%GetInternalHandle(),g%GetInternalHandle(),3_c_int)
src/vtkDataSetWriter_m.f90:51: if(c_associated(this%GetInternalHandle()))call hb_writer_type(this%GetInternalHandle(),0_c_int)
src/vtkDataSetWriter_m.f90:55: if(c_associated(this%GetInternalHandle()))call hb_writer_type(this%GetInternalHandle(),1_c_int)
src/vtkDataSet_m.f90:2: use iso_c_binding, only: c_associated,c_long_long,c_double,c_null_char,c_int
src/vtkDataSet_m.f90:52: real(c_double),intent(out)::xyz(3)
src/vtkDataSet_m.f90:62: real(c_double),intent(out)::value
src/vtkDataSet_m.f90:66: ok=c_ds_scalar(this%GetInternalHandle(),int(association,c_int),trim(name)//c_null_char,i,value)==1
src/vtkDataSet_m.f90:71: real(c_double),intent(out)::xyz(3)
src/vtkDataSet_m.f90:79: real(c_double),intent(out)::value
src/vtkDoubleArray_m.f90:11: use iso_c_binding, only:c_ptr,c_associated,c_null_char,c_int,c_long_long,c_double
src/vtkDoubleArray_m.f90:31: import c_ptr,c_int,c_long_long
src/vtkDoubleArray_m.f90:34: integer(c_int) :: ok
src/vtkDoubleArray_m.f90:37: import c_ptr,c_int,c_long_long,c_double
src/vtkDoubleArray_m.f90:40: real(c_double),value :: value
src/vtkDoubleArray_m.f90:41: integer(c_int) :: ok
src/vtkDoubleArray_m.f90:44: import c_ptr,c_int,c_long_long,c_double
src/vtkDoubleArray_m.f90:47: real(c_double) :: value
src/vtkDoubleArray_m.f90:48: integer(c_int) :: ok
src/vtkDoubleArray_m.f90:64: if(c_associated(this%GetInternalHandle()).and.n>0)call c_double_components(this%GetInternalHandle(),int(n,c_int))
src/vtkDoubleArray_m.f90:80: real(c_double),intent(in)::x(:)
src/vtkDoubleArray_m.f90:85: i=c_double_insert(this%GetInternalHandle(),x,int(size(x),c_int))
src/vtkDoubleArray_m.f90:90: real(c_double),intent(out)::x(:)
src/vtkDoubleArray_m.f90:95: ok=c_double_get(this%GetInternalHandle(),i,x,int(size(x),c_int))==1
src/vtkDoubleArray_m.f90:100: real(c_double),intent(in)::x(:)
src/vtkDoubleArray_m.f90:105: ok=c_double_set(this%GetInternalHandle(),i,x,int(size(x),c_int))==1
src/vtkDoubleArray_m.f90:119: real(c_double),intent(in)::value
src/vtkDoubleArray_m.f90:128: real(c_double),intent(out)::value
src/vtkDoubleArray_m.f90:130: value=0.0_c_double
src/vtkEnSightGoldReader_m.f90:2: use iso_c_binding, only: c_associated,c_null_char,c_int
src/vtkEnSightGoldReader_m.f90:43: integer(c_int)::a,b
src/vtkImageData_m.f90:4: use iso_c_binding,only:c_int,c_ptr,c_double,c_associated
src/vtkImageData_m.f90:18: import :: c_ptr, c_int, c_double
src/vtkImageData_m.f90:20: real(c_double), intent(out) :: x(3)
src/vtkImageData_m.f90:23: import :: c_ptr, c_int, c_double
src/vtkImageData_m.f90:25: real(c_double), intent(out) :: x(3)
src/vtkImageData_m.f90:28: import :: c_ptr, c_int, c_double
src/vtkImageData_m.f90:30: integer(c_int), intent(out) :: x(6)
src/vtkImageData_m.f90:33: import :: c_ptr, c_int, c_double
src/vtkImageData_m.f90:35: integer(c_int), intent(in) :: x(6)
src/vtkImageData_m.f90:41: real(c_double), intent(out) :: x(3)
src/vtkImageData_m.f90:48: real(c_double), intent(out) :: x(3)
src/vtkImageData_m.f90:55: integer(c_int), intent(out) :: x(6)
src/vtkImageData_m.f90:62: integer(c_int), intent(in) :: x(6)
src/vtkImageData_m.f90:70: this%kind=1_c_int
src/vtkImplicitBoolean_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_int
src/vtkImplicitBoolean_m.f90:33: import c_ptr, c_int
src/vtkImplicitBoolean_m.f90:39: import c_ptr, c_int
src/vtkImplicitBoolean_m.f90:45: import c_ptr, c_int
src/vtkImplicitBoolean_m.f90:47: integer(c_int), value :: v
src/vtkImplicitBoolean_m.f90:51: import c_ptr, c_int
src/vtkImplicitBoolean_m.f90:53: integer(c_int), intent(out) :: v
src/vtkImplicitBoolean_m.f90:88: call setoperationtype_c(this%GetInternalHandle(), int(v,c_int))
src/vtkImplicitBoolean_m.f90:94: integer(c_int) :: tmp
src/vtkImplicitBoolean_m.f90:96: tmp = 0_c_int
src/vtkImplicitFunction_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double
src/vtkImplicitFunction_m.f90:17: import c_ptr, c_double
src/vtkImplicitFunction_m.f90:19: real(c_double), intent(in) :: x(3)
src/vtkImplicitFunction_m.f90:20: real(c_double) :: v
src/vtkImplicitFunction_m.f90:24: import c_ptr, c_double
src/vtkImplicitFunction_m.f90:26: real(c_double), intent(in) :: x(3)
src/vtkImplicitFunction_m.f90:27: real(c_double), intent(out) :: g(3)
src/vtkImplicitFunction_m.f90:38: v = real(functionvalue_c(this%GetInternalHandle(), real(x,c_double)),rp)
src/vtkImplicitFunction_m.f90:45: real(c_double) :: tmp(3)
src/vtkImplicitFunction_m.f90:47: tmp = 0.0_c_double
src/vtkImplicitFunction_m.f90:49: call functiongradient_c(this%GetInternalHandle(), real(x,c_double), tmp)
src/vtkLookupTable_m.f90:2: use iso_c_binding, only: c_ptr, c_double, c_int, c_associated
src/vtkLookupTable_m.f90:26: import c_ptr,c_double
src/vtkLookupTable_m.f90:28: real(c_double),value :: lo,hi
src/vtkLookupTable_m.f90:31: import c_ptr,c_double
src/vtkLookupTable_m.f90:33: real(c_double),value :: lo,hi
src/vtkLookupTable_m.f90:36: import c_ptr, c_int
src/vtkLookupTable_m.f90:38: integer(c_int), value :: n
src/vtkLookupTable_m.f90:41: import c_ptr, c_int, c_double
src/vtkLookupTable_m.f90:43: integer(c_int), value :: i
src/vtkLookupTable_m.f90:44: real(c_double), value :: r, g, b, a
src/vtkLookupTable_m.f90:47: import c_ptr, c_int, c_double
src/vtkLookupTable_m.f90:49: integer(c_int), value :: i
src/vtkLookupTable_m.f90:50: real(c_double), intent(out) :: rgba(4)
src/vtkLookupTable_m.f90:53: import c_ptr, c_double
src/vtkLookupTable_m.f90:55: real(c_double), intent(out) :: range(2)
src/vtkLookupTable_m.f90:58: import c_ptr, c_double
src/vtkLookupTable_m.f90:60: real(c_double), value :: value
src/vtkLookupTable_m.f90:61: real(c_double), intent(out) :: rgb(3)
src/vtkLookupTable_m.f90:64: import c_ptr, c_double
src/vtkLookupTable_m.f90:66: real(c_double), value :: value
src/vtkLookupTable_m.f90:67: real(c_double) :: opacity
src/vtkLookupTable_m.f90:81: real(c_double),intent(in) :: lo,hi
src/vtkLookupTable_m.f90:86: real(c_double),intent(in) :: lo,hi
src/vtkLookupTable_m.f90:93: call table_count_c(this%GetInternalHandle(), int(n, c_int))
src/vtkLookupTable_m.f90:99: real(c_double), intent(in) :: r, g, b, a
src/vtkLookupTable_m.f90:101: call table_value_c(this%GetInternalHandle(), int(i, c_int), r, g, b, a)
src/vtkLookupTable_m.f90:107: real(c_double), intent(out) :: rgba(4)
src/vtkLookupTable_m.f90:108: rgba = 0.0_c_double
src/vtkLookupTable_m.f90:110: call get_table_value_c(this%GetInternalHandle(), int(i, c_int), rgba)
src/vtkLookupTable_m.f90:115: real(c_double), intent(out) :: range(2)
src/vtkLookupTable_m.f90:116: range = 0.0_c_double
src/vtkLookupTable_m.f90:122: real(c_double), intent(in) :: value
src/vtkLookupTable_m.f90:123: real(c_double), intent(out) :: rgb(3)
src/vtkLookupTable_m.f90:125: rgb = 0.0_c_double
src/vtkLookupTable_m.f90:133: real(c_double), intent(in) :: value
src/vtkLookupTable_m.f90:134: real(c_double) :: opacity
src/vtkLookupTable_m.f90:136: opacity = 0.0_c_double
src/vtkMultiBlockDataSet_m.f90:4: use iso_c_binding, only: c_ptr,c_int,c_long_long,c_char,c_null_char,c_associated,c_null_ptr
src/vtkMultiBlockDataSet_m.f90:78: block%kind = 1_c_int
src/vtkMultiBlockDataSet_m.f90:81: block%kind = 2_c_int
src/vtkMultiBlockDataSet_m.f90:84: block%kind = 3_c_int
src/vtkMultiBlockDataSet_m.f90:105: integer(c_int)::k
src/vtkMultiBlockDataSet_m.f90:126: ok=c_mb_get_name(this%GetInternalHandle(),i,buf,256_c_int)==1
src/vtkMultiBlockDataSet_m.f90:154: integer(c_int)::k
src/vtkObjectHandle_m.f90:42: import c_ptr,c_double,c_long_long
src/vtkObjectHandle_m.f90:44: real(c_double),intent(in)::x(3)
src/vtkObjectHandle_m.f90:48: import c_ptr,c_double,c_long_long,c_int
src/vtkObjectHandle_m.f90:51: real(c_double),intent(out)::x(3)
src/vtkObjectHandle_m.f90:52: integer(c_int)::ok
src/vtkObjectHandle_m.f90:55: import c_ptr,c_double,c_long_long,c_int
src/vtkObjectHandle_m.f90:58: real(c_double),intent(in)::x(3)
src/vtkObjectHandle_m.f90:59: integer(c_int)::ok
src/vtkObjectHandle_m.f90:96: import c_ptr,c_int,c_long_long
src/vtkObjectHandle_m.f90:98: integer(c_int), value :: cellType
src/vtkObjectHandle_m.f90:104: import c_ptr,c_int,c_long_long
src/vtkObjectHandle_m.f90:106: integer(c_int),value::cellType
src/vtkObjectHandle_m.f90:121: import c_ptr,c_int
src/vtkObjectHandle_m.f90:123: integer(c_int)::ok
src/vtkObjectHandle_m.f90:144: import c_ptr,c_int
src/vtkObjectHandle_m.f90:146: integer(c_int)::ok
src/vtkObjectHandle_m.f90:159: import c_ptr,c_int
src/vtkObjectHandle_m.f90:161: integer(c_int),value::n
src/vtkObjectHandle_m.f90:164: import c_ptr,c_int
src/vtkObjectHandle_m.f90:166: integer(c_int)::n
src/vtkObjectHandle_m.f90:174: import c_ptr,c_double,c_int,c_long_long
src/vtkObjectHandle_m.f90:176: real(c_double),intent(in)::x(*)
src/vtkObjectHandle_m.f90:177: integer(c_int),value::n
src/vtkObjectHandle_m.f90:181: import c_ptr,c_double,c_int,c_long_long
src/vtkObjectHandle_m.f90:184: real(c_double),intent(out)::x(*)
src/vtkObjectHandle_m.f90:185: integer(c_int),value::n
src/vtkObjectHandle_m.f90:186: integer(c_int)::ok
src/vtkObjectHandle_m.f90:189: import c_ptr,c_double,c_int,c_long_long
src/vtkObjectHandle_m.f90:192: real(c_double),intent(in)::x(*)
src/vtkObjectHandle_m.f90:193: integer(c_int),value::n
src/vtkObjectHandle_m.f90:194: integer(c_int)::ok
src/vtkObjectHandle_m.f90:215: import c_ptr,c_int
src/vtkObjectHandle_m.f90:216: integer(c_int),value::kind
src/vtkObjectHandle_m.f90:220: import c_ptr,c_int
src/vtkObjectHandle_m.f90:222: integer(c_int)::n
src/vtkObjectHandle_m.f90:231: import c_ptr,c_int
src/vtkObjectHandle_m.f90:233: integer(c_int)::ok
src/vtkObjectHandle_m.f90:260: import c_ptr,c_int,c_long_long
src/vtkObjectHandle_m.f90:262: integer(c_int),value::kind,n
src/vtkObjectHandle_m.f90:294: import c_ptr,c_int
src/vtkObjectHandle_m.f90:296: integer(c_int)::ok
src/vtkObjectHandle_m.f90:317: import c_ptr,c_int
src/vtkObjectHandle_m.f90:319: integer(c_int)::ok
src/vtkObjectHandle_m.f90:323: import c_ptr,c_int
src/vtkObjectHandle_m.f90:324: integer(c_int),value::k
src/vtkObjectHandle_m.f90:328: import c_ptr,c_int
src/vtkObjectHandle_m.f90:330: integer(c_int),value::k
src/vtkObjectHandle_m.f90:331: integer(c_int),intent(in)::d(3)
src/vtkObjectHandle_m.f90:334: import c_ptr,c_int
src/vtkObjectHandle_m.f90:336: integer(c_int),value::k
src/vtkObjectHandle_m.f90:337: integer(c_int),intent(out)::d(3)
src/vtkObjectHandle_m.f90:338: integer(c_int)::ok
src/vtkObjectHandle_m.f90:341: import c_ptr,c_int,c_double
src/vtkObjectHandle_m.f90:343: integer(c_int),value::k
src/vtkObjectHandle_m.f90:344: real(c_double),intent(in)::x(3)
src/vtkObjectHandle_m.f90:347: import c_ptr,c_int,c_double
src/vtkObjectHandle_m.f90:349: integer(c_int),value::k
src/vtkObjectHandle_m.f90:350: real(c_double),intent(in)::x(3)
src/vtkObjectHandle_m.f90:353: import c_ptr,c_int
src/vtkObjectHandle_m.f90:355: integer(c_int),value::k
src/vtkObjectHandle_m.f90:358: import c_ptr,c_int
src/vtkObjectHandle_m.f90:360: integer(c_int),value::k
src/vtkObjectHandle_m.f90:364: import c_ptr,c_int,c_long_long
src/vtkObjectHandle_m.f90:366: integer(c_int),value::k
src/vtkObjectHandle_m.f90:370: import c_ptr,c_int,c_long_long
src/vtkObjectHandle_m.f90:372: integer(c_int),value::k
src/vtkObjectHandle_m.f90:376: import c_ptr,c_int
src/vtkObjectHandle_m.f90:378: integer(c_int),value::k
src/vtkObjectHandle_m.f90:382: import c_ptr,c_int
src/vtkObjectHandle_m.f90:384: integer(c_int),value::k
src/vtkObjectHandle_m.f90:388: import c_ptr,c_int
src/vtkObjectHandle_m.f90:390: integer(c_int),value::k
src/vtkObjectHandle_m.f90:393: import c_ptr,c_int
src/vtkObjectHandle_m.f90:395: integer(c_int),value::k
src/vtkObjectHandle_m.f90:398: import c_ptr,c_int
src/vtkObjectHandle_m.f90:400: integer(c_int),value::axis
src/vtkObjectHandle_m.f90:403: import c_ptr,c_int
src/vtkObjectHandle_m.f90:405: integer(c_int),value::axis
src/vtkObjectHandle_m.f90:409: import c_ptr,c_int
src/vtkObjectHandle_m.f90:410: integer(c_int),value::k
src/vtkObjectHandle_m.f90:414: import c_ptr,c_int,c_char
src/vtkObjectHandle_m.f90:416: integer(c_int),value::k
src/vtkObjectHandle_m.f90:420: import c_ptr,c_int
src/vtkObjectHandle_m.f90:422: integer(c_int),value::k
src/vtkObjectHandle_m.f90:423: integer(c_int)::ok
src/vtkObjectHandle_m.f90:426: import c_ptr,c_int
src/vtkObjectHandle_m.f90:428: integer(c_int),value::k
src/vtkObjectHandle_m.f90:432: import c_ptr,c_int
src/vtkObjectHandle_m.f90:433: integer(c_int),value::k
src/vtkObjectHandle_m.f90:437: import c_ptr,c_int,c_char
src/vtkObjectHandle_m.f90:439: integer(c_int),value::k
src/vtkObjectHandle_m.f90:443: import c_ptr,c_int
src/vtkObjectHandle_m.f90:445: integer(c_int),value::k
src/vtkObjectHandle_m.f90:448: import c_ptr,c_int
src/vtkObjectHandle_m.f90:450: integer(c_int),value::k
src/vtkObjectHandle_m.f90:451: integer(c_int)::ok
src/vtkObjectHandle_m.f90:462: import c_ptr,c_long_long,c_int
src/vtkObjectHandle_m.f90:465: integer(c_int)::n
src/vtkObjectHandle_m.f90:481: import c_ptr,c_long_long,c_int
src/vtkObjectHandle_m.f90:484: integer(c_int)::n
src/vtkPLYWriter_m.f90:2: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkPLYWriter_m.f90:36: if(c_associated(this%GetInternalHandle()))call ply_writer_type(this%GetInternalHandle(),0_c_int)
src/vtkPLYWriter_m.f90:40: if(c_associated(this%GetInternalHandle()))call ply_writer_type(this%GetInternalHandle(),1_c_int)
src/vtkPlane_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double
src/vtkPlane_m.f90:25: import c_ptr, c_double
src/vtkPlane_m.f90:27: real(c_double), intent(in) :: v(3)
src/vtkPlane_m.f90:31: import c_ptr, c_double
src/vtkPlane_m.f90:33: real(c_double), intent(out) :: v(3)
src/vtkPlane_m.f90:37: import c_ptr, c_double
src/vtkPlane_m.f90:39: real(c_double), intent(in) :: v(3)
src/vtkPlane_m.f90:43: import c_ptr, c_double
src/vtkPlane_m.f90:45: real(c_double), intent(out) :: v(3)
src/vtkPlane_m.f90:60: call setorigin_c(this%GetInternalHandle(), real(v,c_double))
src/vtkPlane_m.f90:66: real(c_double) :: tmp(3)
src/vtkPlane_m.f90:68: tmp = 0.0_c_double
src/vtkPlane_m.f90:79: call setnormal_c(this%GetInternalHandle(), real(v,c_double))
src/vtkPlane_m.f90:85: real(c_double) :: tmp(3)
src/vtkPlane_m.f90:87: tmp = 0.0_c_double
src/vtkPointData_m.f90:12: use iso_c_binding,only:c_associated,c_null_char,c_ptr,c_char,c_int
src/vtkPointData_m.f90:35: import c_ptr, c_int
src/vtkPointData_m.f90:37: integer(c_int), value :: index
src/vtkPointData_m.f90:52: integer(c_int) function c_add_string(field, array) bind(C, name="fv_br_add_string")
src/vtkPointData_m.f90:53: import :: c_ptr, c_int
src/vtkPointData_m.f90:59: integer(c_int) function vtkPointData_SetActiveScalars(p,name) bind(C,name="vtkPointData_SetActiveScalars")
src/vtkPointData_m.f90:60: import :: c_ptr,c_char,c_int
src/vtkPointData_m.f90:66: integer(c_int) function vtkDataSetAttributes_GetNumberOfArrays(p) bind(C,name="vtkDataSetAttributes_GetNumberOfArrays")
src/vtkPointData_m.f90:67: import :: c_ptr,c_int
src/vtkPointData_m.f90:70: integer(c_int) function vtkDataSetAttributes_GetArrayName(p,idx,buf,capacity) bind(C,name="vtkDataSetAttributes_GetArrayName")
src/vtkPointData_m.f90:71: import :: c_ptr,c_int,c_signed_char
src/vtkPointData_m.f90:73: integer(c_int),value :: idx,capacity
src/vtkPointData_m.f90:116: call array%AdoptInternalHandle(c_get_indexed(this%GetInternalHandle(), int(index, c_int)))
src/vtkPointData_m.f90:169: n=vtkDataSetAttributes_GetArrayName(this%GetInternalHandle(),int(index,c_int),bytes,1024_c_int)
src/vtkPoints_m.f90:8: use iso_c_binding,only:c_associated,c_double,c_long_long,c_ptr,c_int
src/vtkPoints_m.f90:24: import c_ptr, c_int
src/vtkPoints_m.f90:26: integer(c_int) :: v
src/vtkPoints_m.f90:36: real(c_double),intent(in)::x(3)
src/vtkPoints_m.f90:44: real(c_double),intent(out)::x(3)
src/vtkPoints_m.f90:52: real(c_double),intent(in)::x(3)
src/vtkPolarAxesActor_m.f90:2: use iso_c_binding, only: c_ptr, c_null_ptr, c_associated, c_double, c_int, c_int64_t, c_char, c_null_char
src/vtkPolarAxesActor_m.f90:208: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:210: real(c_double), intent(in) :: v(3)
src/vtkPolarAxesActor_m.f90:213: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:215: real(c_double), intent(out) :: v(3)
src/vtkPolarAxesActor_m.f90:218: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:220: real(c_double), intent(in) :: v(2)
src/vtkPolarAxesActor_m.f90:223: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:225: real(c_double), intent(out) :: v(2)
src/vtkPolarAxesActor_m.f90:228: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:230: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:233: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:235: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:238: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:240: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:243: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:245: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:248: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:250: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:253: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:255: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:258: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:260: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:263: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:265: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:268: import c_ptr, c_int64_t
src/vtkPolarAxesActor_m.f90:270: integer(c_int64_t), value :: v
src/vtkPolarAxesActor_m.f90:273: import c_ptr, c_int64_t
src/vtkPolarAxesActor_m.f90:275: integer(c_int64_t), intent(out) :: v
src/vtkPolarAxesActor_m.f90:278: import c_ptr, c_int64_t
src/vtkPolarAxesActor_m.f90:280: integer(c_int64_t), value :: v
src/vtkPolarAxesActor_m.f90:283: import c_ptr, c_int64_t
src/vtkPolarAxesActor_m.f90:285: integer(c_int64_t), intent(out) :: v
src/vtkPolarAxesActor_m.f90:288: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:290: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:293: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:295: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:298: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:300: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:303: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:305: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:308: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:310: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:313: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:315: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:318: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:320: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:323: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:325: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:328: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:330: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:333: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:335: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:338: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:340: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:343: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:345: real(c_double), intent(out) :: v
src/vtkPolarAxesActor_m.f90:348: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:350: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:353: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:355: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:358: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:360: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:363: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:365: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:368: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:370: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:373: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:375: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:378: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:380: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:383: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:385: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:388: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:390: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:393: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:395: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:398: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:400: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:403: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:405: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:408: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:410: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:413: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:415: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:418: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:420: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:423: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:425: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:428: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:430: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:433: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:435: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:438: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:440: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:443: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:445: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:448: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:450: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:453: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:455: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:458: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:460: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:463: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:465: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:468: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:470: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:473: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:475: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:478: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:480: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:483: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:485: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:488: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:490: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:493: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:495: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:498: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:500: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:503: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:505: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:508: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:510: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:513: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:515: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:518: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:520: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:523: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:525: integer(c_int), intent(out) :: v
src/vtkPolarAxesActor_m.f90:528: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:530: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:533: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:535: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:538: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:540: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:543: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:545: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:548: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:550: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:553: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:555: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:558: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:560: real(c_double) :: v(2)
src/vtkPolarAxesActor_m.f90:563: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:565: real(c_double) :: v(2)
src/vtkPolarAxesActor_m.f90:568: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:570: real(c_double) :: v(2)
src/vtkPolarAxesActor_m.f90:573: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:575: real(c_double) :: v(2)
src/vtkPolarAxesActor_m.f90:578: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:580: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:583: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:585: integer(c_int) :: v
src/vtkPolarAxesActor_m.f90:588: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:590: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:593: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:595: integer(c_int) :: v
src/vtkPolarAxesActor_m.f90:598: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:600: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:603: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:605: integer(c_int) :: v
src/vtkPolarAxesActor_m.f90:608: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:610: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:613: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:615: integer(c_int) :: v
src/vtkPolarAxesActor_m.f90:618: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:620: integer(c_int), value :: v
src/vtkPolarAxesActor_m.f90:623: import c_ptr, c_int
src/vtkPolarAxesActor_m.f90:625: integer(c_int) :: v
src/vtkPolarAxesActor_m.f90:628: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:630: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:633: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:635: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:643: import c_ptr, c_char, c_int
src/vtkPolarAxesActor_m.f90:646: integer(c_int), value :: n
src/vtkPolarAxesActor_m.f90:647: integer(c_int) :: length
src/vtkPolarAxesActor_m.f90:655: import c_ptr, c_char, c_int
src/vtkPolarAxesActor_m.f90:658: integer(c_int), value :: n
src/vtkPolarAxesActor_m.f90:659: integer(c_int) :: length
src/vtkPolarAxesActor_m.f90:667: import c_ptr, c_char, c_int
src/vtkPolarAxesActor_m.f90:670: integer(c_int), value :: n
src/vtkPolarAxesActor_m.f90:671: integer(c_int) :: length
src/vtkPolarAxesActor_m.f90:756: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:758: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:762: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:764: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:768: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:770: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:774: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:776: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:780: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:782: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:786: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:788: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:792: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:794: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:798: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:800: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:804: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:806: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:810: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:812: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:816: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:818: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:822: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:824: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:828: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:830: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:834: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:836: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:840: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:842: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:846: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:848: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:852: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:854: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:858: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:860: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:864: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:866: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:870: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:872: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:876: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:878: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:882: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:884: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:888: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:890: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:894: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:896: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:900: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:902: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:906: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:908: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:912: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:914: real(c_double), value :: v
src/vtkPolarAxesActor_m.f90:918: import c_ptr, c_double
src/vtkPolarAxesActor_m.f90:920: real(c_double) :: v
src/vtkPolarAxesActor_m.f90:950: call set_pole_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:956: real(c_double) :: tmp(3)
src/vtkPolarAxesActor_m.f90:957: tmp = 0.0_c_double
src/vtkPolarAxesActor_m.f90:967: call set_range_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:973: real(c_double) :: tmp(2)
src/vtkPolarAxesActor_m.f90:974: tmp = 0.0_c_double
src/vtkPolarAxesActor_m.f90:984: call set_minimumradius_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:990: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:991: tmp = 0.0_c_double
src/vtkPolarAxesActor_m.f90:1001: call set_maximumradius_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1007: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1008: tmp = 0.0_c_double
src/vtkPolarAxesActor_m.f90:1018: call set_minimumangle_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1024: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1025: tmp = 0.0_c_double
src/vtkPolarAxesActor_m.f90:1035: call set_maximumangle_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1041: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1042: tmp = 0.0_c_double
src/vtkPolarAxesActor_m.f90:1053: call set_requestednumberofradialaxes_c(this%GetInternalHandle(),int(v,c_int64_t))
src/vtkPolarAxesActor_m.f90:1059: integer(c_int64_t) :: tmp
src/vtkPolarAxesActor_m.f90:1072: call set_requestednumberofpolaraxes_c(this%GetInternalHandle(),int(v,c_int64_t))
src/vtkPolarAxesActor_m.f90:1078: integer(c_int64_t) :: tmp
src/vtkPolarAxesActor_m.f90:1091: call set_deltarangemajor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1097: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1110: call set_deltarangeminor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1116: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1129: call set_requesteddeltarangepolaraxes_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1135: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1148: call set_deltaanglemajor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1154: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1167: call set_deltaangleminor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1173: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1186: call set_requesteddeltaangleradialaxes_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1192: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1205: call set_drawradialgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1211: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1216: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1236: call set_drawpolararcsgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1242: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1247: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1267: call set_axistickmatchespolaraxes_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1273: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1278: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1298: call set_arctickmatchesradialaxes_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1304: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1309: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1329: call set_log_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1335: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1340: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1360: call set_polaraxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1366: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1371: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1391: call set_polartitlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1397: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1402: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1422: call set_polarlabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1428: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1433: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1453: call set_polartickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1459: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1464: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1484: call set_axistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1490: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1495: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1515: call set_axisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1521: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1526: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1546: call set_arctickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1552: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1557: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1577: call set_arcminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1583: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1588: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1608: call set_radialaxesvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1614: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1619: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1639: call set_radialtitlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1645: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1650: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1670: call set_polararcsvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1676: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1681: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1701: call set_arcticksorigintopolaraxis_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1707: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1712: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1732: call set_radialaxesorigintopolaraxis_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1738: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1743: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1763: call set_screensize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1769: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1782: call set_polarlabeloffset_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1788: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1801: call set_polarexponentoffset_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1807: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1820: call set_polartitleoffset_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1826: real(c_double) :: tmp(2)
src/vtkPolarAxesActor_m.f90:1839: call set_radialtitleoffset_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1845: real(c_double) :: tmp(2)
src/vtkPolarAxesActor_m.f90:1858: call set_radialunits_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkPolarAxesActor_m.f90:1864: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1869: v = tmp /= 0_c_int
src/vtkPolarAxesActor_m.f90:1877: call set_polaraxistitlelocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkPolarAxesActor_m.f90:1883: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1896: call set_radialaxistitlelocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkPolarAxesActor_m.f90:1902: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1915: call set_exponentlocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkPolarAxesActor_m.f90:1921: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1934: call set_ticklocation_c(this%GetInternalHandle(),int(v,c_int))
src/vtkPolarAxesActor_m.f90:1940: integer(c_int) :: tmp
src/vtkPolarAxesActor_m.f90:1953: call set_smallestvisiblepolarangle_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:1959: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:1980: integer(c_int) :: n, copied
src/vtkPolarAxesActor_m.f90:1985: n = get_polaraxistitle_c(this%GetInternalHandle(),dummy,0_c_int)
src/vtkPolarAxesActor_m.f90:1988: copied = get_polaraxistitle_c(this%GetInternalHandle(),buf,n+1_c_int)
src/vtkPolarAxesActor_m.f90:1990: allocate(character(len=min(n,max(0_c_int,copied))) :: v)
src/vtkPolarAxesActor_m.f90:2009: integer(c_int) :: n, copied
src/vtkPolarAxesActor_m.f90:2014: n = get_polarlabelformat_c(this%GetInternalHandle(),dummy,0_c_int)
src/vtkPolarAxesActor_m.f90:2017: copied = get_polarlabelformat_c(this%GetInternalHandle(),buf,n+1_c_int)
src/vtkPolarAxesActor_m.f90:2019: allocate(character(len=min(n,max(0_c_int,copied))) :: v)
src/vtkPolarAxesActor_m.f90:2038: integer(c_int) :: n, copied
src/vtkPolarAxesActor_m.f90:2043: n = get_radialangleformat_c(this%GetInternalHandle(),dummy,0_c_int)
src/vtkPolarAxesActor_m.f90:2046: copied = get_radialangleformat_c(this%GetInternalHandle(),buf,n+1_c_int)
src/vtkPolarAxesActor_m.f90:2048: allocate(character(len=min(n,max(0_c_int,copied))) :: v)
src/vtkPolarAxesActor_m.f90:2230: call set_arcmajorticksize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2236: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2249: call set_polaraxismajorticksize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2255: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2268: call set_lastradialaxismajorticksize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2274: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2287: call set_polaraxistickratiosize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2293: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2306: call set_lastaxistickratiosize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2312: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2325: call set_arctickratiosize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2331: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2344: call set_tickratioradiussize_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2350: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2363: call set_polaraxismajortickthickness_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2369: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2382: call set_lastradialaxismajortickthickness_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2388: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2401: call set_arcmajortickthickness_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2407: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2420: call set_polaraxistickratiothickness_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2426: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2439: call set_lastaxistickratiothickness_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2445: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2458: call set_arctickratiothickness_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2464: real(c_double) :: tmp
src/vtkPolarAxesActor_m.f90:2477: call set_ratio_c(this%GetInternalHandle(),real(v,c_double))
src/vtkPolarAxesActor_m.f90:2483: real(c_double) :: tmp
src/vtkPolyDataMapper_m.f90:4: use iso_c_binding, only: c_ptr, c_char, c_double, c_null_char, c_associated
src/vtkPolyDataMapper_m.f90:53: import :: c_ptr, c_double
src/vtkPolyDataMapper_m.f90:55: real(c_double), value :: lo, hi
src/vtkPolyDataMapper_m.f90:108: real(c_double), intent(in) :: lo, hi
src/vtkPolyData_m.f90:20: use iso_c_binding, only: c_associated,c_int,c_long_long
src/vtkPolyData_m.f90:90: n = c_poly_insert_cell(this%GetInternalHandle(), int(cellType, c_int), &
src/vtkPolyData_m.f90:99: if(c_associated(this%GetInternalHandle()))i=c_poly_addcell(this%GetInternalHandle(),1_c_int,[a],1_c_int)
src/vtkPolyData_m.f90:106: if(c_associated(this%GetInternalHandle()))i=c_poly_addcell(this%GetInternalHandle(),2_c_int,[a,b],2_c_int)
src/vtkPolyData_m.f90:113: if(c_associated(this%GetInternalHandle()))i=c_poly_addcell(this%GetInternalHandle(),3_c_int,[a,b,c],3_c_int)
src/vtkPolyData_m.f90:144: integer(c_int)::cellType
src/vtkPolyData_m.f90:145: cellType=-1_c_int
src/vtkPolyData_m.f90:153: integer(c_int),intent(out),optional::status
src/vtkPolyData_m.f90:156: if(present(status))status=-1_c_int
src/vtkPolyData_m.f90:161: if(present(status))status=0_c_int
src/vtkPolyData_m.f90:172: if(present(status))status=0_c_int
src/vtkProperty_m.f90:2: use iso_c_binding, only: c_ptr, c_double, c_int, c_associated
src/vtkProperty_m.f90:10: integer(c_int), parameter, public :: VTK_FLAT = 0_c_int
src/vtkProperty_m.f90:11: integer(c_int), parameter, public :: VTK_GOURAUD = 1_c_int
src/vtkProperty_m.f90:12: integer(c_int), parameter, public :: VTK_PHONG = 2_c_int
src/vtkProperty_m.f90:13: integer(c_int), parameter, public :: VTK_PBR = 3_c_int
src/vtkProperty_m.f90:14: integer(c_int), parameter, public :: VTK_POINTS = 0_c_int
src/vtkProperty_m.f90:15: integer(c_int), parameter, public :: VTK_WIREFRAME = 1_c_int
src/vtkProperty_m.f90:16: integer(c_int), parameter, public :: VTK_SURFACE = 2_c_int
src/vtkProperty_m.f90:17: integer(c_int), parameter, public :: Point2DShapeType_Round = 0_c_int
src/vtkProperty_m.f90:18: integer(c_int), parameter, public :: Point2DShapeType_Square = 1_c_int
src/vtkProperty_m.f90:19: integer(c_int), parameter, public :: LineJoinType_RoundCapRoundJoin = 0_c_int
src/vtkProperty_m.f90:20: integer(c_int), parameter, public :: LineJoinType_MiterJoin = 1_c_int
src/vtkProperty_m.f90:21: integer(c_int), parameter, public :: LineJoinType_NoJoin = 2_c_int
src/vtkProperty_m.f90:53: import c_ptr, c_int
src/vtkProperty_m.f90:55: integer(c_int), value :: mode
src/vtkProperty_m.f90:58: import c_ptr, c_int
src/vtkProperty_m.f90:60: integer(c_int) :: mode
src/vtkProperty_m.f90:63: import c_ptr, c_int
src/vtkProperty_m.f90:65: integer(c_int), value :: enabled
src/vtkProperty_m.f90:68: import c_ptr, c_int
src/vtkProperty_m.f90:70: integer(c_int) :: enabled
src/vtkProperty_m.f90:73: import c_ptr, c_double
src/vtkProperty_m.f90:75: real(c_double), intent(in) :: rgb(3)
src/vtkProperty_m.f90:78: import c_ptr, c_double
src/vtkProperty_m.f90:80: real(c_double), intent(out) :: rgb(3)
src/vtkProperty_m.f90:83: import :: c_ptr, c_double
src/vtkProperty_m.f90:85: real(c_double), value :: opacity
src/vtkProperty_m.f90:89: import :: c_ptr, c_double
src/vtkProperty_m.f90:91: real(c_double) :: opacity
src/vtkProperty_m.f90:95: import :: c_ptr, c_double
src/vtkProperty_m.f90:97: real(c_double), intent(in) :: rgb(3)
src/vtkProperty_m.f90:101: import :: c_ptr, c_double
src/vtkProperty_m.f90:103: real(c_double), intent(out) :: rgb(3)
src/vtkProperty_m.f90:106: import c_ptr, c_double
src/vtkProperty_m.f90:108: real(c_double), value :: v
src/vtkProperty_m.f90:111: import c_ptr, c_double
src/vtkProperty_m.f90:113: real(c_double) :: v
src/vtkProperty_m.f90:116: import c_ptr, c_double
src/vtkProperty_m.f90:118: real(c_double), value :: v
src/vtkProperty_m.f90:121: import c_ptr, c_double
src/vtkProperty_m.f90:123: real(c_double) :: v
src/vtkProperty_m.f90:126: import c_ptr, c_double
src/vtkProperty_m.f90:128: real(c_double), value :: v
src/vtkProperty_m.f90:131: import c_ptr, c_double
src/vtkProperty_m.f90:133: real(c_double) :: v
src/vtkProperty_m.f90:162: if (c_associated(this%GetInternalHandle())) call property_edges_c(this%GetInternalHandle(), merge(1_c_int, &
src/vtkProperty_m.f90:163: & 0_c_int, enabled))
src/vtkProperty_m.f90:173: real(c_double), intent(in) :: rgb(3)
src/vtkProperty_m.f90:178: real(c_double), intent(out) :: rgb(3)
src/vtkProperty_m.f90:179: rgb = 0.0_c_double
src/vtkProperty_m.f90:186: real(c_double), intent(in) :: opacity
src/vtkProperty_m.f90:195: real(c_double) :: opacity
src/vtkProperty_m.f90:197: opacity = 0.0_c_double
src/vtkProperty_m.f90:205: real(c_double), intent(in) :: rgb(3)
src/vtkProperty_m.f90:214: real(c_double), intent(out) :: rgb(3)
src/vtkProperty_m.f90:216: rgb = 0.0_c_double
src/vtkProperty_m.f90:226: call set_line_width_c(this%GetInternalHandle(), real(v,c_double))
src/vtkProperty_m.f90:238: call visual_setambient_c(this%GetInternalHandle(),real(v,c_double))
src/vtkProperty_m.f90:252: call visual_setdiffuse_c(this%GetInternalHandle(),real(v,c_double))
src/vtkRectilinearGrid_m.f90:4: use iso_c_binding,only:c_int
src/vtkRectilinearGrid_m.f90:15: this%kind=2_c_int
src/vtkReflectionFilter_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_double, c_associated
src/vtkReflectionFilter_m.f90:71: import c_ptr, c_int
src/vtkReflectionFilter_m.f90:73: integer(c_int), value :: v
src/vtkReflectionFilter_m.f90:77: import c_ptr, c_int
src/vtkReflectionFilter_m.f90:79: integer(c_int) :: r
src/vtkReflectionFilter_m.f90:83: import c_ptr, c_double
src/vtkReflectionFilter_m.f90:85: real(c_double), value :: v
src/vtkReflectionFilter_m.f90:89: import c_ptr, c_double
src/vtkReflectionFilter_m.f90:91: real(c_double) :: r
src/vtkReflectionFilter_m.f90:95: import c_ptr, c_int
src/vtkReflectionFilter_m.f90:97: integer(c_int), value :: v
src/vtkReflectionFilter_m.f90:101: import c_ptr, c_int
src/vtkReflectionFilter_m.f90:103: integer(c_int) :: r
src/vtkReflectionFilter_m.f90:107: import c_ptr, c_int
src/vtkReflectionFilter_m.f90:109: integer(c_int), value :: v
src/vtkReflectionFilter_m.f90:113: import c_ptr, c_int
src/vtkReflectionFilter_m.f90:115: integer(c_int) :: r
src/vtkReflectionFilter_m.f90:156: call c_SetPlane(this%GetInternalHandle(), int(v,c_int))
src/vtkReflectionFilter_m.f90:172: call c_SetCenter(this%GetInternalHandle(), real(v,c_double))
src/vtkReflectionFilter_m.f90:188: call c_SetCopyInput(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
src/vtkReflectionFilter_m.f90:196: if (c_associated(this%GetInternalHandle())) v = c_GetCopyInput(this%GetInternalHandle()) /= 0_c_int
src/vtkReflectionFilter_m.f90:204: call c_SetFlipAllInputArrays(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
src/vtkReflectionFilter_m.f90:212: if (c_associated(this%GetInternalHandle())) v = c_GetFlipAllInputArrays(this%GetInternalHandle()) /= 0_c_int
src/vtkRenderWindowInteractor_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_associated, c_char, c_null_char, c_funptr, c_funloc, c_null_ptr, c_int64_t
src/vtkRenderWindowInteractor_m.f90:13: import c_int, c_ptr
src/vtkRenderWindowInteractor_m.f90:14: integer(c_int), value :: key
src/vtkRenderWindowInteractor_m.f90:17: integer(c_int) function char_callback(key, context) bind(C)
src/vtkRenderWindowInteractor_m.f90:18: import c_int, c_ptr
src/vtkRenderWindowInteractor_m.f90:19: integer(c_int), value :: key
src/vtkRenderWindowInteractor_m.f90:43: import c_ptr, c_funptr, c_int64_t
src/vtkRenderWindowInteractor_m.f90:46: integer(c_int64_t) :: tag
src/vtkRenderWindowInteractor_m.f90:48: integer(c_int) function invoke_char_c(i) bind(C, name='fv_interactor_invoke_char_event')
src/vtkRenderWindowInteractor_m.f90:49: import c_ptr, c_int
src/vtkRenderWindowInteractor_m.f90:53: import c_ptr, c_funptr, c_int64_t
src/vtkRenderWindowInteractor_m.f90:56: integer(c_int64_t) :: tag
src/vtkRenderWindowInteractor_m.f90:59: import c_ptr, c_int64_t
src/vtkRenderWindowInteractor_m.f90:61: integer(c_int64_t), value :: tag
src/vtkRenderWindowInteractor_m.f90:72: import c_ptr, c_int
src/vtkRenderWindowInteractor_m.f90:74: integer(c_int), value :: key
src/vtkRenderWindowInteractor_m.f90:76: integer(c_int) function enable_keys(i,m,f0,f1) bind(C,name="ForVtkPVDSeriesViewer_EnablePVDHotkeys")
src/vtkRenderWindowInteractor_m.f90:77: import c_ptr, c_int, c_char
src/vtkRenderWindowInteractor_m.f90:90: import c_ptr,c_int
src/vtkRenderWindowInteractor_m.f90:92: integer(c_int) :: ok
src/vtkRenderWindowInteractor_m.f90:168: call remove_c(this%GetInternalHandle(), int(tag, c_int64_t))
src/vtkRenderWindowInteractor_m.f90:184: call code_c(this%GetInternalHandle(), iachar(key, kind=c_int))
src/vtkRenderWindow_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_char, c_null_char, c_associated
src/vtkRenderWindow_m.f90:28: import c_ptr,c_int
src/vtkRenderWindow_m.f90:30: integer(c_int) :: n
src/vtkRenderWindow_m.f90:33: import c_ptr,c_int
src/vtkRenderWindow_m.f90:35: integer(c_int), value :: on
src/vtkRenderWindow_m.f90:42: import c_ptr,c_int
src/vtkRenderWindow_m.f90:44: integer(c_int), value :: x,y
src/vtkRenderWindow_m.f90:80: if (c_associated(this%GetInternalHandle())) call set_size_c(this%GetInternalHandle(),int(width,c_int),int(height,c_int))
src/vtkRenderer_m.f90:2: use iso_c_binding, only: c_double, c_ptr, c_int, c_bool, c_associated
src/vtkRenderer_m.f90:64: import c_ptr, c_double
src/vtkRenderer_m.f90:66: real(c_double), value :: x0,y0,x1,y1
src/vtkRenderer_m.f90:81: import c_ptr,c_int
src/vtkRenderer_m.f90:83: integer(c_int) :: n
src/vtkRenderer_m.f90:90: import c_ptr,c_double
src/vtkRenderer_m.f90:92: real(c_double), value :: x,y,z
src/vtkRenderer_m.f90:99: import c_ptr, c_double
src/vtkRenderer_m.f90:101: real(c_double), intent(out) :: rgb(3)
src/vtkRenderer_m.f90:104: import c_ptr, c_double
src/vtkRenderer_m.f90:106: real(c_double), value :: r,g,b
src/vtkRenderer_m.f90:109: import c_ptr, c_double
src/vtkRenderer_m.f90:111: real(c_double), intent(out) :: rgb(3)
src/vtkRenderer_m.f90:114: import c_ptr, c_int
src/vtkRenderer_m.f90:116: integer(c_int), value :: value
src/vtkRenderer_m.f90:132: import c_ptr, c_int
src/vtkRenderer_m.f90:134: integer(c_int), value :: value
src/vtkRenderer_m.f90:150: import c_ptr, c_int
src/vtkRenderer_m.f90:152: integer(c_int), value :: value
src/vtkRenderer_m.f90:155: import c_ptr, c_int
src/vtkRenderer_m.f90:157: integer(c_int) :: value
src/vtkRenderer_m.f90:160: import c_ptr, c_double
src/vtkRenderer_m.f90:162: real(c_double), value :: value
src/vtkRenderer_m.f90:166: import c_ptr, c_double
src/vtkRenderer_m.f90:168: real(c_double) :: value
src/vtkRenderer_m.f90:172: import c_ptr, c_double
src/vtkRenderer_m.f90:174: real(c_double) :: value
src/vtkRenderer_m.f90:178: import c_ptr, c_double
src/vtkRenderer_m.f90:180: real(c_double) :: value
src/vtkRenderer_m.f90:193: call viewport_c(this%GetInternalHandle(),real(x0,c_double),real(y0,c_double), &
src/vtkRenderer_m.f90:194: real(x1,c_double),real(y1,c_double))
src/vtkRenderer_m.f90:228: real(r,c_double), real(g,c_double), real(b,c_double))
src/vtkRenderer_m.f90:242: real(c_double) :: native_rgb(3)
src/vtkRenderer_m.f90:244: native_rgb = 0.0_c_double
src/vtkRenderer_m.f90:257: real(r,c_double), real(g,c_double), real(b,c_double))
src/vtkRenderer_m.f90:271: real(c_double) :: native_rgb(3)
src/vtkRenderer_m.f90:273: native_rgb = 0.0_c_double
src/vtkRenderer_m.f90:285: call set_gradient_background_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, value))
src/vtkRenderer_m.f90:320: call set_dither_gradient_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, value))
src/vtkRenderer_m.f90:356: call set_gradient_mode_c(this%GetInternalHandle(), int(value,c_int))
src/vtkRenderer_m.f90:375: call set_background_alpha_c(this%GetInternalHandle(), real(value,c_double))
src/vtkSTLWriter_m.f90:2: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkSTLWriter_m.f90:36: if(c_associated(this%GetInternalHandle()))call stl_writer_type(this%GetInternalHandle(),0_c_int)
src/vtkSTLWriter_m.f90:40: if(c_associated(this%GetInternalHandle()))call stl_writer_type(this%GetInternalHandle(),1_c_int)
src/vtkScalarBarActor_m.f90:2: use iso_c_binding, only: c_ptr,c_int,c_char,c_null_char,c_associated
src/vtkScalarBarActor_m.f90:30: import c_ptr,c_int
src/vtkScalarBarActor_m.f90:32: integer(c_int),value :: n
src/vtkScalarBarActor_m.f90:53: if(c_associated(this%GetInternalHandle())) call labels_c(this%GetInternalHandle(),int(n,c_int))
src/vtkSphere_m.f90:2: use iso_c_binding, only: c_ptr, c_associated, c_double
src/vtkSphere_m.f90:25: import c_ptr, c_double
src/vtkSphere_m.f90:27: real(c_double), intent(in) :: v(3)
src/vtkSphere_m.f90:31: import c_ptr, c_double
src/vtkSphere_m.f90:33: real(c_double), intent(out) :: v(3)
src/vtkSphere_m.f90:37: import c_ptr, c_double
src/vtkSphere_m.f90:39: real(c_double), intent(in), value :: v
src/vtkSphere_m.f90:43: import c_ptr, c_double
src/vtkSphere_m.f90:45: real(c_double), intent(out) :: v
src/vtkSphere_m.f90:60: call setcenter_c(this%GetInternalHandle(), real(v,c_double))
src/vtkSphere_m.f90:66: real(c_double) :: tmp(3)
src/vtkSphere_m.f90:68: tmp = 0.0_c_double
src/vtkSphere_m.f90:79: call setradius_c(this%GetInternalHandle(), real(v,c_double))
src/vtkSphere_m.f90:85: real(c_double) :: tmp
src/vtkSphere_m.f90:87: tmp = 0.0_c_double
src/vtkStringArray_m.f90:2: use iso_c_binding, only: c_ptr, c_char, c_int, c_long_long, c_associated, c_null_char
src/vtkStringArray_m.f90:20: import :: c_ptr, c_int
src/vtkStringArray_m.f90:22: integer(c_int) :: n
src/vtkStringArray_m.f90:30: import :: c_ptr, c_long_long, c_char, c_int
src/vtkStringArray_m.f90:34: integer(c_int), value :: cap
src/vtkStringArray_m.f90:35: integer(c_int) :: n
src/vtkStringArray_m.f90:97: integer(c_int) :: n
src/vtkStructuredExtraction_m.f90:3: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_long_long, c_double
src/vtkStructuredExtraction_m.f90:13: integer(c_int) function c_struct_get_point(handle, kind, index, xyz) &
src/vtkStructuredExtraction_m.f90:15: import :: c_ptr, c_int, c_long_long, c_double
src/vtkStructuredExtraction_m.f90:17: integer(c_int), value :: kind
src/vtkStructuredExtraction_m.f90:19: real(c_double), intent(out) :: xyz(3)
src/vtkStructuredExtraction_m.f90:30: integer(c_int) :: status
src/vtkStructuredExtraction_m.f90:31: real(c_double) :: xyz(3)
src/vtkStructuredExtraction_m.f90:41: if (status /= 1_c_int) error stop 'GetStructuredPointsArray: GetPoint failed'
src/vtkStructuredGrid_m.f90:4: use iso_c_binding,only:c_int
src/vtkStructuredGrid_m.f90:15: this%kind=3_c_int
src/vtkTableBasedClipDataSet_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_double, c_associated, c_char, c_null_char
src/vtkTableBasedClipDataSet_m.f90:61: import c_ptr, c_int, c_char
src/vtkTableBasedClipDataSet_m.f90:63: integer(c_int), value :: array_index, port, connection, association
src/vtkTableBasedClipDataSet_m.f90:76: import c_ptr, c_double
src/vtkTableBasedClipDataSet_m.f90:78: real(c_double), value :: v
src/vtkTableBasedClipDataSet_m.f90:81: import c_ptr, c_double
src/vtkTableBasedClipDataSet_m.f90:83: real(c_double) :: v
src/vtkTableBasedClipDataSet_m.f90:86: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:88: integer(c_int), value :: v
src/vtkTableBasedClipDataSet_m.f90:91: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:93: integer(c_int) :: v
src/vtkTableBasedClipDataSet_m.f90:96: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:98: integer(c_int), value :: v
src/vtkTableBasedClipDataSet_m.f90:101: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:103: integer(c_int) :: v
src/vtkTableBasedClipDataSet_m.f90:106: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:108: integer(c_int), value :: v
src/vtkTableBasedClipDataSet_m.f90:111: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:113: integer(c_int) :: v
src/vtkTableBasedClipDataSet_m.f90:122: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:124: integer(c_int), value :: v
src/vtkTableBasedClipDataSet_m.f90:128: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:130: integer(c_int) :: v
src/vtkTableBasedClipDataSet_m.f90:134: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:136: integer(c_int), value :: v
src/vtkTableBasedClipDataSet_m.f90:140: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:142: integer(c_int) :: v
src/vtkTableBasedClipDataSet_m.f90:146: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:148: integer(c_int), value :: v
src/vtkTableBasedClipDataSet_m.f90:152: import c_ptr, c_int
src/vtkTableBasedClipDataSet_m.f90:154: integer(c_int) :: v
src/vtkTableBasedClipDataSet_m.f90:186: call set_input_array_to_process_c(this%GetInternalHandle(), int(array_index, c_int), &
src/vtkTableBasedClipDataSet_m.f90:187: int(port, c_int), int(connection, c_int), int(association, c_int), &
src/vtkTableBasedClipDataSet_m.f90:204: if (c_associated(this%GetInternalHandle())) call set_Value_c(this%GetInternalHandle(), real(v,c_double))
src/vtkTableBasedClipDataSet_m.f90:218: call set_inside_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkTableBasedClipDataSet_m.f90:227: if (c_associated(this%GetInternalHandle())) v = get_inside_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTableBasedClipDataSet_m.f90:244: call set_scalars_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkTableBasedClipDataSet_m.f90:253: v = get_scalars_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTableBasedClipDataSet_m.f90:271: call set_clipped_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkTableBasedClipDataSet_m.f90:280: v = get_clipped_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTableBasedClipDataSet_m.f90:306: call set_usevalueasoffset_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkTableBasedClipDataSet_m.f90:315: v = get_usevalueasoffset_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTableBasedClipDataSet_m.f90:333: call set_generateclippointtypes_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
src/vtkTableBasedClipDataSet_m.f90:342: v = get_generateclippointtypes_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTableBasedClipDataSet_m.f90:360: call set_outputpointsprecision_c(this%GetInternalHandle(), int(v,c_int))
src/vtkTextProperty_m.f90:2: use iso_c_binding, only: c_ptr, c_double, c_int, c_associated
src/vtkTextProperty_m.f90:61: import c_ptr, c_double
src/vtkTextProperty_m.f90:63: real(c_double), intent(in) :: v(3)
src/vtkTextProperty_m.f90:66: import c_ptr, c_double
src/vtkTextProperty_m.f90:68: real(c_double), intent(out) :: v(3)
src/vtkTextProperty_m.f90:71: import c_ptr, c_double
src/vtkTextProperty_m.f90:73: real(c_double), intent(in) :: v(3)
src/vtkTextProperty_m.f90:76: import c_ptr, c_double
src/vtkTextProperty_m.f90:78: real(c_double), intent(out) :: v(3)
src/vtkTextProperty_m.f90:81: import c_ptr, c_double
src/vtkTextProperty_m.f90:83: real(c_double), value :: v
src/vtkTextProperty_m.f90:86: import c_ptr, c_double
src/vtkTextProperty_m.f90:88: real(c_double) :: v
src/vtkTextProperty_m.f90:91: import c_ptr, c_double
src/vtkTextProperty_m.f90:93: real(c_double), value :: v
src/vtkTextProperty_m.f90:96: import c_ptr, c_double
src/vtkTextProperty_m.f90:98: real(c_double) :: v
src/vtkTextProperty_m.f90:101: import c_ptr, c_int
src/vtkTextProperty_m.f90:103: integer(c_int), value :: v
src/vtkTextProperty_m.f90:106: import c_ptr, c_int
src/vtkTextProperty_m.f90:108: integer(c_int) :: v
src/vtkTextProperty_m.f90:111: import c_ptr, c_int
src/vtkTextProperty_m.f90:113: integer(c_int), value :: v
src/vtkTextProperty_m.f90:116: import c_ptr, c_int
src/vtkTextProperty_m.f90:118: integer(c_int) :: v
src/vtkTextProperty_m.f90:121: import c_ptr, c_int
src/vtkTextProperty_m.f90:123: integer(c_int), value :: v
src/vtkTextProperty_m.f90:126: import c_ptr, c_int
src/vtkTextProperty_m.f90:128: integer(c_int) :: v
src/vtkTextProperty_m.f90:131: import c_ptr, c_int
src/vtkTextProperty_m.f90:133: integer(c_int), value :: v
src/vtkTextProperty_m.f90:136: import c_ptr, c_int
src/vtkTextProperty_m.f90:138: integer(c_int) :: v
src/vtkTextProperty_m.f90:141: import c_ptr, c_double
src/vtkTextProperty_m.f90:143: real(c_double), value :: v
src/vtkTextProperty_m.f90:146: import c_ptr, c_double
src/vtkTextProperty_m.f90:148: real(c_double) :: v
src/vtkTextProperty_m.f90:151: import c_ptr, c_double
src/vtkTextProperty_m.f90:153: real(c_double), value :: v
src/vtkTextProperty_m.f90:156: import c_ptr, c_double
src/vtkTextProperty_m.f90:158: real(c_double) :: v
src/vtkTextProperty_m.f90:161: import c_ptr, c_int
src/vtkTextProperty_m.f90:163: integer(c_int), value :: v
src/vtkTextProperty_m.f90:166: import c_ptr, c_int
src/vtkTextProperty_m.f90:168: integer(c_int) :: v
src/vtkTextProperty_m.f90:183: import c_ptr, c_int
src/vtkTextProperty_m.f90:185: integer(c_int), value :: v
src/vtkTextProperty_m.f90:188: import c_ptr, c_int
src/vtkTextProperty_m.f90:190: integer(c_int) :: v
src/vtkTextProperty_m.f90:205: import c_ptr, c_int
src/vtkTextProperty_m.f90:207: integer(c_int), value :: v
src/vtkTextProperty_m.f90:210: import c_ptr, c_int
src/vtkTextProperty_m.f90:212: integer(c_int) :: v
src/vtkTextProperty_m.f90:236: call set_color_c(this%GetInternalHandle(),real(v,c_double))
src/vtkTextProperty_m.f90:242: real(c_double) :: tmp(3)
src/vtkTextProperty_m.f90:250: call set_backgroundcolor_c(this%GetInternalHandle(),real(v,c_double))
src/vtkTextProperty_m.f90:256: real(c_double) :: tmp(3)
src/vtkTextProperty_m.f90:264: call set_opacity_c(this%GetInternalHandle(),real(v,c_double))
src/vtkTextProperty_m.f90:275: call set_backgroundopacity_c(this%GetInternalHandle(),real(v,c_double))
src/vtkTextProperty_m.f90:286: call set_fontsize_c(this%GetInternalHandle(),int(v,c_int))
src/vtkTextProperty_m.f90:297: call set_bold_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkTextProperty_m.f90:302: v = get_bold_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTextProperty_m.f90:318: call set_italic_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkTextProperty_m.f90:323: v = get_italic_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTextProperty_m.f90:339: call set_shadow_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
src/vtkTextProperty_m.f90:344: v = get_shadow_c(this%GetInternalHandle()) /= 0_c_int
src/vtkTextProperty_m.f90:360: call set_orientation_c(this%GetInternalHandle(),real(v,c_double))
src/vtkTextProperty_m.f90:371: call set_linespacing_c(this%GetInternalHandle(),real(v,c_double))
src/vtkTextProperty_m.f90:382: call setfontfamily_c(this%GetInternalHandle(),int(v,c_int))
src/vtkTextProperty_m.f90:408: call setjustification_c(this%GetInternalHandle(),int(v,c_int))
src/vtkTextProperty_m.f90:434: call setverticaljustification_c(this%GetInternalHandle(),int(v,c_int))
src/vtkThreshold_m.f90:2: use iso_c_binding, only: c_ptr, c_int, c_double, c_associated, c_char, c_null_char
src/vtkThreshold_m.f90:61: import c_ptr, c_int, c_char
src/vtkThreshold_m.f90:63: integer(c_int), value :: array_index, port, connection, association
src/vtkThreshold_m.f90:76: import c_ptr, c_double
src/vtkThreshold_m.f90:78: real(c_double), value :: v
src/vtkThreshold_m.f90:81: import c_ptr, c_double
src/vtkThreshold_m.f90:83: real(c_double) :: v
src/vtkThreshold_m.f90:86: import c_ptr, c_double
src/vtkThreshold_m.f90:88: real(c_double), value :: v
src/vtkThreshold_m.f90:91: import c_ptr, c_double
src/vtkThreshold_m.f90:93: real(c_double) :: v
src/vtkThreshold_m.f90:96: import c_ptr, c_int
src/vtkThreshold_m.f90:98: integer(c_int), value :: v
src/vtkThreshold_m.f90:101: import c_ptr, c_int
src/vtkThreshold_m.f90:103: integer(c_int) :: v
src/vtkThreshold_m.f90:106: import c_ptr, c_int
src/vtkThreshold_m.f90:108: integer(c_int), value :: v
src/vtkThreshold_m.f90:112: import c_ptr, c_int
src/vtkThreshold_m.f90:114: integer(c_int) :: v
src/vtkThreshold_m.f90:118: import c_ptr, c_int
src/vtkThreshold_m.f90:120: integer(c_int), value :: v
src/vtkThreshold_m.f90:124: import c_ptr, c_int
src/vtkThreshold_m.f90:126: integer(c_int) :: v
src/vtkThreshold_m.f90:130: import c_ptr, c_int
src/vtkThreshold_m.f90:132: integer(c_int), value :: v
src/vtkThreshold_m.f90:136: import c_ptr, c_int
src/vtkThreshold_m.f90:138: integer(c_int) :: v
src/vtkThreshold_m.f90:142: import c_ptr, c_int
src/vtkThreshold_m.f90:144: integer(c_int), value :: v
src/vtkThreshold_m.f90:148: import c_ptr, c_int
src/vtkThreshold_m.f90:150: integer(c_int) :: v
src/vtkThreshold_m.f90:164: import c_ptr, c_int
src/vtkThreshold_m.f90:166: integer(c_int), value :: v
src/vtkThreshold_m.f90:170: import c_ptr, c_int
src/vtkThreshold_m.f90:172: integer(c_int) :: v
src/vtkThreshold_m.f90:186: import c_ptr, c_int
src/vtkThreshold_m.f90:188: integer(c_int), value :: v
src/vtkThreshold_m.f90:192: import c_ptr, c_int
src/vtkThreshold_m.f90:194: integer(c_int) :: v
src/vtkThreshold_m.f90:222: import c_ptr, c_char, c_int
src/vtkThreshold_m.f90:225: integer(c_int), value :: n
src/vtkThreshold_m.f90:226: integer(c_int) :: length
src/vtkThreshold_m.f90:250: call set_input_array_to_process_c(this%GetInternalHandle(), int(array_index, c_int), &
src/vtkThreshold_m.f90:251: int(port, c_int), int(connection, c_int), int(association, c_int), &
src/vtkThreshold_m.f90:268: if (c_associated(this%GetInternalHandle())) call set_LowerThreshold_c(this%GetInternalHandle(), real(v,c_double))
src/vtkThreshold_m.f90:280: if (c_associated(this%GetInternalHandle())) call set_UpperThreshold_c(this%GetInternalHandle(), real(v,c_double))
src/vtkThreshold_m.f90:292: if (c_associated(this%GetInternalHandle())) call set_ThresholdFunction_c(this%GetInternalHandle(), int(v,c_int))
src/vtkThreshold_m.f90:306: call th_SetComponentMode_c(this%GetInternalHandle(), int(v,c_int))
src/vtkThreshold_m.f90:323: call th_SetSelectedComponent_c(this%GetInternalHandle(), int(v,c_int))
src/vtkThreshold_m.f90:340: call th_SetOutputPointsPrecision_c(this%GetInternalHandle(), int(v,c_int))
src/vtkThreshold_m.f90:357: call th_SetAllScalars_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
src/vtkThreshold_m.f90:366: v = th_GetAllScalars_c(this%GetInternalHandle()) /= 0_c_int
src/vtkThreshold_m.f90:388: call th_SetInvert_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
src/vtkThreshold_m.f90:397: v = th_GetInvert_c(this%GetInternalHandle()) /= 0_c_int
src/vtkThreshold_m.f90:419: call th_SetUseContinuousCellRange_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
src/vtkThreshold_m.f90:428: v = th_GetUseContinuousCellRange_c(this%GetInternalHandle()) /= 0_c_int
src/vtkThreshold_m.f90:469: integer(c_int) :: n
src/vtkThreshold_m.f90:474: n = th_mode_string_c(this%GetInternalHandle(),buf,128_c_int)
src/vtkUnstructuredGrid_m.f90:20: use, intrinsic :: iso_c_binding, only: c_int
src/vtkUnstructuredGrid_m.f90:91: n = c_grid_insert_cell(this%GetInternalHandle(), int(cellType, c_int), &
src/vtkUnstructuredGrid_m.f90:124: integer(c_int)::cellType
src/vtkUnstructuredGrid_m.f90:125: cellType=-1_c_int
src/vtkUnstructuredGrid_m.f90:133: integer(c_int),intent(out),optional::status
src/vtkUnstructuredGrid_m.f90:136: if(present(status))status=-1_c_int
src/vtkUnstructuredGrid_m.f90:141: if(present(status))status=0_c_int
src/vtkUnstructuredGrid_m.f90:152: if(present(status))status=0_c_int
src/vtkXMLImageDataReader_m.f90:5: use iso_c_binding,only:c_int
src/vtkXMLImageDataReader_m.f90:17: this%kind=1_c_int
src/vtkXMLImageDataReader_m.f90:25: g%kind=1_c_int
src/vtkXMLImageDataWriter_m.f90:5: use iso_c_binding,only:c_int
src/vtkXMLImageDataWriter_m.f90:17: this%kind=1_c_int
src/vtkXMLMultiBlockDataReader_m.f90:4: use iso_c_binding, only: c_ptr,c_int,c_long_long,c_char,c_null_char,c_associated,c_null_ptr
src/vtkXMLMultiBlockDataWriter_m.f90:4: use iso_c_binding, only: c_ptr,c_int,c_long_long,c_char,c_null_char,c_associated,c_null_ptr
src/vtkXMLMultiBlockDataWriter_m.f90:33: integer(c_int)::ok
src/vtkXMLPImageDataReader_m.f90:5: use iso_c_binding, only: c_associated,c_null_char,c_int
src/vtkXMLPImageDataReader_m.f90:20: call this%AdoptInternalHandle(c_ps_new(1_c_int))
src/vtkXMLPImageDataReader_m.f90:26: call c_ps_file(this%GetInternalHandle(),1_c_int,trim(s)//c_null_char)
src/vtkXMLPImageDataReader_m.f90:33: ok=c_ps_update(this%GetInternalHandle(),1_c_int)==1
src/vtkXMLPImageDataReader_m.f90:39: d%kind=1_c_int
src/vtkXMLPImageDataReader_m.f90:41: call d%AdoptInternalHandle(c_ps_output(this%GetInternalHandle(),1_c_int))
src/vtkXMLPImageDataWriter_m.f90:5: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkXMLPImageDataWriter_m.f90:21: call this%AdoptInternalHandle(c_psw_new(1_c_int))
src/vtkXMLPImageDataWriter_m.f90:27: call c_psw_file(this%GetInternalHandle(),1_c_int,trim(s)//c_null_char)
src/vtkXMLPImageDataWriter_m.f90:33: call c_psw_input(this%GetInternalHandle(),1_c_int,d%GetInternalHandle())
src/vtkXMLPImageDataWriter_m.f90:37: integer(c_int),intent(in)::n
src/vtkXMLPImageDataWriter_m.f90:39: call c_psw_pieces(this%GetInternalHandle(),1_c_int,n)
src/vtkXMLPImageDataWriter_m.f90:43: integer(c_int)::ok
src/vtkXMLPImageDataWriter_m.f90:44: ok=0_c_int
src/vtkXMLPImageDataWriter_m.f90:46: ok=c_psw_write(this%GetInternalHandle(),1_c_int)
src/vtkXMLPPolyDataReader_m.f90:5: use iso_c_binding, only: c_associated,c_null_char,c_int
src/vtkXMLPPolyDataReader_m.f90:20: call this%AdoptInternalHandle(c_pg_new(2_c_int))
src/vtkXMLPPolyDataReader_m.f90:26: call c_pg_file(this%GetInternalHandle(),2_c_int,trim(s)//c_null_char)
src/vtkXMLPPolyDataReader_m.f90:33: ok=c_pg_update(this%GetInternalHandle(),2_c_int)==1
src/vtkXMLPPolyDataReader_m.f90:40: call d%AdoptInternalHandle(c_pg_output(this%GetInternalHandle(),2_c_int))
src/vtkXMLPPolyDataWriter_m.f90:5: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkXMLPPolyDataWriter_m.f90:22: call this%AdoptInternalHandle(c_pw_new(2_c_int))
src/vtkXMLPPolyDataWriter_m.f90:28: call c_pw_file(this%GetInternalHandle(),2_c_int,trim(s)//c_null_char)
src/vtkXMLPPolyDataWriter_m.f90:34: call c_pw_input(this%GetInternalHandle(),2_c_int,d%GetInternalHandle())
src/vtkXMLPPolyDataWriter_m.f90:38: integer(c_int),intent(in)::n
src/vtkXMLPPolyDataWriter_m.f90:40: call c_pw_pieces(this%GetInternalHandle(),2_c_int,n)
src/vtkXMLPPolyDataWriter_m.f90:46: call c_pw_piece_files(this%GetInternalHandle(),2_c_int, &
src/vtkXMLPPolyDataWriter_m.f90:51: integer(c_int)::ok
src/vtkXMLPPolyDataWriter_m.f90:52: ok=0_c_int
src/vtkXMLPPolyDataWriter_m.f90:54: ok=c_pw_write(this%GetInternalHandle(),2_c_int)
src/vtkXMLPRectilinearGridReader_m.f90:5: use iso_c_binding, only: c_associated,c_null_char,c_int
src/vtkXMLPRectilinearGridReader_m.f90:20: call this%AdoptInternalHandle(c_ps_new(2_c_int))
src/vtkXMLPRectilinearGridReader_m.f90:26: call c_ps_file(this%GetInternalHandle(),2_c_int,trim(s)//c_null_char)
src/vtkXMLPRectilinearGridReader_m.f90:33: ok=c_ps_update(this%GetInternalHandle(),2_c_int)==1
src/vtkXMLPRectilinearGridReader_m.f90:39: d%kind=2_c_int
src/vtkXMLPRectilinearGridReader_m.f90:41: call d%AdoptInternalHandle(c_ps_output(this%GetInternalHandle(),2_c_int))
src/vtkXMLPRectilinearGridWriter_m.f90:5: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkXMLPRectilinearGridWriter_m.f90:21: call this%AdoptInternalHandle(c_psw_new(2_c_int))
src/vtkXMLPRectilinearGridWriter_m.f90:27: call c_psw_file(this%GetInternalHandle(),2_c_int,trim(s)//c_null_char)
src/vtkXMLPRectilinearGridWriter_m.f90:33: call c_psw_input(this%GetInternalHandle(),2_c_int,d%GetInternalHandle())
src/vtkXMLPRectilinearGridWriter_m.f90:37: integer(c_int),intent(in)::n
src/vtkXMLPRectilinearGridWriter_m.f90:39: call c_psw_pieces(this%GetInternalHandle(),2_c_int,n)
src/vtkXMLPRectilinearGridWriter_m.f90:43: integer(c_int)::ok
src/vtkXMLPRectilinearGridWriter_m.f90:44: ok=0_c_int
src/vtkXMLPRectilinearGridWriter_m.f90:46: ok=c_psw_write(this%GetInternalHandle(),2_c_int)
src/vtkXMLPStructuredGridReader_m.f90:5: use iso_c_binding, only: c_associated,c_null_char,c_int
src/vtkXMLPStructuredGridReader_m.f90:20: call this%AdoptInternalHandle(c_ps_new(3_c_int))
src/vtkXMLPStructuredGridReader_m.f90:26: call c_ps_file(this%GetInternalHandle(),3_c_int,trim(s)//c_null_char)
src/vtkXMLPStructuredGridReader_m.f90:33: ok=c_ps_update(this%GetInternalHandle(),3_c_int)==1
src/vtkXMLPStructuredGridReader_m.f90:39: d%kind=3_c_int
src/vtkXMLPStructuredGridReader_m.f90:41: call d%AdoptInternalHandle(c_ps_output(this%GetInternalHandle(),3_c_int))
src/vtkXMLPStructuredGridWriter_m.f90:5: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkXMLPStructuredGridWriter_m.f90:21: call this%AdoptInternalHandle(c_psw_new(3_c_int))
src/vtkXMLPStructuredGridWriter_m.f90:27: call c_psw_file(this%GetInternalHandle(),3_c_int,trim(s)//c_null_char)
src/vtkXMLPStructuredGridWriter_m.f90:33: call c_psw_input(this%GetInternalHandle(),3_c_int,d%GetInternalHandle())
src/vtkXMLPStructuredGridWriter_m.f90:37: integer(c_int),intent(in)::n
src/vtkXMLPStructuredGridWriter_m.f90:39: call c_psw_pieces(this%GetInternalHandle(),3_c_int,n)
src/vtkXMLPStructuredGridWriter_m.f90:43: integer(c_int)::ok
src/vtkXMLPStructuredGridWriter_m.f90:44: ok=0_c_int
src/vtkXMLPStructuredGridWriter_m.f90:46: ok=c_psw_write(this%GetInternalHandle(),3_c_int)
src/vtkXMLPUnstructuredGridReader_m.f90:5: use iso_c_binding, only: c_associated,c_null_char,c_int
src/vtkXMLPUnstructuredGridReader_m.f90:20: call this%AdoptInternalHandle(c_pg_new(1_c_int))
src/vtkXMLPUnstructuredGridReader_m.f90:26: call c_pg_file(this%GetInternalHandle(),1_c_int,trim(s)//c_null_char)
src/vtkXMLPUnstructuredGridReader_m.f90:33: ok=c_pg_update(this%GetInternalHandle(),1_c_int)==1
src/vtkXMLPUnstructuredGridReader_m.f90:40: call d%AdoptInternalHandle(c_pg_output(this%GetInternalHandle(),1_c_int))
src/vtkXMLPUnstructuredGridWriter_m.f90:5: use iso_c_binding, only:c_associated,c_null_char,c_int
src/vtkXMLPUnstructuredGridWriter_m.f90:22: call this%AdoptInternalHandle(c_pw_new(1_c_int))
src/vtkXMLPUnstructuredGridWriter_m.f90:28: call c_pw_file(this%GetInternalHandle(),1_c_int,trim(s)//c_null_char)
src/vtkXMLPUnstructuredGridWriter_m.f90:34: call c_pw_input(this%GetInternalHandle(),1_c_int,d%GetInternalHandle())
src/vtkXMLPUnstructuredGridWriter_m.f90:38: integer(c_int),intent(in)::n
src/vtkXMLPUnstructuredGridWriter_m.f90:40: call c_pw_pieces(this%GetInternalHandle(),1_c_int,n)
src/vtkXMLPUnstructuredGridWriter_m.f90:46: call c_pw_piece_files(this%GetInternalHandle(),1_c_int, &
src/vtkXMLPUnstructuredGridWriter_m.f90:51: integer(c_int)::ok
src/vtkXMLPUnstructuredGridWriter_m.f90:52: ok=0_c_int
src/vtkXMLPUnstructuredGridWriter_m.f90:54: ok=c_pw_write(this%GetInternalHandle(),1_c_int)
src/vtkXMLRectilinearGridReader_m.f90:5: use iso_c_binding,only:c_int
src/vtkXMLRectilinearGridReader_m.f90:17: this%kind=2_c_int
src/vtkXMLRectilinearGridReader_m.f90:25: g%kind=2_c_int
src/vtkXMLRectilinearGridWriter_m.f90:5: use iso_c_binding,only:c_int
src/vtkXMLRectilinearGridWriter_m.f90:17: this%kind=2_c_int
src/vtkXMLStructuredGridReader_m.f90:5: use iso_c_binding,only:c_int
src/vtkXMLStructuredGridReader_m.f90:17: this%kind=3_c_int
src/vtkXMLStructuredGridReader_m.f90:25: g%kind=3_c_int
src/vtkXMLStructuredGridWriter_m.f90:5: use iso_c_binding,only:c_int
src/vtkXMLStructuredGridWriter_m.f90:17: this%kind=3_c_int
src/vtk_dataset_access_abi_m.f90:18: import c_ptr,c_long_long,c_double,c_int
src/vtk_dataset_access_abi_m.f90:21: real(c_double),intent(out)::xyz(3)
src/vtk_dataset_access_abi_m.f90:22: integer(c_int)::ok
src/vtk_dataset_access_abi_m.f90:25: import c_ptr,c_int,c_char,c_long_long,c_double
src/vtk_dataset_access_abi_m.f90:27: integer(c_int),value::association
src/vtk_dataset_access_abi_m.f90:30: real(c_double),intent(out)::value
src/vtk_dataset_access_abi_m.f90:31: integer(c_int)::ok
src/vtk_ensight_abi_m.f90:2: use iso_c_binding, only: c_ptr,c_char,c_int
src/vtk_ensight_abi_m.f90:17: import c_ptr,c_int
src/vtk_ensight_abi_m.f90:19: integer(c_int)::ok
src/vtk_ensight_abi_m.f90:27: import c_ptr,c_int
src/vtk_ensight_abi_m.f90:29: integer(c_int),intent(out)::np,nc
src/vtk_ensight_variables_abi_m.f90:2: use iso_c_binding, only: c_ptr,c_int,c_double,c_char
src/vtk_ensight_variables_abi_m.f90:8: import c_ptr,c_int
src/vtk_ensight_variables_abi_m.f90:10: integer(c_int)::n
src/vtk_ensight_variables_abi_m.f90:13: import c_ptr,c_int,c_double
src/vtk_ensight_variables_abi_m.f90:15: integer(c_int),value::i
src/vtk_ensight_variables_abi_m.f90:16: integer(c_int),intent(out)::np,nc
src/vtk_ensight_variables_abi_m.f90:17: real(c_double),intent(out)::x0
src/vtk_ensight_variables_abi_m.f90:18: integer(c_int)::ok
src/vtk_ensight_variables_abi_m.f90:21: import c_ptr,c_int,c_char,c_double
src/vtk_ensight_variables_abi_m.f90:23: integer(c_int),value::i,assoc,tuple
src/vtk_ensight_variables_abi_m.f90:25: real(c_double),intent(out)::value
src/vtk_ensight_variables_abi_m.f90:26: integer(c_int)::ok
src/vtk_generic_array_abi_m.f90:24: import c_ptr,c_int
src/vtk_generic_array_abi_m.f90:26: integer(c_int)::n
src/vtk_generic_array_abi_m.f90:34: import c_ptr,c_long_long,c_int,c_double
src/vtk_generic_array_abi_m.f90:37: integer(c_int),value::j
src/vtk_generic_array_abi_m.f90:38: real(c_double),intent(out)::v
src/vtk_generic_array_abi_m.f90:39: integer(c_int)::ok
src/vtk_legacy_abi_m.f90:18: import c_ptr,c_int
src/vtk_legacy_abi_m.f90:20: integer(c_int)::n
src/vtk_legacy_abi_m.f90:23: import c_ptr,c_int
src/vtk_legacy_abi_m.f90:25: integer(c_int)::n
src/vtk_legacy_abi_m.f90:28: import c_ptr,c_int
src/vtk_legacy_abi_m.f90:30: integer(c_int),value::k
src/vtk_legacy_abi_m.f90:43: import c_ptr,c_int
src/vtk_legacy_abi_m.f90:45: integer(c_int),value::k
src/vtk_legacy_abi_m.f90:48: import c_ptr,c_int
src/vtk_legacy_abi_m.f90:50: integer(c_int),value::b
src/vtk_legacy_abi_m.f90:53: import c_ptr,c_int
src/vtk_legacy_abi_m.f90:55: integer(c_int)::n
src/vtk_multiblock_abi_m.f90:27: import c_ptr,c_long_long,c_int
src/vtk_multiblock_abi_m.f90:30: integer(c_int)::ok
src/vtk_multiblock_abi_m.f90:39: import c_ptr,c_long_long,c_int
src/vtk_multiblock_abi_m.f90:42: integer(c_int)::k
src/vtk_multiblock_abi_m.f90:45: import c_ptr,c_long_long,c_char,c_int
src/vtk_multiblock_abi_m.f90:49: integer(c_int)::ok
src/vtk_multiblock_abi_m.f90:52: import c_ptr,c_long_long,c_char,c_int
src/vtk_multiblock_abi_m.f90:56: integer(c_int),value::cap
src/vtk_multiblock_abi_m.f90:57: integer(c_int)::ok
src/vtk_multiblock_abi_m.f90:69: import c_ptr,c_int
src/vtk_multiblock_abi_m.f90:71: integer(c_int)::ok
src/vtk_multiblock_abi_m.f90:92: import c_ptr,c_int
src/vtk_multiblock_abi_m.f90:94: integer(c_int)::ok
src/vtk_obj_abi_m.f90:2: use iso_c_binding, only: c_ptr, c_char, c_int
src/vtk_obj_abi_m.f90:17: import c_ptr,c_int
src/vtk_obj_abi_m.f90:19: integer(c_int) :: n
src/vtk_obj_export_abi_m.f90:2: use iso_c_binding, only: c_ptr,c_char,c_int
src/vtk_obj_export_abi_m.f90:17: import c_ptr,c_int
src/vtk_obj_export_abi_m.f90:19: integer(c_int) :: n
src/vtk_obj_export_abi_m.f90:22: import c_ptr,c_int
src/vtk_obj_export_abi_m.f90:24: integer(c_int) :: n
src/vtk_parallel_structured_abi_m.f90:2: use iso_c_binding, only: c_ptr,c_int,c_char
src/vtk_parallel_structured_abi_m.f90:8: import c_ptr,c_int
src/vtk_parallel_structured_abi_m.f90:9: integer(c_int),value::k
src/vtk_parallel_structured_abi_m.f90:13: import c_ptr,c_int,c_char
src/vtk_parallel_structured_abi_m.f90:15: integer(c_int),value::k
src/vtk_parallel_structured_abi_m.f90:19: import c_ptr,c_int
src/vtk_parallel_structured_abi_m.f90:21: integer(c_int),value::k
src/vtk_parallel_structured_abi_m.f90:22: integer(c_int)::ok
src/vtk_parallel_structured_abi_m.f90:25: import c_ptr,c_int
src/vtk_parallel_structured_abi_m.f90:27: integer(c_int),value::k
src/vtk_parallel_structured_writer_abi_m.f90:8: import c_int,c_ptr
src/vtk_parallel_structured_writer_abi_m.f90:9: integer(c_int),value::k
src/vtk_parallel_structured_writer_abi_m.f90:13: import c_ptr,c_int,c_char
src/vtk_parallel_structured_writer_abi_m.f90:15: integer(c_int),value::k
src/vtk_parallel_structured_writer_abi_m.f90:19: import c_ptr,c_int
src/vtk_parallel_structured_writer_abi_m.f90:21: integer(c_int),value::k
src/vtk_parallel_structured_writer_abi_m.f90:24: import c_ptr,c_int
src/vtk_parallel_structured_writer_abi_m.f90:26: integer(c_int),value::k,n
src/vtk_parallel_structured_writer_abi_m.f90:29: import c_ptr,c_int
src/vtk_parallel_structured_writer_abi_m.f90:31: integer(c_int),value::k
src/vtk_parallel_structured_writer_abi_m.f90:32: integer(c_int)::ok
src/vtk_parallel_writer_abi_m.f90:6: import c_int,c_ptr
src/vtk_parallel_writer_abi_m.f90:7: integer(c_int),value::k
src/vtk_parallel_writer_abi_m.f90:11: import c_ptr,c_int,c_char
src/vtk_parallel_writer_abi_m.f90:13: integer(c_int),value::k
src/vtk_parallel_writer_abi_m.f90:17: import c_ptr,c_int
src/vtk_parallel_writer_abi_m.f90:19: integer(c_int),value::k
src/vtk_parallel_writer_abi_m.f90:22: import c_ptr,c_int
src/vtk_parallel_writer_abi_m.f90:24: integer(c_int),value::k,n
src/vtk_parallel_writer_abi_m.f90:27: import c_ptr,c_int
src/vtk_parallel_writer_abi_m.f90:29: integer(c_int),value::k
src/vtk_parallel_writer_abi_m.f90:30: integer(c_int)::ok
src/vtk_parallel_writer_abi_m.f90:33: import c_ptr,c_int,c_char
src/vtk_parallel_writer_abi_m.f90:35: integer(c_int),value::k
src/vtk_parallel_xml_abi_m.f90:2: use iso_c_binding, only: c_ptr,c_int,c_char
src/vtk_parallel_xml_abi_m.f90:8: import c_ptr,c_int
src/vtk_parallel_xml_abi_m.f90:9: integer(c_int),value::k
src/vtk_parallel_xml_abi_m.f90:13: import c_ptr,c_int,c_char
src/vtk_parallel_xml_abi_m.f90:15: integer(c_int),value::k
src/vtk_parallel_xml_abi_m.f90:19: import c_ptr,c_int
src/vtk_parallel_xml_abi_m.f90:21: integer(c_int),value::k
src/vtk_parallel_xml_abi_m.f90:22: integer(c_int)::ok
src/vtk_parallel_xml_abi_m.f90:25: import c_ptr,c_int
src/vtk_parallel_xml_abi_m.f90:27: integer(c_int),value::k
src/vtk_ply_abi_m.f90:18: import c_ptr,c_int
src/vtk_ply_abi_m.f90:20: integer(c_int)::n
src/vtk_ply_abi_m.f90:41: import c_ptr,c_int
src/vtk_ply_abi_m.f90:43: integer(c_int),value::b
src/vtk_ply_abi_m.f90:46: import c_ptr,c_int
src/vtk_ply_abi_m.f90:48: integer(c_int)::n
src/vtk_ply_rgb_abi_m.f90:17: import c_ptr,c_signed_char,c_int
src/vtk_ply_rgb_abi_m.f90:20: integer(c_int),value::n
src/vtk_ply_rgb_abi_m.f90:21: integer(c_int)::ok
src/vtk_ply_rgb_abi_m.f90:24: import c_ptr,c_signed_char,c_int
src/vtk_ply_rgb_abi_m.f90:27: integer(c_int),value::n
src/vtk_ply_rgb_abi_m.f90:28: integer(c_int)::ok
src/vtk_stl_abi_m.f90:18: import c_ptr,c_int
src/vtk_stl_abi_m.f90:20: integer(c_int)::n
src/vtk_stl_abi_m.f90:41: import c_ptr,c_int
src/vtk_stl_abi_m.f90:43: integer(c_int),value::b
src/vtk_stl_abi_m.f90:46: import c_ptr,c_int
src/vtk_stl_abi_m.f90:48: integer(c_int)::n
src/vtk_structured_common_m.f90:27: use iso_c_binding,only:c_associated,c_int,c_long_long,c_double,c_null_char,c_ptr,c_null_ptr
src/vtk_structured_common_m.f90:32: integer(c_int) :: kind=0
src/vtk_structured_common_m.f90:71: integer(c_int)::kind=0
src/vtk_structured_common_m.f90:78: integer(c_int)::kind=0
src/vtk_structured_common_m.f90:86: import :: c_ptr, c_int
src/vtk_structured_common_m.f90:88: integer(c_int), value :: axis
src/vtk_structured_common_m.f90:91: import :: c_ptr, c_int
src/vtk_structured_common_m.f90:93: integer(c_int), value :: axis, exact_double
src/vtk_structured_common_m.f90:113: integer(c_int),intent(in)::d(3)
src/vtk_structured_common_m.f90:119: integer(c_int),intent(out)::d(3)
src/vtk_structured_common_m.f90:120: integer(c_int)::status
src/vtk_structured_common_m.f90:121: d=0_c_int
src/vtk_structured_common_m.f90:124: if(status/=1_c_int)d=0_c_int
src/vtk_structured_common_m.f90:128: real(c_double),intent(in)::x(3)
src/vtk_structured_common_m.f90:133: real(c_double),intent(in)::x(3)
src/vtk_structured_common_m.f90:186: integer(c_int),intent(in)::axis
src/vtk_structured_common_m.f90:194: integer(c_int),intent(in)::axis
src/vtk_structured_common_m.f90:198: if(c_associated(this%GetInternalHandle()))call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(),axis,1_c_int))
src/vtk_structured_common_m.f90:203: call set_coord(this,0_c_int,a)
src/vtk_structured_common_m.f90:208: call set_coord(this,1_c_int,a)
src/vtk_structured_common_m.f90:213: call set_coord(this,2_c_int,a)
src/vtk_structured_common_m.f90:218: call get_coord(this,0_c_int,a)
src/vtk_structured_common_m.f90:223: call get_coord(this,1_c_int,a)
src/vtk_structured_common_m.f90:228: call get_coord(this,2_c_int,a)
src/vtk_structured_common_m.f90:237: call c_coords_set(this%GetInternalHandle(), 0_c_int, a%GetInternalHandle())
src/vtk_structured_common_m.f90:247: call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(), 0_c_int, 0_c_int))
src/vtk_structured_common_m.f90:257: call c_coords_set(this%GetInternalHandle(), 1_c_int, a%GetInternalHandle())
src/vtk_structured_common_m.f90:267: call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(), 1_c_int, 0_c_int))
src/vtk_structured_common_m.f90:277: call c_coords_set(this%GetInternalHandle(), 2_c_int, a%GetInternalHandle())
src/vtk_structured_common_m.f90:287: call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(), 2_c_int, 0_c_int))
examples/example_background.f90:2: use iso_c_binding, only: c_double
examples/example_background.f90:71: call property%SetColor([0.95_c_double, 0.70_c_double, 0.25_c_double])
examples/example_camera_interactive.f90:2: use iso_c_binding, only: c_char, c_ptr, c_int
examples/example_camera_interactive.f90:222: integer(c_int) function on_key(key, context) bind(C) result(consumed)
examples/example_camera_interactive.f90:223: integer(c_int), value :: key
examples/example_camera_interactive.f90:229: consumed = 0_c_int
examples/example_camera_interactive.f90:230: if (key < iachar('1', kind=c_int) .or. key > iachar('8', kind=c_int)) return
examples/example_camera_interactive.f90:231: index = key - iachar('1', kind=c_int) + 1
examples/example_camera_interactive.f90:235: consumed = 1_c_int
tests/test_assignment_hierarchy.f90:2: use iso_c_binding, only: c_int, c_long_long
tests/test_assignment_hierarchy.f90:33: integer(c_int) :: dimensions(3)
tests/test_assignment_hierarchy.f90:36: call source%SetDimensions([3_c_int, 4_c_int, 2_c_int])
tests/test_assignment_hierarchy.f90:40: if (any(dimensions /= [3_c_int, 4_c_int, 2_c_int])) error stop 21
tests/test_assignment_hierarchy.f90:48: integer(c_int) :: dimensions(3)
tests/test_assignment_hierarchy.f90:51: call source%SetDimensions([3_c_int, 2_c_int, 2_c_int])
tests/test_assignment_hierarchy.f90:55: if (any(dimensions /= [3_c_int, 2_c_int, 2_c_int])) error stop 31
tests/test_assignment_hierarchy.f90:62: integer(c_int) :: dimensions(3)
tests/test_assignment_hierarchy.f90:65: call source%SetDimensions([2_c_int, 3_c_int, 2_c_int])
tests/test_assignment_hierarchy.f90:69: if (any(dimensions /= [2_c_int, 3_c_int, 2_c_int])) error stop 41
tests/test_assignment_stress.f90:2: use iso_c_binding, only: c_double, c_long_long
tests/test_assignment_stress.f90:21: real(c_double) :: actual(3), expected(3)
tests/test_assignment_stress.f90:25: expected = [real(iteration, c_double), 2.0_c_double, 3.0_c_double]
tests/test_assignment_stress.f90:39: if (any(abs(actual - expected) > 1.0e-12_c_double)) error stop 14
tests/test_assignment_stress.f90:51: point_id = points%InsertNextPoint([real(iteration, c_double), 0.0_c_double, 0.0_c_double])
tests/test_defined_assignment.f90:2: use iso_c_binding, only: c_double, c_long_long
tests/test_defined_assignment.f90:7: real(c_double) :: xyz(3)
tests/test_defined_assignment.f90:12: id = source%InsertNextPoint([1.0_c_double, 2.0_c_double, 3.0_c_double])
tests/test_defined_assignment.f90:20: if (any(abs(xyz - [1.0_c_double, 2.0_c_double, 3.0_c_double]) > 1.0e-12_c_double)) error stop 13
tests/test_defined_assignment.f90:28: id = replacement%InsertNextPoint([4.0_c_double, 5.0_c_double, 6.0_c_double])
tests/test_defined_assignment.f90:34: if (any(abs(xyz - [4.0_c_double, 5.0_c_double, 6.0_c_double]) > 1.0e-12_c_double)) error stop 17
tests/test_derived_assignment_lifetime.f90:2: use iso_c_binding, only: c_double, c_long_long
tests/test_derived_assignment_lifetime.f90:9: real(c_double) :: xyz(3)
tests/test_derived_assignment_lifetime.f90:16: if (any(abs(xyz - [7.0_c_double, 8.0_c_double, 9.0_c_double]) > 1.0e-12_c_double)) error stop 23
tests/test_derived_assignment_lifetime.f90:33: point_id = local_points%InsertNextPoint([7.0_c_double, 8.0_c_double, 9.0_c_double])
tests/test_derived_assignment_lifetime.f90:47: point_id = local_points%InsertNextPoint([1.0_c_double, 2.0_c_double, 3.0_c_double])
tests/test_getter_ownership.f90:2: use iso_c_binding, only: c_double, c_long_long
tests/test_getter_ownership.f90:9: real(c_double) :: xyz(3)
tests/test_getter_ownership.f90:14: point_id = original%InsertNextPoint([2.0_c_double, 4.0_c_double, 6.0_c_double])
tests/test_getter_ownership.f90:27: if (any(abs(xyz - [2.0_c_double, 4.0_c_double, 6.0_c_double]) > 1.0e-12_c_double)) error stop 14
tests/test_interactor_key_observer.f90:2: use iso_c_binding, only: c_char, c_ptr, c_int, c_f_pointer
tests/test_interactor_key_observer.f90:6: integer(c_int), value :: key
tests/test_interactor_key_observer.f90:8: integer(c_int), pointer, volatile :: count
tests/test_interactor_key_observer.f90:12: if (key == iachar('1', kind=c_int)) count = count + 1_c_int
tests/test_interactor_key_observer.f90:15: integer(c_int) function receive_char(key, context) bind(C) result(consumed)
tests/test_interactor_key_observer.f90:16: integer(c_int), value :: key
tests/test_interactor_key_observer.f90:18: integer(c_int), pointer, volatile :: count
tests/test_interactor_key_observer.f90:22: count = count + 1_c_int
tests/test_interactor_key_observer.f90:23: consumed = 0_c_int
tests/test_interactor_key_observer.f90:24: if (key == iachar('~', kind=c_int)) consumed = 1_c_int
tests/test_interactor_key_observer.f90:29: use iso_c_binding, only: c_int, c_loc, c_char
tests/test_interactor_key_observer.f90:40: integer(c_int), target, volatile :: char_count = 0
tests/test_interactor_key_observer.f90:41: integer(c_int), target, volatile :: count = 0
tests/test_interactor_key_observer.f90:72: if (char_count /= 2_c_int) error stop 'char callback delivery'
tests/test_interactor_key_observer.f90:77: if (char_count /= 2_c_int) error stop 'char callback after removal'
tests/test_native_enum_values.f90:2: use iso_c_binding, only: c_int
tests/test_native_enum_values.f90:25: import c_int
tests/test_native_enum_values.f90:26: integer(c_int), value :: index
tests/test_native_enum_values.f90:27: integer(c_int) :: value
tests/test_native_enum_values.f90:30: import c_int
tests/test_native_enum_values.f90:31: integer(c_int), value :: index
tests/test_native_enum_values.f90:32: integer(c_int) :: value
tests/test_native_enum_values.f90:35: import c_int
tests/test_native_enum_values.f90:36: integer(c_int), value :: index
tests/test_native_enum_values.f90:37: integer(c_int) :: value
tests/test_native_enum_values.f90:40: import c_int
tests/test_native_enum_values.f90:41: integer(c_int), value :: index
tests/test_native_enum_values.f90:42: integer(c_int) :: value
tests/test_native_enum_values.f90:46: if (native_value(0_c_int) /= VTK_VOID) error stop "VTK_VOID"
tests/test_native_enum_values.f90:47: if (native_value(1_c_int) /= VTK_BIT) error stop "VTK_BIT"
tests/test_native_enum_values.f90:48: if (native_value(2_c_int) /= VTK_CHAR) error stop "VTK_CHAR"
tests/test_native_enum_values.f90:49: if (native_value(3_c_int) /= VTK_SIGNED_CHAR) error stop "VTK_SIGNED_CHAR"
tests/test_native_enum_values.f90:50: if (native_value(4_c_int) /= VTK_UNSIGNED_CHAR) error stop "VTK_UNSIGNED_CHAR"
tests/test_native_enum_values.f90:51: if (native_value(5_c_int) /= VTK_SHORT) error stop "VTK_SHORT"
tests/test_native_enum_values.f90:52: if (native_value(6_c_int) /= VTK_UNSIGNED_SHORT) error stop "VTK_UNSIGNED_SHORT"
tests/test_native_enum_values.f90:53: if (native_value(7_c_int) /= VTK_INT) error stop "VTK_INT"
tests/test_native_enum_values.f90:54: if (native_value(8_c_int) /= VTK_UNSIGNED_INT) error stop "VTK_UNSIGNED_INT"
tests/test_native_enum_values.f90:55: if (native_value(9_c_int) /= VTK_LONG) error stop "VTK_LONG"
tests/test_native_enum_values.f90:56: if (native_value(10_c_int) /= VTK_UNSIGNED_LONG) error stop "VTK_UNSIGNED_LONG"
tests/test_native_enum_values.f90:57: if (native_value(11_c_int) /= VTK_FLOAT) error stop "VTK_FLOAT"
tests/test_native_enum_values.f90:58: if (native_value(12_c_int) /= VTK_DOUBLE) error stop "VTK_DOUBLE"
tests/test_native_enum_values.f90:59: if (native_value(13_c_int) /= VTK_ID_TYPE) error stop "VTK_ID_TYPE"
tests/test_native_enum_values.f90:60: if (native_value(14_c_int) /= VTK_STRING) error stop "VTK_STRING"
tests/test_native_enum_values.f90:61: if (native_value(15_c_int) /= VTK_OPAQUE) error stop "VTK_OPAQUE"
tests/test_native_enum_values.f90:62: if (native_value(16_c_int) /= VTK_LONG_LONG) error stop "VTK_LONG_LONG"
tests/test_native_enum_values.f90:63: if (native_value(17_c_int) /= VTK_UNSIGNED_LONG_LONG) error stop "VTK_UNSIGNED_LONG_LONG"
tests/test_native_enum_values.f90:64: if (native_value(18_c_int) /= VTK_VARIANT) error stop "VTK_VARIANT"
tests/test_native_enum_values.f90:65: if (native_value(19_c_int) /= VTK_OBJECT) error stop "VTK_OBJECT"
tests/test_native_enum_values.f90:66: if (native_value(20_c_int) /= VTK_ABSTRACT_ARRAY) error stop "VTK_ABSTRACT_ARRAY"
tests/test_native_enum_values.f90:67: if (native_value(21_c_int) /= VTK_DATA_ARRAY) error stop "VTK_DATA_ARRAY"
tests/test_native_enum_values.f90:68: if (native_value(22_c_int) /= VTK_STRING_ARRAY) error stop "VTK_STRING_ARRAY"
tests/test_native_enum_values.f90:69: if (native_value(23_c_int) /= VTK_VARIANT_ARRAY) error stop "VTK_VARIANT_ARRAY"
tests/test_native_enum_values.f90:70: if (native_value(24_c_int) /= VTK_BIT_ARRAY) error stop "VTK_BIT_ARRAY"
tests/test_native_enum_values.f90:71: if (native_value(25_c_int) /= VTK_AOS_DATA_ARRAY) error stop "VTK_AOS_DATA_ARRAY"
tests/test_native_enum_values.f90:72: if (native_value(26_c_int) /= VTK_SOA_DATA_ARRAY) error stop "VTK_SOA_DATA_ARRAY"
tests/test_native_enum_values.f90:73: if (native_value(27_c_int) /= VTK_SCALED_SOA_DATA_ARRAY) error stop "VTK_SCALED_SOA_DATA_ARRAY"
tests/test_native_enum_values.f90:74: if (native_value(28_c_int) /= VTKM_DATA_ARRAY) error stop "VTKM_DATA_ARRAY"
tests/test_native_enum_values.f90:75: if (native_value(29_c_int) /= VTK_PERIODIC_DATA_ARRAY) error stop "VTK_PERIODIC_DATA_ARRAY"
tests/test_native_enum_values.f90:76: if (native_value(30_c_int) /= VTK_IMPLICIT_ARRAY) error stop "VTK_IMPLICIT_ARRAY"
tests/test_native_enum_values.f90:77: if (native_value(31_c_int) /= VTK_AFFINE_ARRAY) error stop "VTK_AFFINE_ARRAY"
tests/test_native_enum_values.f90:78: if (native_value(32_c_int) /= VTK_COMPOSITE_ARRAY) error stop "VTK_COMPOSITE_ARRAY"
tests/test_native_enum_values.f90:79: if (native_value(33_c_int) /= VTK_CONSTANT_ARRAY) error stop "VTK_CONSTANT_ARRAY"
tests/test_native_enum_values.f90:80: if (native_value(34_c_int) /= VTK_INDEXED_ARRAY) error stop "VTK_INDEXED_ARRAY"
tests/test_native_enum_values.f90:81: if (native_value(35_c_int) /= VTK_STD_FUNCTION_ARRAY) error stop "VTK_STD_FUNCTION_ARRAY"
tests/test_native_enum_values.f90:82: if (native_value(36_c_int) /= VTK_STRIDED_ARRAY) error stop "VTK_STRIDED_ARRAY"
tests/test_native_enum_values.f90:83: if (native_value(37_c_int) /= VTK_STRUCTURED_POINT_ARRAY) error stop "VTK_STRUCTURED_POINT_ARRAY"
tests/test_native_enum_values.f90:84: if (native_value(38_c_int) /= VTK_NUM_ARRAY_TYPES) error stop "VTK_NUM_ARRAY_TYPES"
tests/test_native_enum_values.f90:85: if (native_value(39_c_int) /= VTK_POLY_DATA) error stop "VTK_POLY_DATA"
tests/test_native_enum_values.f90:86: if (native_value(40_c_int) /= VTK_STRUCTURED_POINTS) error stop "VTK_STRUCTURED_POINTS"
tests/test_native_enum_values.f90:87: if (native_value(41_c_int) /= VTK_STRUCTURED_GRID) error stop "VTK_STRUCTURED_GRID"
tests/test_native_enum_values.f90:88: if (native_value(42_c_int) /= VTK_RECTILINEAR_GRID) error stop "VTK_RECTILINEAR_GRID"
tests/test_native_enum_values.f90:89: if (native_value(43_c_int) /= VTK_UNSTRUCTURED_GRID) error stop "VTK_UNSTRUCTURED_GRID"
tests/test_native_enum_values.f90:90: if (native_value(44_c_int) /= VTK_PIECEWISE_FUNCTION) error stop "VTK_PIECEWISE_FUNCTION"
tests/test_native_enum_values.f90:91: if (native_value(45_c_int) /= VTK_IMAGE_DATA) error stop "VTK_IMAGE_DATA"
tests/test_native_enum_values.f90:92: if (native_value(46_c_int) /= VTK_DATA_OBJECT) error stop "VTK_DATA_OBJECT"
tests/test_native_enum_values.f90:93: if (native_value(47_c_int) /= VTK_DATA_SET) error stop "VTK_DATA_SET"
tests/test_native_enum_values.f90:94: if (native_value(48_c_int) /= VTK_POINT_SET) error stop "VTK_POINT_SET"
tests/test_native_enum_values.f90:95: if (native_value(49_c_int) /= VTK_UNIFORM_GRID) error stop "VTK_UNIFORM_GRID"
tests/test_native_enum_values.f90:96: if (native_value(50_c_int) /= VTK_COMPOSITE_DATA_SET) error stop "VTK_COMPOSITE_DATA_SET"
tests/test_native_enum_values.f90:97: if (native_value(51_c_int) /= VTK_MULTIBLOCK_DATA_SET) error stop "VTK_MULTIBLOCK_DATA_SET"
tests/test_native_enum_values.f90:98: if (native_value(52_c_int) /= VTK_GENERIC_DATA_SET) error stop "VTK_GENERIC_DATA_SET"
tests/test_native_enum_values.f90:99: if (native_value(53_c_int) /= VTK_TABLE) error stop "VTK_TABLE"
tests/test_native_enum_values.f90:100: if (native_value(54_c_int) /= VTK_GRAPH) error stop "VTK_GRAPH"
tests/test_native_enum_values.f90:101: if (native_value(55_c_int) /= VTK_TREE) error stop "VTK_TREE"
tests/test_native_enum_values.f90:102: if (native_value(56_c_int) /= VTK_SELECTION) error stop "VTK_SELECTION"
tests/test_native_enum_values.f90:103: if (native_value(57_c_int) /= VTK_DIRECTED_GRAPH) error stop "VTK_DIRECTED_GRAPH"
tests/test_native_enum_values.f90:104: if (native_value(58_c_int) /= VTK_UNDIRECTED_GRAPH) error stop "VTK_UNDIRECTED_GRAPH"
tests/test_native_enum_values.f90:105: if (native_value(59_c_int) /= VTK_MULTIPIECE_DATA_SET) error stop "VTK_MULTIPIECE_DATA_SET"
tests/test_native_enum_values.f90:106: if (native_value(60_c_int) /= VTK_DIRECTED_ACYCLIC_GRAPH) error stop "VTK_DIRECTED_ACYCLIC_GRAPH"
tests/test_native_enum_values.f90:107: if (native_value(61_c_int) /= VTK_ARRAY_DATA) error stop "VTK_ARRAY_DATA"
tests/test_native_enum_values.f90:108: if (native_value(62_c_int) /= VTK_REEB_GRAPH) error stop "VTK_REEB_GRAPH"
tests/test_native_enum_values.f90:109: if (native_value(63_c_int) /= VTK_UNIFORM_GRID_AMR) error stop "VTK_UNIFORM_GRID_AMR"
tests/test_native_enum_values.f90:110: if (native_value(64_c_int) /= VTK_NON_OVERLAPPING_AMR) error stop "VTK_NON_OVERLAPPING_AMR"
tests/test_native_enum_values.f90:111: if (native_value(65_c_int) /= VTK_OVERLAPPING_AMR) error stop "VTK_OVERLAPPING_AMR"
tests/test_native_enum_values.f90:112: if (native_value(66_c_int) /= VTK_HYPER_TREE_GRID) error stop "VTK_HYPER_TREE_GRID"
tests/test_native_enum_values.f90:113: if (native_value(67_c_int) /= VTK_MOLECULE) error stop "VTK_MOLECULE"
tests/test_native_enum_values.f90:114: if (native_value(68_c_int) /= VTK_PATH) error stop "VTK_PATH"
tests/test_native_enum_values.f90:115: if (native_value(69_c_int) /= VTK_UNSTRUCTURED_GRID_BASE) error stop "VTK_UNSTRUCTURED_GRID_BASE"
tests/test_native_enum_values.f90:116: if (native_value(70_c_int) /= VTK_PARTITIONED_DATA_SET) error stop "VTK_PARTITIONED_DATA_SET"
tests/test_native_enum_values.f90:117: if (native_value(71_c_int) /= VTK_PARTITIONED_DATA_SET_COLLECTION) error stop "VTK_PARTITIONED_DATA_SET_COLLECTION"
tests/test_native_enum_values.f90:118: if (native_value(72_c_int) /= VTK_UNIFORM_HYPER_TREE_GRID) error stop "VTK_UNIFORM_HYPER_TREE_GRID"
tests/test_native_enum_values.f90:119: if (native_value(73_c_int) /= VTK_EXPLICIT_STRUCTURED_GRID) error stop "VTK_EXPLICIT_STRUCTURED_GRID"
tests/test_native_enum_values.f90:120: if (native_value(74_c_int) /= VTK_DATA_OBJECT_TREE) error stop "VTK_DATA_OBJECT_TREE"
tests/test_native_enum_values.f90:121: if (native_value(75_c_int) /= VTK_ABSTRACT_ELECTRONIC_DATA) error stop "VTK_ABSTRACT_ELECTRONIC_DATA"
tests/test_native_enum_values.f90:122: if (native_value(76_c_int) /= VTK_OPEN_QUBE_ELECTRONIC_DATA) error stop "VTK_OPEN_QUBE_ELECTRONIC_DATA"
tests/test_native_enum_values.f90:123: if (native_value(77_c_int) /= VTK_ANNOTATION) error stop "VTK_ANNOTATION"
tests/test_native_enum_values.f90:124: if (native_value(78_c_int) /= VTK_ANNOTATION_LAYERS) error stop "VTK_ANNOTATION_LAYERS"
tests/test_native_enum_values.f90:125: if (native_value(79_c_int) /= VTK_BSP_CUTS) error stop "VTK_BSP_CUTS"
tests/test_native_enum_values.f90:126: if (native_value(80_c_int) /= VTK_GEO_JSON_FEATURE) error stop "VTK_GEO_JSON_FEATURE"
tests/test_native_enum_values.f90:127: if (native_value(81_c_int) /= VTK_IMAGE_STENCIL_DATA) error stop "VTK_IMAGE_STENCIL_DATA"
tests/test_native_enum_values.f90:128: if (native_value(82_c_int) /= VTK_CELL_GRID) error stop "VTK_CELL_GRID"
tests/test_native_enum_values.f90:129: if (native_value(83_c_int) /= VTK_AMR_DATA_OBJECT) error stop "VTK_AMR_DATA_OBJECT"
tests/test_native_enum_values.f90:130: if (native_value(84_c_int) /= VTK_CARTESIAN_GRID) error stop "VTK_CARTESIAN_GRID"
tests/test_native_enum_values.f90:131: if (native_value(85_c_int) /= VTK_STATISTICAL_MODEL) error stop "VTK_STATISTICAL_MODEL"
tests/test_native_enum_values.f90:132: if (native_value(86_c_int) /= VTK_EMPTY_CELL) error stop "VTK_EMPTY_CELL"
tests/test_native_enum_values.f90:133: if (native_value(87_c_int) /= VTK_VERTEX) error stop "VTK_VERTEX"
tests/test_native_enum_values.f90:134: if (native_value(88_c_int) /= VTK_POLY_VERTEX) error stop "VTK_POLY_VERTEX"
tests/test_native_enum_values.f90:135: if (native_value(89_c_int) /= VTK_LINE) error stop "VTK_LINE"
tests/test_native_enum_values.f90:136: if (native_value(90_c_int) /= VTK_POLY_LINE) error stop "VTK_POLY_LINE"
tests/test_native_enum_values.f90:137: if (native_value(91_c_int) /= VTK_TRIANGLE) error stop "VTK_TRIANGLE"
tests/test_native_enum_values.f90:138: if (native_value(92_c_int) /= VTK_TRIANGLE_STRIP) error stop "VTK_TRIANGLE_STRIP"
tests/test_native_enum_values.f90:139: if (native_value(93_c_int) /= VTK_POLYGON) error stop "VTK_POLYGON"
tests/test_native_enum_values.f90:140: if (native_value(94_c_int) /= VTK_PIXEL) error stop "VTK_PIXEL"
tests/test_native_enum_values.f90:141: if (native_value(95_c_int) /= VTK_QUAD) error stop "VTK_QUAD"
tests/test_native_enum_values.f90:142: if (native_value(96_c_int) /= VTK_TETRA) error stop "VTK_TETRA"
tests/test_native_enum_values.f90:143: if (native_value(97_c_int) /= VTK_VOXEL) error stop "VTK_VOXEL"
tests/test_native_enum_values.f90:144: if (native_value(98_c_int) /= VTK_HEXAHEDRON) error stop "VTK_HEXAHEDRON"
tests/test_native_enum_values.f90:145: if (native_value(99_c_int) /= VTK_WEDGE) error stop "VTK_WEDGE"
tests/test_native_enum_values.f90:146: if (native_value(100_c_int) /= VTK_PYRAMID) error stop "VTK_PYRAMID"
tests/test_native_enum_values.f90:147: if (native_value(101_c_int) /= VTK_PENTAGONAL_PRISM) error stop "VTK_PENTAGONAL_PRISM"
tests/test_native_enum_values.f90:148: if (native_value(102_c_int) /= VTK_HEXAGONAL_PRISM) error stop "VTK_HEXAGONAL_PRISM"
tests/test_native_enum_values.f90:149: if (native_value(103_c_int) /= VTK_QUADRATIC_EDGE) error stop "VTK_QUADRATIC_EDGE"
tests/test_native_enum_values.f90:150: if (native_value(104_c_int) /= VTK_QUADRATIC_TRIANGLE) error stop "VTK_QUADRATIC_TRIANGLE"
tests/test_native_enum_values.f90:151: if (native_value(105_c_int) /= VTK_QUADRATIC_QUAD) error stop "VTK_QUADRATIC_QUAD"
tests/test_native_enum_values.f90:152: if (native_value(106_c_int) /= VTK_QUADRATIC_POLYGON) error stop "VTK_QUADRATIC_POLYGON"
tests/test_native_enum_values.f90:153: if (native_value(107_c_int) /= VTK_QUADRATIC_TETRA) error stop "VTK_QUADRATIC_TETRA"
tests/test_native_enum_values.f90:154: if (native_value(108_c_int) /= VTK_QUADRATIC_HEXAHEDRON) error stop "VTK_QUADRATIC_HEXAHEDRON"
tests/test_native_enum_values.f90:155: if (native_value(109_c_int) /= VTK_QUADRATIC_WEDGE) error stop "VTK_QUADRATIC_WEDGE"
tests/test_native_enum_values.f90:156: if (native_value(110_c_int) /= VTK_QUADRATIC_PYRAMID) error stop "VTK_QUADRATIC_PYRAMID"
tests/test_native_enum_values.f90:157: if (native_value(111_c_int) /= VTK_BIQUADRATIC_QUAD) error stop "VTK_BIQUADRATIC_QUAD"
tests/test_native_enum_values.f90:158: if (native_value(112_c_int) /= VTK_TRIQUADRATIC_HEXAHEDRON) error stop "VTK_TRIQUADRATIC_HEXAHEDRON"
tests/test_native_enum_values.f90:159: if (native_value(113_c_int) /= VTK_TRIQUADRATIC_PYRAMID) error stop "VTK_TRIQUADRATIC_PYRAMID"
tests/test_native_enum_values.f90:160: if (native_value(114_c_int) /= VTK_QUADRATIC_LINEAR_QUAD) error stop "VTK_QUADRATIC_LINEAR_QUAD"
tests/test_native_enum_values.f90:161: if (native_value(115_c_int) /= VTK_QUADRATIC_LINEAR_WEDGE) error stop "VTK_QUADRATIC_LINEAR_WEDGE"
tests/test_native_enum_values.f90:162: if (native_value(116_c_int) /= VTK_BIQUADRATIC_QUADRATIC_WEDGE) error stop "VTK_BIQUADRATIC_QUADRATIC_WEDGE"
tests/test_native_enum_values.f90:163: if (native_value(117_c_int) /= VTK_BIQUADRATIC_QUADRATIC_HEXAHEDRON) error stop "VTK_BIQUADRATIC_QUADRATIC_HEXAHEDRON"
tests/test_native_enum_values.f90:164: if (native_value(118_c_int) /= VTK_BIQUADRATIC_TRIANGLE) error stop "VTK_BIQUADRATIC_TRIANGLE"
tests/test_native_enum_values.f90:165: if (native_value(119_c_int) /= VTK_CUBIC_LINE) error stop "VTK_CUBIC_LINE"
tests/test_native_enum_values.f90:166: if (native_value(120_c_int) /= VTK_CONVEX_POINT_SET) error stop "VTK_CONVEX_POINT_SET"
tests/test_native_enum_values.f90:167: if (native_value(121_c_int) /= VTK_POLYHEDRON) error stop "VTK_POLYHEDRON"
tests/test_native_enum_values.f90:168: if (native_value(122_c_int) /= VTK_PARAMETRIC_CURVE) error stop "VTK_PARAMETRIC_CURVE"
tests/test_native_enum_values.f90:169: if (native_value(123_c_int) /= VTK_PARAMETRIC_SURFACE) error stop "VTK_PARAMETRIC_SURFACE"
tests/test_native_enum_values.f90:170: if (native_value(124_c_int) /= VTK_PARAMETRIC_TRI_SURFACE) error stop "VTK_PARAMETRIC_TRI_SURFACE"
tests/test_native_enum_values.f90:171: if (native_value(125_c_int) /= VTK_PARAMETRIC_QUAD_SURFACE) error stop "VTK_PARAMETRIC_QUAD_SURFACE"
tests/test_native_enum_values.f90:172: if (native_value(126_c_int) /= VTK_PARAMETRIC_TETRA_REGION) error stop "VTK_PARAMETRIC_TETRA_REGION"
tests/test_native_enum_values.f90:173: if (native_value(127_c_int) /= VTK_PARAMETRIC_HEX_REGION) error stop "VTK_PARAMETRIC_HEX_REGION"
tests/test_native_enum_values.f90:174: if (native_value(128_c_int) /= VTK_HIGHER_ORDER_EDGE) error stop "VTK_HIGHER_ORDER_EDGE"
tests/test_native_enum_values.f90:175: if (native_value(129_c_int) /= VTK_HIGHER_ORDER_CURVE) error stop "VTK_HIGHER_ORDER_CURVE"
tests/test_native_enum_values.f90:176: if (native_value(130_c_int) /= VTK_HIGHER_ORDER_TRIANGLE) error stop "VTK_HIGHER_ORDER_TRIANGLE"
tests/test_native_enum_values.f90:177: if (native_value(131_c_int) /= VTK_HIGHER_ORDER_QUAD) error stop "VTK_HIGHER_ORDER_QUAD"
tests/test_native_enum_values.f90:178: if (native_value(132_c_int) /= VTK_HIGHER_ORDER_QUADRILATERAL) error stop "VTK_HIGHER_ORDER_QUADRILATERAL"
tests/test_native_enum_values.f90:179: if (native_value(133_c_int) /= VTK_HIGHER_ORDER_POLYGON) error stop "VTK_HIGHER_ORDER_POLYGON"
tests/test_native_enum_values.f90:180: if (native_value(134_c_int) /= VTK_HIGHER_ORDER_TETRAHEDRON) error stop "VTK_HIGHER_ORDER_TETRAHEDRON"
tests/test_native_enum_values.f90:181: if (native_value(135_c_int) /= VTK_HIGHER_ORDER_WEDGE) error stop "VTK_HIGHER_ORDER_WEDGE"
tests/test_native_enum_values.f90:182: if (native_value(136_c_int) /= VTK_HIGHER_ORDER_PYRAMID) error stop "VTK_HIGHER_ORDER_PYRAMID"
tests/test_native_enum_values.f90:183: if (native_value(137_c_int) /= VTK_HIGHER_ORDER_HEXAHEDRON) error stop "VTK_HIGHER_ORDER_HEXAHEDRON"
tests/test_native_enum_values.f90:184: if (native_value(138_c_int) /= VTK_LAGRANGE_CURVE) error stop "VTK_LAGRANGE_CURVE"
tests/test_native_enum_values.f90:185: if (native_value(139_c_int) /= VTK_LAGRANGE_TRIANGLE) error stop "VTK_LAGRANGE_TRIANGLE"
tests/test_native_enum_values.f90:186: if (native_value(140_c_int) /= VTK_LAGRANGE_QUADRILATERAL) error stop "VTK_LAGRANGE_QUADRILATERAL"
tests/test_native_enum_values.f90:187: if (native_value(141_c_int) /= VTK_LAGRANGE_TETRAHEDRON) error stop "VTK_LAGRANGE_TETRAHEDRON"
tests/test_native_enum_values.f90:188: if (native_value(142_c_int) /= VTK_LAGRANGE_HEXAHEDRON) error stop "VTK_LAGRANGE_HEXAHEDRON"
tests/test_native_enum_values.f90:189: if (native_value(143_c_int) /= VTK_LAGRANGE_WEDGE) error stop "VTK_LAGRANGE_WEDGE"
tests/test_native_enum_values.f90:190: if (native_value(144_c_int) /= VTK_LAGRANGE_PYRAMID) error stop "VTK_LAGRANGE_PYRAMID"
tests/test_native_enum_values.f90:191: if (native_value(145_c_int) /= VTK_BEZIER_CURVE) error stop "VTK_BEZIER_CURVE"
tests/test_native_enum_values.f90:192: if (native_value(146_c_int) /= VTK_BEZIER_TRIANGLE) error stop "VTK_BEZIER_TRIANGLE"
tests/test_native_enum_values.f90:193: if (native_value(147_c_int) /= VTK_BEZIER_QUADRILATERAL) error stop "VTK_BEZIER_QUADRILATERAL"
tests/test_native_enum_values.f90:194: if (native_value(148_c_int) /= VTK_BEZIER_TETRAHEDRON) error stop "VTK_BEZIER_TETRAHEDRON"
tests/test_native_enum_values.f90:195: if (native_value(149_c_int) /= VTK_BEZIER_HEXAHEDRON) error stop "VTK_BEZIER_HEXAHEDRON"
tests/test_native_enum_values.f90:196: if (native_value(150_c_int) /= VTK_BEZIER_WEDGE) error stop "VTK_BEZIER_WEDGE"
tests/test_native_enum_values.f90:197: if (native_value(151_c_int) /= VTK_BEZIER_PYRAMID) error stop "VTK_BEZIER_PYRAMID"
tests/test_native_enum_values.f90:198: if (native_value(152_c_int) /= VTK_NUMBER_OF_CELL_TYPES) error stop "VTK_NUMBER_OF_CELL_TYPES"
tests/test_native_enum_values.f90:200: if (attribute_value(0_c_int) /= FIELD_ASSOCIATION_POINTS) &
tests/test_native_enum_values.f90:202: if (attribute_value(1_c_int) /= FIELD_ASSOCIATION_CELLS) &
tests/test_native_enum_values.f90:204: if (attribute_value(2_c_int) /= FIELD_ASSOCIATION_NONE) &
tests/test_native_enum_values.f90:206: if (attribute_value(3_c_int) /= FIELD_ASSOCIATION_POINTS_THEN_CELLS) &
tests/test_native_enum_values.f90:208: if (attribute_value(4_c_int) /= FIELD_ASSOCIATION_VERTICES) &
tests/test_native_enum_values.f90:210: if (attribute_value(5_c_int) /= FIELD_ASSOCIATION_EDGES) &
tests/test_native_enum_values.f90:212: if (attribute_value(6_c_int) /= FIELD_ASSOCIATION_ROWS) &
tests/test_native_enum_values.f90:214: if (attribute_value(7_c_int) /= NUMBER_OF_ASSOCIATIONS) &
tests/test_native_enum_values.f90:216: if (attribute_value(8_c_int) /= POINT) &
tests/test_native_enum_values.f90:218: if (attribute_value(9_c_int) /= CELL) &
tests/test_native_enum_values.f90:220: if (attribute_value(10_c_int) /= FIELD) &
tests/test_native_enum_values.f90:222: if (attribute_value(11_c_int) /= POINT_THEN_CELL) &
tests/test_native_enum_values.f90:224: if (attribute_value(12_c_int) /= VERTEX) &
tests/test_native_enum_values.f90:226: if (attribute_value(13_c_int) /= EDGE) &
tests/test_native_enum_values.f90:228: if (attribute_value(14_c_int) /= ROW) &
tests/test_native_enum_values.f90:230: if (attribute_value(15_c_int) /= NUMBER_OF_ATTRIBUTE_TYPES) &
tests/test_native_enum_values.f90:232: if (attribute_value(16_c_int) /= FIELD_OPERATION_PRESERVED) &
tests/test_native_enum_values.f90:234: if (attribute_value(17_c_int) /= FIELD_OPERATION_REINTERPOLATED) &
tests/test_native_enum_values.f90:236: if (attribute_value(18_c_int) /= FIELD_OPERATION_MODIFIED) &
tests/test_native_enum_values.f90:238: if (attribute_value(19_c_int) /= FIELD_OPERATION_REMOVED) &
tests/test_native_enum_values.f90:240: if (attribute_value(20_c_int) /= SCALARS) &
tests/test_native_enum_values.f90:242: if (attribute_value(21_c_int) /= VECTORS) &
tests/test_native_enum_values.f90:244: if (attribute_value(22_c_int) /= NORMALS) &
tests/test_native_enum_values.f90:246: if (attribute_value(23_c_int) /= TCOORDS) &
tests/test_native_enum_values.f90:248: if (attribute_value(24_c_int) /= TENSORS) &
tests/test_native_enum_values.f90:250: if (attribute_value(25_c_int) /= GLOBALIDS) &
tests/test_native_enum_values.f90:252: if (attribute_value(26_c_int) /= PEDIGREEIDS) &
tests/test_native_enum_values.f90:254: if (attribute_value(27_c_int) /= EDGEFLAG) &
tests/test_native_enum_values.f90:256: if (attribute_value(28_c_int) /= TANGENTS) &
tests/test_native_enum_values.f90:258: if (attribute_value(29_c_int) /= RATIONALWEIGHTS) &
tests/test_native_enum_values.f90:260: if (attribute_value(30_c_int) /= HIGHERORDERDEGREES) &
tests/test_native_enum_values.f90:262: if (attribute_value(31_c_int) /= PROCESSIDS) &
tests/test_native_enum_values.f90:264: if (attribute_value(32_c_int) /= NUM_ATTRIBUTES) &
tests/test_native_enum_values.f90:266: if (attribute_value(33_c_int) /= MAX) &
tests/test_native_enum_values.f90:268: if (attribute_value(34_c_int) /= EXACT) &
tests/test_native_enum_values.f90:270: if (attribute_value(35_c_int) /= NOLIMIT) &
tests/test_native_enum_values.f90:272: if (attribute_value(36_c_int) /= DUPLICATECELL) &
tests/test_native_enum_values.f90:274: if (attribute_value(37_c_int) /= HIGHCONNECTIVITYCELL) &
tests/test_native_enum_values.f90:276: if (attribute_value(38_c_int) /= LOWCONNECTIVITYCELL) &
tests/test_native_enum_values.f90:278: if (attribute_value(39_c_int) /= REFINEDCELL) &
tests/test_native_enum_values.f90:280: if (attribute_value(40_c_int) /= EXTERIORCELL) &
tests/test_native_enum_values.f90:282: if (attribute_value(41_c_int) /= HIDDENCELL) &
tests/test_native_enum_values.f90:284: if (attribute_value(42_c_int) /= DUPLICATEPOINT) &
tests/test_native_enum_values.f90:286: if (attribute_value(43_c_int) /= HIDDENPOINT) &
tests/test_native_enum_values.f90:288: if (attribute_value(44_c_int) /= COPYTUPLE) &
tests/test_native_enum_values.f90:290: if (attribute_value(45_c_int) /= INTERPOLATE) &
tests/test_native_enum_values.f90:292: if (attribute_value(46_c_int) /= PASSDATA) &
tests/test_native_enum_values.f90:294: if (attribute_value(47_c_int) /= ALLCOPY) &
tests/test_native_enum_values.f90:297: if (mapper_value(0_c_int) /= VTK_RESOLVE_OFF) &
tests/test_native_enum_values.f90:299: if (mapper_value(1_c_int) /= VTK_RESOLVE_POLYGON_OFFSET) &
tests/test_native_enum_values.f90:301: if (mapper_value(2_c_int) /= VTK_RESOLVE_SHIFT_ZBUFFER) &
tests/test_native_enum_values.f90:303: if (mapper_value(3_c_int) /= VTK_GET_ARRAY_BY_ID) &
tests/test_native_enum_values.f90:305: if (mapper_value(4_c_int) /= VTK_GET_ARRAY_BY_NAME) &
tests/test_native_enum_values.f90:307: if (mapper_value(5_c_int) /= VTK_MATERIALMODE_DEFAULT) &
tests/test_native_enum_values.f90:309: if (mapper_value(6_c_int) /= VTK_MATERIALMODE_AMBIENT) &
tests/test_native_enum_values.f90:311: if (mapper_value(7_c_int) /= VTK_MATERIALMODE_DIFFUSE) &
tests/test_native_enum_values.f90:313: if (mapper_value(8_c_int) /= VTK_MATERIALMODE_AMBIENT_AND_DIFFUSE) &
tests/test_native_enum_values.f90:315: if (mapper_value(9_c_int) /= VTK_SCALAR_MODE_DEFAULT) &
tests/test_native_enum_values.f90:317: if (mapper_value(10_c_int) /= VTK_SCALAR_MODE_USE_POINT_DATA) &
tests/test_native_enum_values.f90:319: if (mapper_value(11_c_int) /= VTK_SCALAR_MODE_USE_CELL_DATA) &
tests/test_native_enum_values.f90:321: if (mapper_value(12_c_int) /= VTK_SCALAR_MODE_USE_POINT_FIELD_DATA) &
tests/test_native_enum_values.f90:323: if (mapper_value(13_c_int) /= VTK_SCALAR_MODE_USE_CELL_FIELD_DATA) &
tests/test_native_enum_values.f90:325: if (mapper_value(14_c_int) /= VTK_SCALAR_MODE_USE_FIELD_DATA) &
tests/test_native_enum_values.f90:327: if (mapper_value(15_c_int) /= VTK_COLOR_MODE_DEFAULT) &
tests/test_native_enum_values.f90:329: if (mapper_value(16_c_int) /= VTK_COLOR_MODE_MAP_SCALARS) &
tests/test_native_enum_values.f90:331: if (mapper_value(17_c_int) /= VTK_COLOR_MODE_DIRECT_SCALARS) &
tests/test_native_enum_values.f90:334: if (property_value(0_c_int) /= VTK_FLAT) &
tests/test_native_enum_values.f90:336: if (property_value(1_c_int) /= VTK_GOURAUD) &
tests/test_native_enum_values.f90:338: if (property_value(2_c_int) /= VTK_PHONG) &
tests/test_native_enum_values.f90:340: if (property_value(3_c_int) /= VTK_PBR) &
tests/test_native_enum_values.f90:342: if (property_value(4_c_int) /= VTK_POINTS) &
tests/test_native_enum_values.f90:344: if (property_value(5_c_int) /= VTK_WIREFRAME) &
tests/test_native_enum_values.f90:346: if (property_value(6_c_int) /= VTK_SURFACE) &
tests/test_native_enum_values.f90:348: if (property_value(7_c_int) /= Point2DShapeType_Round) &
tests/test_native_enum_values.f90:350: if (property_value(8_c_int) /= Point2DShapeType_Square) &
tests/test_native_enum_values.f90:352: if (property_value(9_c_int) /= LineJoinType_RoundCapRoundJoin) &
tests/test_native_enum_values.f90:354: if (property_value(10_c_int) /= LineJoinType_MiterJoin) &
tests/test_native_enum_values.f90:356: if (property_value(11_c_int) /= LineJoinType_NoJoin) &
tests/test_reference_ownership.f90:2: use iso_c_binding, only: c_double, c_long_long
tests/test_reference_ownership.f90:10: point_id = first%InsertNextPoint([1.0_c_double, 2.0_c_double, 3.0_c_double])
tests/test_reflection_active.f90:9: use iso_c_binding, only: c_ptr, c_int
tests/test_reflection_active.f90:13: integer(c_int) function activate(p) bind(C, name="ref05b_activate")
tests/test_reflection_active.f90:14: import c_ptr, c_int
tests/test_vti_roundtrip.f90:3: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
tests/test_vti_roundtrip.f90:10: integer(c_int) function forvtk_vti_roundtrip_compare(a, b, tolerance) &
tests/test_vti_roundtrip.f90:12: import :: c_ptr, c_int, c_double
tests/test_vti_roundtrip.f90:14: real(c_double), value :: tolerance
tests/test_vti_roundtrip.f90:16: integer(c_int) function forvtk_vti_roundtrip_negative_probe(a, b, tolerance) &
tests/test_vti_roundtrip.f90:18: import :: c_ptr, c_int, c_double
tests/test_vti_roundtrip.f90:20: real(c_double), value :: tolerance
tests/test_vti_roundtrip.f90:44: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vti_roundtrip.f90:50: integer(c_int) :: negative_status
tests/test_vti_roundtrip.f90:54: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vtm_roundtrip.f90:4: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double, c_char, c_null_char
tests/test_vtm_roundtrip.f90:11: integer(c_int) function forvtk_vtm_create_fixture(filename) &
tests/test_vtm_roundtrip.f90:13: import :: c_int, c_char
tests/test_vtm_roundtrip.f90:17: integer(c_int) function forvtk_vtm_roundtrip_compare(a, b, tolerance) &
tests/test_vtm_roundtrip.f90:19: import :: c_ptr, c_int, c_double
tests/test_vtm_roundtrip.f90:21: real(c_double), value :: tolerance
tests/test_vtm_roundtrip.f90:23: integer(c_int) function forvtk_vtm_roundtrip_negative_probe(a, b, tolerance) &
tests/test_vtm_roundtrip.f90:25: import :: c_ptr, c_int, c_double
tests/test_vtm_roundtrip.f90:27: real(c_double), value :: tolerance
tests/test_vtm_roundtrip.f90:36: integer(c_int) :: status
tests/test_vtm_roundtrip.f90:56: original%GetInternalHandle(), restored%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vtm_roundtrip.f90:62: integer(c_int) :: negative_status
tests/test_vtm_roundtrip.f90:66: original%GetInternalHandle(), restored%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vtp_roundtrip.f90:4: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
tests/test_vtp_roundtrip.f90:11: integer(c_int) function forvtk_vtp_roundtrip_compare(a, b, tolerance) &
tests/test_vtp_roundtrip.f90:13: import :: c_ptr, c_int, c_double
tests/test_vtp_roundtrip.f90:15: real(c_double), value :: tolerance
tests/test_vtp_roundtrip.f90:17: integer(c_int) function forvtk_vtp_roundtrip_negative_probe(a, b, tolerance) &
tests/test_vtp_roundtrip.f90:19: import :: c_ptr, c_int, c_double
tests/test_vtp_roundtrip.f90:21: real(c_double), value :: tolerance
tests/test_vtp_roundtrip.f90:45: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vtp_roundtrip.f90:51: integer(c_int) :: negative_status
tests/test_vtp_roundtrip.f90:55: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vtr_roundtrip.f90:3: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
tests/test_vtr_roundtrip.f90:10: integer(c_int) function forvtk_vtr_roundtrip_compare(a, b, tolerance) &
tests/test_vtr_roundtrip.f90:12: import :: c_ptr, c_int, c_double
tests/test_vtr_roundtrip.f90:14: real(c_double), value :: tolerance
tests/test_vtr_roundtrip.f90:16: integer(c_int) function forvtk_vtr_roundtrip_negative_probe(a, b, tolerance) &
tests/test_vtr_roundtrip.f90:18: import :: c_ptr, c_int, c_double
tests/test_vtr_roundtrip.f90:20: real(c_double), value :: tolerance
tests/test_vtr_roundtrip.f90:44: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vtr_roundtrip.f90:50: integer(c_int) :: negative_status
tests/test_vtr_roundtrip.f90:54: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vts_roundtrip.f90:3: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
tests/test_vts_roundtrip.f90:10: integer(c_int) function forvtk_vts_roundtrip_compare(a, b, tolerance) &
tests/test_vts_roundtrip.f90:12: import :: c_ptr, c_int, c_double
tests/test_vts_roundtrip.f90:14: real(c_double), value :: tolerance
tests/test_vts_roundtrip.f90:16: integer(c_int) function forvtk_vts_roundtrip_negative_probe(a, b, tolerance) &
tests/test_vts_roundtrip.f90:18: import :: c_ptr, c_int, c_double
tests/test_vts_roundtrip.f90:20: real(c_double), value :: tolerance
tests/test_vts_roundtrip.f90:44: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vts_roundtrip.f90:50: integer(c_int) :: negative_status
tests/test_vts_roundtrip.f90:54: source%GetInternalHandle(), result%GetInternalHandle(), 1.0e-10_c_double)
tests/test_vtu_roundtrip.f90:4: use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
tests/test_vtu_roundtrip.f90:11: integer(c_int) function forvtk_vtu_roundtrip_compare(a, b, tolerance) &
tests/test_vtu_roundtrip.f90:13: import :: c_ptr, c_int, c_double
tests/test_vtu_roundtrip.f90:15: real(c_double), value :: tolerance
tests/test_vtu_roundtrip.f90:17: integer(c_int) function forvtk_vtu_roundtrip_negative_probe(a, b, tolerance) &
tests/test_vtu_roundtrip.f90:19: import :: c_ptr, c_int, c_double
tests/test_vtu_roundtrip.f90:21: real(c_double), value :: tolerance
tests/test_vtu_roundtrip.f90:32: real(c_double), parameter :: tolerance = 1.0e-10_c_double
tests/test_vtu_roundtrip.f90:52: integer(c_int) :: negative_status
```
