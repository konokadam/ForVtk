# PRECISION-06F-B

Six existing optional convenience modules now expose integer(ip) options and integer(id) point/cell counts. Native C interfaces remain unchanged. Native output temporaries are initialized and explicitly converted to the public kinds. No new procedural API is introduced.

The six modules and their structured-format dependency compiled with GNU Fortran against the existing module set. They are not in the main CMake/GNU source lists; native linking and runtime behavior were not verified. No build-list expansion is made in this patch.

The lexical precision baseline is refreshed for the changed native temporary declarations and initializers. This is not semantic certification. Windows regression tests remain pending.
