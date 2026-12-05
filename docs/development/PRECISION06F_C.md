# PRECISION-06F-C — String array and parallel XML writers

Public vtkStringArray value indices/counts use id; component count uses ip.
Five parallel XML writers use ip for SetNumberOfPieces and Write status.
Explicit conversions preserve the existing C ABI. No C++ or build-list changes.
The string buffer capacity remains unchanged. Current supported kinds are rp=real64,
ip=int32, id=int64; alternative configurations are not validated.

Validation: six changed modules compiled with GNU Fortran against existing module
files; lexical audit 247 files, 1719 occurrences, zero new/removed against updated
baseline (20 fewer occurrences than previous baseline). Windows regression pending.
This targeted review is not exhaustive semantic certification. Private native
coordinate helper arguments and C interfaces are intentionally unchanged.
