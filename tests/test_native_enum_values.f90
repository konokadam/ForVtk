program test_native_enum_values
    use iso_c_binding, only: c_int
    use vtkType_m
    use vtkCellType_m
    use vtkDataObject_m
    use vtkDataSetAttributes_m
    use vtkMapper_m
    use vtkProperty_m, only: &
        VTK_FLAT, &
        VTK_GOURAUD, &
        VTK_PHONG, &
        VTK_PBR, &
        VTK_POINTS, &
        VTK_WIREFRAME, &
        VTK_SURFACE, &
        Point2DShapeType_Round, &
        Point2DShapeType_Square, &
        LineJoinType_RoundCapRoundJoin, &
        LineJoinType_MiterJoin, &
        LineJoinType_NoJoin
    implicit none

    interface
        function native_value(index) bind(C, name="forvtk_test_native_enum_value") result(value)
            import c_int
            integer(c_int), value :: index
            integer(c_int) :: value
        end function native_value
        function attribute_value(index) bind(C, name="forvtk_test_attribute_enum_value") result(value)
            import c_int
            integer(c_int), value :: index
            integer(c_int) :: value
        end function attribute_value
        function mapper_value(index) bind(C, name="forvtk_test_mapper_enum_value") result(value)
            import c_int
            integer(c_int), value :: index
            integer(c_int) :: value
        end function mapper_value
        function property_value(index) bind(C, name="forvtk_test_property_enum_value") result(value)
            import c_int
            integer(c_int), value :: index
            integer(c_int) :: value
        end function property_value
    end interface

    if (native_value(0_c_int) /= VTK_VOID) error stop "VTK_VOID"
    if (native_value(1_c_int) /= VTK_BIT) error stop "VTK_BIT"
    if (native_value(2_c_int) /= VTK_CHAR) error stop "VTK_CHAR"
    if (native_value(3_c_int) /= VTK_SIGNED_CHAR) error stop "VTK_SIGNED_CHAR"
    if (native_value(4_c_int) /= VTK_UNSIGNED_CHAR) error stop "VTK_UNSIGNED_CHAR"
    if (native_value(5_c_int) /= VTK_SHORT) error stop "VTK_SHORT"
    if (native_value(6_c_int) /= VTK_UNSIGNED_SHORT) error stop "VTK_UNSIGNED_SHORT"
    if (native_value(7_c_int) /= VTK_INT) error stop "VTK_INT"
    if (native_value(8_c_int) /= VTK_UNSIGNED_INT) error stop "VTK_UNSIGNED_INT"
    if (native_value(9_c_int) /= VTK_LONG) error stop "VTK_LONG"
    if (native_value(10_c_int) /= VTK_UNSIGNED_LONG) error stop "VTK_UNSIGNED_LONG"
    if (native_value(11_c_int) /= VTK_FLOAT) error stop "VTK_FLOAT"
    if (native_value(12_c_int) /= VTK_DOUBLE) error stop "VTK_DOUBLE"
    if (native_value(13_c_int) /= VTK_ID_TYPE) error stop "VTK_ID_TYPE"
    if (native_value(14_c_int) /= VTK_STRING) error stop "VTK_STRING"
    if (native_value(15_c_int) /= VTK_OPAQUE) error stop "VTK_OPAQUE"
    if (native_value(16_c_int) /= VTK_LONG_LONG) error stop "VTK_LONG_LONG"
    if (native_value(17_c_int) /= VTK_UNSIGNED_LONG_LONG) error stop "VTK_UNSIGNED_LONG_LONG"
    if (native_value(18_c_int) /= VTK_VARIANT) error stop "VTK_VARIANT"
    if (native_value(19_c_int) /= VTK_OBJECT) error stop "VTK_OBJECT"
    if (native_value(20_c_int) /= VTK_ABSTRACT_ARRAY) error stop "VTK_ABSTRACT_ARRAY"
    if (native_value(21_c_int) /= VTK_DATA_ARRAY) error stop "VTK_DATA_ARRAY"
    if (native_value(22_c_int) /= VTK_STRING_ARRAY) error stop "VTK_STRING_ARRAY"
    if (native_value(23_c_int) /= VTK_VARIANT_ARRAY) error stop "VTK_VARIANT_ARRAY"
    if (native_value(24_c_int) /= VTK_BIT_ARRAY) error stop "VTK_BIT_ARRAY"
    if (native_value(25_c_int) /= VTK_AOS_DATA_ARRAY) error stop "VTK_AOS_DATA_ARRAY"
    if (native_value(26_c_int) /= VTK_SOA_DATA_ARRAY) error stop "VTK_SOA_DATA_ARRAY"
    if (native_value(27_c_int) /= VTK_SCALED_SOA_DATA_ARRAY) error stop "VTK_SCALED_SOA_DATA_ARRAY"
    if (native_value(28_c_int) /= VTKM_DATA_ARRAY) error stop "VTKM_DATA_ARRAY"
    if (native_value(29_c_int) /= VTK_PERIODIC_DATA_ARRAY) error stop "VTK_PERIODIC_DATA_ARRAY"
    if (native_value(30_c_int) /= VTK_IMPLICIT_ARRAY) error stop "VTK_IMPLICIT_ARRAY"
    if (native_value(31_c_int) /= VTK_AFFINE_ARRAY) error stop "VTK_AFFINE_ARRAY"
    if (native_value(32_c_int) /= VTK_COMPOSITE_ARRAY) error stop "VTK_COMPOSITE_ARRAY"
    if (native_value(33_c_int) /= VTK_CONSTANT_ARRAY) error stop "VTK_CONSTANT_ARRAY"
    if (native_value(34_c_int) /= VTK_INDEXED_ARRAY) error stop "VTK_INDEXED_ARRAY"
    if (native_value(35_c_int) /= VTK_STD_FUNCTION_ARRAY) error stop "VTK_STD_FUNCTION_ARRAY"
    if (native_value(36_c_int) /= VTK_STRIDED_ARRAY) error stop "VTK_STRIDED_ARRAY"
    if (native_value(37_c_int) /= VTK_STRUCTURED_POINT_ARRAY) error stop "VTK_STRUCTURED_POINT_ARRAY"
    if (native_value(38_c_int) /= VTK_NUM_ARRAY_TYPES) error stop "VTK_NUM_ARRAY_TYPES"
    if (native_value(39_c_int) /= VTK_POLY_DATA) error stop "VTK_POLY_DATA"
    if (native_value(40_c_int) /= VTK_STRUCTURED_POINTS) error stop "VTK_STRUCTURED_POINTS"
    if (native_value(41_c_int) /= VTK_STRUCTURED_GRID) error stop "VTK_STRUCTURED_GRID"
    if (native_value(42_c_int) /= VTK_RECTILINEAR_GRID) error stop "VTK_RECTILINEAR_GRID"
    if (native_value(43_c_int) /= VTK_UNSTRUCTURED_GRID) error stop "VTK_UNSTRUCTURED_GRID"
    if (native_value(44_c_int) /= VTK_PIECEWISE_FUNCTION) error stop "VTK_PIECEWISE_FUNCTION"
    if (native_value(45_c_int) /= VTK_IMAGE_DATA) error stop "VTK_IMAGE_DATA"
    if (native_value(46_c_int) /= VTK_DATA_OBJECT) error stop "VTK_DATA_OBJECT"
    if (native_value(47_c_int) /= VTK_DATA_SET) error stop "VTK_DATA_SET"
    if (native_value(48_c_int) /= VTK_POINT_SET) error stop "VTK_POINT_SET"
    if (native_value(49_c_int) /= VTK_UNIFORM_GRID) error stop "VTK_UNIFORM_GRID"
    if (native_value(50_c_int) /= VTK_COMPOSITE_DATA_SET) error stop "VTK_COMPOSITE_DATA_SET"
    if (native_value(51_c_int) /= VTK_MULTIBLOCK_DATA_SET) error stop "VTK_MULTIBLOCK_DATA_SET"
    if (native_value(52_c_int) /= VTK_GENERIC_DATA_SET) error stop "VTK_GENERIC_DATA_SET"
    if (native_value(53_c_int) /= VTK_TABLE) error stop "VTK_TABLE"
    if (native_value(54_c_int) /= VTK_GRAPH) error stop "VTK_GRAPH"
    if (native_value(55_c_int) /= VTK_TREE) error stop "VTK_TREE"
    if (native_value(56_c_int) /= VTK_SELECTION) error stop "VTK_SELECTION"
    if (native_value(57_c_int) /= VTK_DIRECTED_GRAPH) error stop "VTK_DIRECTED_GRAPH"
    if (native_value(58_c_int) /= VTK_UNDIRECTED_GRAPH) error stop "VTK_UNDIRECTED_GRAPH"
    if (native_value(59_c_int) /= VTK_MULTIPIECE_DATA_SET) error stop "VTK_MULTIPIECE_DATA_SET"
    if (native_value(60_c_int) /= VTK_DIRECTED_ACYCLIC_GRAPH) error stop "VTK_DIRECTED_ACYCLIC_GRAPH"
    if (native_value(61_c_int) /= VTK_ARRAY_DATA) error stop "VTK_ARRAY_DATA"
    if (native_value(62_c_int) /= VTK_REEB_GRAPH) error stop "VTK_REEB_GRAPH"
    if (native_value(63_c_int) /= VTK_UNIFORM_GRID_AMR) error stop "VTK_UNIFORM_GRID_AMR"
    if (native_value(64_c_int) /= VTK_NON_OVERLAPPING_AMR) error stop "VTK_NON_OVERLAPPING_AMR"
    if (native_value(65_c_int) /= VTK_OVERLAPPING_AMR) error stop "VTK_OVERLAPPING_AMR"
    if (native_value(66_c_int) /= VTK_HYPER_TREE_GRID) error stop "VTK_HYPER_TREE_GRID"
    if (native_value(67_c_int) /= VTK_MOLECULE) error stop "VTK_MOLECULE"
    if (native_value(68_c_int) /= VTK_PATH) error stop "VTK_PATH"
    if (native_value(69_c_int) /= VTK_UNSTRUCTURED_GRID_BASE) error stop "VTK_UNSTRUCTURED_GRID_BASE"
    if (native_value(70_c_int) /= VTK_PARTITIONED_DATA_SET) error stop "VTK_PARTITIONED_DATA_SET"
    if (native_value(71_c_int) /= VTK_PARTITIONED_DATA_SET_COLLECTION) error stop "VTK_PARTITIONED_DATA_SET_COLLECTION"
    if (native_value(72_c_int) /= VTK_UNIFORM_HYPER_TREE_GRID) error stop "VTK_UNIFORM_HYPER_TREE_GRID"
    if (native_value(73_c_int) /= VTK_EXPLICIT_STRUCTURED_GRID) error stop "VTK_EXPLICIT_STRUCTURED_GRID"
    if (native_value(74_c_int) /= VTK_DATA_OBJECT_TREE) error stop "VTK_DATA_OBJECT_TREE"
    if (native_value(75_c_int) /= VTK_ABSTRACT_ELECTRONIC_DATA) error stop "VTK_ABSTRACT_ELECTRONIC_DATA"
    if (native_value(76_c_int) /= VTK_OPEN_QUBE_ELECTRONIC_DATA) error stop "VTK_OPEN_QUBE_ELECTRONIC_DATA"
    if (native_value(77_c_int) /= VTK_ANNOTATION) error stop "VTK_ANNOTATION"
    if (native_value(78_c_int) /= VTK_ANNOTATION_LAYERS) error stop "VTK_ANNOTATION_LAYERS"
    if (native_value(79_c_int) /= VTK_BSP_CUTS) error stop "VTK_BSP_CUTS"
    if (native_value(80_c_int) /= VTK_GEO_JSON_FEATURE) error stop "VTK_GEO_JSON_FEATURE"
    if (native_value(81_c_int) /= VTK_IMAGE_STENCIL_DATA) error stop "VTK_IMAGE_STENCIL_DATA"
    if (native_value(82_c_int) /= VTK_CELL_GRID) error stop "VTK_CELL_GRID"
    if (native_value(83_c_int) /= VTK_AMR_DATA_OBJECT) error stop "VTK_AMR_DATA_OBJECT"
    if (native_value(84_c_int) /= VTK_CARTESIAN_GRID) error stop "VTK_CARTESIAN_GRID"
    if (native_value(85_c_int) /= VTK_STATISTICAL_MODEL) error stop "VTK_STATISTICAL_MODEL"
    if (native_value(86_c_int) /= VTK_EMPTY_CELL) error stop "VTK_EMPTY_CELL"
    if (native_value(87_c_int) /= VTK_VERTEX) error stop "VTK_VERTEX"
    if (native_value(88_c_int) /= VTK_POLY_VERTEX) error stop "VTK_POLY_VERTEX"
    if (native_value(89_c_int) /= VTK_LINE) error stop "VTK_LINE"
    if (native_value(90_c_int) /= VTK_POLY_LINE) error stop "VTK_POLY_LINE"
    if (native_value(91_c_int) /= VTK_TRIANGLE) error stop "VTK_TRIANGLE"
    if (native_value(92_c_int) /= VTK_TRIANGLE_STRIP) error stop "VTK_TRIANGLE_STRIP"
    if (native_value(93_c_int) /= VTK_POLYGON) error stop "VTK_POLYGON"
    if (native_value(94_c_int) /= VTK_PIXEL) error stop "VTK_PIXEL"
    if (native_value(95_c_int) /= VTK_QUAD) error stop "VTK_QUAD"
    if (native_value(96_c_int) /= VTK_TETRA) error stop "VTK_TETRA"
    if (native_value(97_c_int) /= VTK_VOXEL) error stop "VTK_VOXEL"
    if (native_value(98_c_int) /= VTK_HEXAHEDRON) error stop "VTK_HEXAHEDRON"
    if (native_value(99_c_int) /= VTK_WEDGE) error stop "VTK_WEDGE"
    if (native_value(100_c_int) /= VTK_PYRAMID) error stop "VTK_PYRAMID"
    if (native_value(101_c_int) /= VTK_PENTAGONAL_PRISM) error stop "VTK_PENTAGONAL_PRISM"
    if (native_value(102_c_int) /= VTK_HEXAGONAL_PRISM) error stop "VTK_HEXAGONAL_PRISM"
    if (native_value(103_c_int) /= VTK_QUADRATIC_EDGE) error stop "VTK_QUADRATIC_EDGE"
    if (native_value(104_c_int) /= VTK_QUADRATIC_TRIANGLE) error stop "VTK_QUADRATIC_TRIANGLE"
    if (native_value(105_c_int) /= VTK_QUADRATIC_QUAD) error stop "VTK_QUADRATIC_QUAD"
    if (native_value(106_c_int) /= VTK_QUADRATIC_POLYGON) error stop "VTK_QUADRATIC_POLYGON"
    if (native_value(107_c_int) /= VTK_QUADRATIC_TETRA) error stop "VTK_QUADRATIC_TETRA"
    if (native_value(108_c_int) /= VTK_QUADRATIC_HEXAHEDRON) error stop "VTK_QUADRATIC_HEXAHEDRON"
    if (native_value(109_c_int) /= VTK_QUADRATIC_WEDGE) error stop "VTK_QUADRATIC_WEDGE"
    if (native_value(110_c_int) /= VTK_QUADRATIC_PYRAMID) error stop "VTK_QUADRATIC_PYRAMID"
    if (native_value(111_c_int) /= VTK_BIQUADRATIC_QUAD) error stop "VTK_BIQUADRATIC_QUAD"
    if (native_value(112_c_int) /= VTK_TRIQUADRATIC_HEXAHEDRON) error stop "VTK_TRIQUADRATIC_HEXAHEDRON"
    if (native_value(113_c_int) /= VTK_TRIQUADRATIC_PYRAMID) error stop "VTK_TRIQUADRATIC_PYRAMID"
    if (native_value(114_c_int) /= VTK_QUADRATIC_LINEAR_QUAD) error stop "VTK_QUADRATIC_LINEAR_QUAD"
    if (native_value(115_c_int) /= VTK_QUADRATIC_LINEAR_WEDGE) error stop "VTK_QUADRATIC_LINEAR_WEDGE"
    if (native_value(116_c_int) /= VTK_BIQUADRATIC_QUADRATIC_WEDGE) error stop "VTK_BIQUADRATIC_QUADRATIC_WEDGE"
    if (native_value(117_c_int) /= VTK_BIQUADRATIC_QUADRATIC_HEXAHEDRON) error stop "VTK_BIQUADRATIC_QUADRATIC_HEXAHEDRON"
    if (native_value(118_c_int) /= VTK_BIQUADRATIC_TRIANGLE) error stop "VTK_BIQUADRATIC_TRIANGLE"
    if (native_value(119_c_int) /= VTK_CUBIC_LINE) error stop "VTK_CUBIC_LINE"
    if (native_value(120_c_int) /= VTK_CONVEX_POINT_SET) error stop "VTK_CONVEX_POINT_SET"
    if (native_value(121_c_int) /= VTK_POLYHEDRON) error stop "VTK_POLYHEDRON"
    if (native_value(122_c_int) /= VTK_PARAMETRIC_CURVE) error stop "VTK_PARAMETRIC_CURVE"
    if (native_value(123_c_int) /= VTK_PARAMETRIC_SURFACE) error stop "VTK_PARAMETRIC_SURFACE"
    if (native_value(124_c_int) /= VTK_PARAMETRIC_TRI_SURFACE) error stop "VTK_PARAMETRIC_TRI_SURFACE"
    if (native_value(125_c_int) /= VTK_PARAMETRIC_QUAD_SURFACE) error stop "VTK_PARAMETRIC_QUAD_SURFACE"
    if (native_value(126_c_int) /= VTK_PARAMETRIC_TETRA_REGION) error stop "VTK_PARAMETRIC_TETRA_REGION"
    if (native_value(127_c_int) /= VTK_PARAMETRIC_HEX_REGION) error stop "VTK_PARAMETRIC_HEX_REGION"
    if (native_value(128_c_int) /= VTK_HIGHER_ORDER_EDGE) error stop "VTK_HIGHER_ORDER_EDGE"
    if (native_value(129_c_int) /= VTK_HIGHER_ORDER_CURVE) error stop "VTK_HIGHER_ORDER_CURVE"
    if (native_value(130_c_int) /= VTK_HIGHER_ORDER_TRIANGLE) error stop "VTK_HIGHER_ORDER_TRIANGLE"
    if (native_value(131_c_int) /= VTK_HIGHER_ORDER_QUAD) error stop "VTK_HIGHER_ORDER_QUAD"
    if (native_value(132_c_int) /= VTK_HIGHER_ORDER_QUADRILATERAL) error stop "VTK_HIGHER_ORDER_QUADRILATERAL"
    if (native_value(133_c_int) /= VTK_HIGHER_ORDER_POLYGON) error stop "VTK_HIGHER_ORDER_POLYGON"
    if (native_value(134_c_int) /= VTK_HIGHER_ORDER_TETRAHEDRON) error stop "VTK_HIGHER_ORDER_TETRAHEDRON"
    if (native_value(135_c_int) /= VTK_HIGHER_ORDER_WEDGE) error stop "VTK_HIGHER_ORDER_WEDGE"
    if (native_value(136_c_int) /= VTK_HIGHER_ORDER_PYRAMID) error stop "VTK_HIGHER_ORDER_PYRAMID"
    if (native_value(137_c_int) /= VTK_HIGHER_ORDER_HEXAHEDRON) error stop "VTK_HIGHER_ORDER_HEXAHEDRON"
    if (native_value(138_c_int) /= VTK_LAGRANGE_CURVE) error stop "VTK_LAGRANGE_CURVE"
    if (native_value(139_c_int) /= VTK_LAGRANGE_TRIANGLE) error stop "VTK_LAGRANGE_TRIANGLE"
    if (native_value(140_c_int) /= VTK_LAGRANGE_QUADRILATERAL) error stop "VTK_LAGRANGE_QUADRILATERAL"
    if (native_value(141_c_int) /= VTK_LAGRANGE_TETRAHEDRON) error stop "VTK_LAGRANGE_TETRAHEDRON"
    if (native_value(142_c_int) /= VTK_LAGRANGE_HEXAHEDRON) error stop "VTK_LAGRANGE_HEXAHEDRON"
    if (native_value(143_c_int) /= VTK_LAGRANGE_WEDGE) error stop "VTK_LAGRANGE_WEDGE"
    if (native_value(144_c_int) /= VTK_LAGRANGE_PYRAMID) error stop "VTK_LAGRANGE_PYRAMID"
    if (native_value(145_c_int) /= VTK_BEZIER_CURVE) error stop "VTK_BEZIER_CURVE"
    if (native_value(146_c_int) /= VTK_BEZIER_TRIANGLE) error stop "VTK_BEZIER_TRIANGLE"
    if (native_value(147_c_int) /= VTK_BEZIER_QUADRILATERAL) error stop "VTK_BEZIER_QUADRILATERAL"
    if (native_value(148_c_int) /= VTK_BEZIER_TETRAHEDRON) error stop "VTK_BEZIER_TETRAHEDRON"
    if (native_value(149_c_int) /= VTK_BEZIER_HEXAHEDRON) error stop "VTK_BEZIER_HEXAHEDRON"
    if (native_value(150_c_int) /= VTK_BEZIER_WEDGE) error stop "VTK_BEZIER_WEDGE"
    if (native_value(151_c_int) /= VTK_BEZIER_PYRAMID) error stop "VTK_BEZIER_PYRAMID"
    if (native_value(152_c_int) /= VTK_NUMBER_OF_CELL_TYPES) error stop "VTK_NUMBER_OF_CELL_TYPES"

    if (attribute_value(0_c_int) /= FIELD_ASSOCIATION_POINTS) &
        error stop "vtkDataObject::FIELD_ASSOCIATION_POINTS"
    if (attribute_value(1_c_int) /= FIELD_ASSOCIATION_CELLS) &
        error stop "vtkDataObject::FIELD_ASSOCIATION_CELLS"
    if (attribute_value(2_c_int) /= FIELD_ASSOCIATION_NONE) &
        error stop "vtkDataObject::FIELD_ASSOCIATION_NONE"
    if (attribute_value(3_c_int) /= FIELD_ASSOCIATION_POINTS_THEN_CELLS) &
        error stop "vtkDataObject::FIELD_ASSOCIATION_POINTS_THEN_CELLS"
    if (attribute_value(4_c_int) /= FIELD_ASSOCIATION_VERTICES) &
        error stop "vtkDataObject::FIELD_ASSOCIATION_VERTICES"
    if (attribute_value(5_c_int) /= FIELD_ASSOCIATION_EDGES) &
        error stop "vtkDataObject::FIELD_ASSOCIATION_EDGES"
    if (attribute_value(6_c_int) /= FIELD_ASSOCIATION_ROWS) &
        error stop "vtkDataObject::FIELD_ASSOCIATION_ROWS"
    if (attribute_value(7_c_int) /= NUMBER_OF_ASSOCIATIONS) &
        error stop "vtkDataObject::NUMBER_OF_ASSOCIATIONS"
    if (attribute_value(8_c_int) /= POINT) &
        error stop "vtkDataObject::POINT"
    if (attribute_value(9_c_int) /= CELL) &
        error stop "vtkDataObject::CELL"
    if (attribute_value(10_c_int) /= FIELD) &
        error stop "vtkDataObject::FIELD"
    if (attribute_value(11_c_int) /= POINT_THEN_CELL) &
        error stop "vtkDataObject::POINT_THEN_CELL"
    if (attribute_value(12_c_int) /= VERTEX) &
        error stop "vtkDataObject::VERTEX"
    if (attribute_value(13_c_int) /= EDGE) &
        error stop "vtkDataObject::EDGE"
    if (attribute_value(14_c_int) /= ROW) &
        error stop "vtkDataObject::ROW"
    if (attribute_value(15_c_int) /= NUMBER_OF_ATTRIBUTE_TYPES) &
        error stop "vtkDataObject::NUMBER_OF_ATTRIBUTE_TYPES"
    if (attribute_value(16_c_int) /= FIELD_OPERATION_PRESERVED) &
        error stop "vtkDataObject::FIELD_OPERATION_PRESERVED"
    if (attribute_value(17_c_int) /= FIELD_OPERATION_REINTERPOLATED) &
        error stop "vtkDataObject::FIELD_OPERATION_REINTERPOLATED"
    if (attribute_value(18_c_int) /= FIELD_OPERATION_MODIFIED) &
        error stop "vtkDataObject::FIELD_OPERATION_MODIFIED"
    if (attribute_value(19_c_int) /= FIELD_OPERATION_REMOVED) &
        error stop "vtkDataObject::FIELD_OPERATION_REMOVED"
    if (attribute_value(20_c_int) /= SCALARS) &
        error stop "vtkDataSetAttributes::SCALARS"
    if (attribute_value(21_c_int) /= VECTORS) &
        error stop "vtkDataSetAttributes::VECTORS"
    if (attribute_value(22_c_int) /= NORMALS) &
        error stop "vtkDataSetAttributes::NORMALS"
    if (attribute_value(23_c_int) /= TCOORDS) &
        error stop "vtkDataSetAttributes::TCOORDS"
    if (attribute_value(24_c_int) /= TENSORS) &
        error stop "vtkDataSetAttributes::TENSORS"
    if (attribute_value(25_c_int) /= GLOBALIDS) &
        error stop "vtkDataSetAttributes::GLOBALIDS"
    if (attribute_value(26_c_int) /= PEDIGREEIDS) &
        error stop "vtkDataSetAttributes::PEDIGREEIDS"
    if (attribute_value(27_c_int) /= EDGEFLAG) &
        error stop "vtkDataSetAttributes::EDGEFLAG"
    if (attribute_value(28_c_int) /= TANGENTS) &
        error stop "vtkDataSetAttributes::TANGENTS"
    if (attribute_value(29_c_int) /= RATIONALWEIGHTS) &
        error stop "vtkDataSetAttributes::RATIONALWEIGHTS"
    if (attribute_value(30_c_int) /= HIGHERORDERDEGREES) &
        error stop "vtkDataSetAttributes::HIGHERORDERDEGREES"
    if (attribute_value(31_c_int) /= PROCESSIDS) &
        error stop "vtkDataSetAttributes::PROCESSIDS"
    if (attribute_value(32_c_int) /= NUM_ATTRIBUTES) &
        error stop "vtkDataSetAttributes::NUM_ATTRIBUTES"
    if (attribute_value(33_c_int) /= MAX) &
        error stop "vtkDataSetAttributes::MAX"
    if (attribute_value(34_c_int) /= EXACT) &
        error stop "vtkDataSetAttributes::EXACT"
    if (attribute_value(35_c_int) /= NOLIMIT) &
        error stop "vtkDataSetAttributes::NOLIMIT"
    if (attribute_value(36_c_int) /= DUPLICATECELL) &
        error stop "vtkDataSetAttributes::DUPLICATECELL"
    if (attribute_value(37_c_int) /= HIGHCONNECTIVITYCELL) &
        error stop "vtkDataSetAttributes::HIGHCONNECTIVITYCELL"
    if (attribute_value(38_c_int) /= LOWCONNECTIVITYCELL) &
        error stop "vtkDataSetAttributes::LOWCONNECTIVITYCELL"
    if (attribute_value(39_c_int) /= REFINEDCELL) &
        error stop "vtkDataSetAttributes::REFINEDCELL"
    if (attribute_value(40_c_int) /= EXTERIORCELL) &
        error stop "vtkDataSetAttributes::EXTERIORCELL"
    if (attribute_value(41_c_int) /= HIDDENCELL) &
        error stop "vtkDataSetAttributes::HIDDENCELL"
    if (attribute_value(42_c_int) /= DUPLICATEPOINT) &
        error stop "vtkDataSetAttributes::DUPLICATEPOINT"
    if (attribute_value(43_c_int) /= HIDDENPOINT) &
        error stop "vtkDataSetAttributes::HIDDENPOINT"
    if (attribute_value(44_c_int) /= COPYTUPLE) &
        error stop "vtkDataSetAttributes::COPYTUPLE"
    if (attribute_value(45_c_int) /= INTERPOLATE) &
        error stop "vtkDataSetAttributes::INTERPOLATE"
    if (attribute_value(46_c_int) /= PASSDATA) &
        error stop "vtkDataSetAttributes::PASSDATA"
    if (attribute_value(47_c_int) /= ALLCOPY) &
        error stop "vtkDataSetAttributes::ALLCOPY"

    if (mapper_value(0_c_int) /= VTK_RESOLVE_OFF) &
        error stop "VTK_RESOLVE_OFF"
    if (mapper_value(1_c_int) /= VTK_RESOLVE_POLYGON_OFFSET) &
        error stop "VTK_RESOLVE_POLYGON_OFFSET"
    if (mapper_value(2_c_int) /= VTK_RESOLVE_SHIFT_ZBUFFER) &
        error stop "VTK_RESOLVE_SHIFT_ZBUFFER"
    if (mapper_value(3_c_int) /= VTK_GET_ARRAY_BY_ID) &
        error stop "VTK_GET_ARRAY_BY_ID"
    if (mapper_value(4_c_int) /= VTK_GET_ARRAY_BY_NAME) &
        error stop "VTK_GET_ARRAY_BY_NAME"
    if (mapper_value(5_c_int) /= VTK_MATERIALMODE_DEFAULT) &
        error stop "VTK_MATERIALMODE_DEFAULT"
    if (mapper_value(6_c_int) /= VTK_MATERIALMODE_AMBIENT) &
        error stop "VTK_MATERIALMODE_AMBIENT"
    if (mapper_value(7_c_int) /= VTK_MATERIALMODE_DIFFUSE) &
        error stop "VTK_MATERIALMODE_DIFFUSE"
    if (mapper_value(8_c_int) /= VTK_MATERIALMODE_AMBIENT_AND_DIFFUSE) &
        error stop "VTK_MATERIALMODE_AMBIENT_AND_DIFFUSE"
    if (mapper_value(9_c_int) /= VTK_SCALAR_MODE_DEFAULT) &
        error stop "VTK_SCALAR_MODE_DEFAULT"
    if (mapper_value(10_c_int) /= VTK_SCALAR_MODE_USE_POINT_DATA) &
        error stop "VTK_SCALAR_MODE_USE_POINT_DATA"
    if (mapper_value(11_c_int) /= VTK_SCALAR_MODE_USE_CELL_DATA) &
        error stop "VTK_SCALAR_MODE_USE_CELL_DATA"
    if (mapper_value(12_c_int) /= VTK_SCALAR_MODE_USE_POINT_FIELD_DATA) &
        error stop "VTK_SCALAR_MODE_USE_POINT_FIELD_DATA"
    if (mapper_value(13_c_int) /= VTK_SCALAR_MODE_USE_CELL_FIELD_DATA) &
        error stop "VTK_SCALAR_MODE_USE_CELL_FIELD_DATA"
    if (mapper_value(14_c_int) /= VTK_SCALAR_MODE_USE_FIELD_DATA) &
        error stop "VTK_SCALAR_MODE_USE_FIELD_DATA"
    if (mapper_value(15_c_int) /= VTK_COLOR_MODE_DEFAULT) &
        error stop "VTK_COLOR_MODE_DEFAULT"
    if (mapper_value(16_c_int) /= VTK_COLOR_MODE_MAP_SCALARS) &
        error stop "VTK_COLOR_MODE_MAP_SCALARS"
    if (mapper_value(17_c_int) /= VTK_COLOR_MODE_DIRECT_SCALARS) &
        error stop "VTK_COLOR_MODE_DIRECT_SCALARS"

    if (property_value(0_c_int) /= VTK_FLAT) &
        error stop "VTK_FLAT"
    if (property_value(1_c_int) /= VTK_GOURAUD) &
        error stop "VTK_GOURAUD"
    if (property_value(2_c_int) /= VTK_PHONG) &
        error stop "VTK_PHONG"
    if (property_value(3_c_int) /= VTK_PBR) &
        error stop "VTK_PBR"
    if (property_value(4_c_int) /= VTK_POINTS) &
        error stop "VTK_POINTS"
    if (property_value(5_c_int) /= VTK_WIREFRAME) &
        error stop "VTK_WIREFRAME"
    if (property_value(6_c_int) /= VTK_SURFACE) &
        error stop "VTK_SURFACE"
    if (property_value(7_c_int) /= Point2DShapeType_Round) &
        error stop "Point2DShapeType_Round"
    if (property_value(8_c_int) /= Point2DShapeType_Square) &
        error stop "Point2DShapeType_Square"
    if (property_value(9_c_int) /= LineJoinType_RoundCapRoundJoin) &
        error stop "LineJoinType_RoundCapRoundJoin"
    if (property_value(10_c_int) /= LineJoinType_MiterJoin) &
        error stop "LineJoinType_MiterJoin"
    if (property_value(11_c_int) /= LineJoinType_NoJoin) &
        error stop "LineJoinType_NoJoin"

    print *, "VTK_NATIVE_ENUM_VALUES_PASS"
end program test_native_enum_values
