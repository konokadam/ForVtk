# Background

TR: Arka plan rengi, ikinci renk, gradyan, alfa ve dithering ayarları vtkRenderer üzerinden yapılır.

EN: Background color, second color, gradient, alpha and dithering are configured through vtkRenderer.

[Example / Örnek](../examples/example_background.f90) · [Validation / Doğrulama](VALIDATION.md) · [API](CLASS_METHOD_MATRIX_TR_EN.md)

## Visual validation / Görsel doğrulama

`python -S tools/bg07_check_screenshots.py screenshots.zip --output bg07_evidence.json`

TR: Üçüncü taraf paket gerekmez. Beş ekran görüntüsü kontrol edilir. PNG okuyucu yalnızca interlace olmayan 8 bit RGB/RGBA destekler; alfa yok sayılır. Genel PNG okuyucu veya framebuffer testi değildir.

EN: No third-party packages required. Five screenshots are checked. Only non-interlaced 8-bit RGB/RGBA PNG is supported; alpha is ignored. This is not a general PNG reader or framebuffer test.
