module vtk_dataset_access_abi_m
 use iso_c_binding
 implicit none
 private
 public :: c_ds_np,c_ds_nc,c_ds_point,c_ds_scalar
 interface
  function c_ds_np(p) bind(c,name="fv_ld1_ds_np") result(n)
   import c_ptr,c_long_long
   type(c_ptr),value::p
   integer(c_long_long)::n
  end function
  function c_ds_nc(p) bind(c,name="fv_ld1_ds_nc") result(n)
   import c_ptr,c_long_long
   type(c_ptr),value::p
   integer(c_long_long)::n
  end function
  function c_ds_point(p,i,xyz) bind(c,name="fv_ld1_ds_point") result(ok)
   import c_ptr,c_long_long,c_double,c_int
   type(c_ptr),value::p
   integer(c_long_long),value::i
   real(c_double),intent(out)::xyz(3)
   integer(c_int)::ok
  end function
  function c_ds_scalar(p,association,name,i,value) bind(c,name="fv_ld1_ds_scalar") result(ok)
   import c_ptr,c_int,c_char,c_long_long,c_double
   type(c_ptr),value::p
   integer(c_int),value::association
   character(c_char),intent(in)::name(*)
   integer(c_long_long),value::i
   real(c_double),intent(out)::value
   integer(c_int)::ok
  end function
 end interface
end module
