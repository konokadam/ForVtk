# PRECISION-03D — Public integer and enum normalization

Normalize public default integer declarations to integer(ip) in contour, lookup table, scalar bar, render window, dataset mapper and clipping/threshold array-selection methods. Normalize public enum constants in vtkType, vtkMapper, vtkDataObject and vtkDataSetAttributes without changing their values. C interfaces remain unchanged. Existing 32-bit bridge limits remain unchanged, including lookup table indices.

GNU module compilation passed with refreshed dataset and structured dependencies. Windows regression pending. Remaining integer declarations in multiblock, point/cell data, extraction and EnSight helpers require separate semantic review; this patch is not a complete integer audit.
