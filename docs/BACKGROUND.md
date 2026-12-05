# Background / Arka plan

EN: Configure solid and gradient backgrounds through `vtkRenderer`. RGB components are in the range 0–1. Background2 supplies the second gradient color; gradient mode controls its direction or shape. Alpha and dithering can be configured separately.

TR: Düz ve gradyan arka planları `vtkRenderer` ile ayarlayın. RGB bileşenleri 0–1 aralığındadır. Background2 ikinci gradyan rengini, gradyan modu yönü veya biçimi belirler. Alfa ve dithering bağımsız ayarlanabilir.

```fortran
call renderer%SetBackground(0.1_rp, 0.2_rp, 0.3_rp)
call renderer%SetBackground2(0.5_rp, 0.6_rp, 0.7_rp)
call renderer%GradientBackgroundOn()
```

[Example / Örnek](../examples/example_background.f90) · [API](CLASS_METHOD_MATRIX_TR_EN.md)
