#include <vtkTextActor.h>
#include <vtkTextProperty.h>
#include <vtkRenderer.h>
#include <vtkRenderWindow.h>
#include <vtkWindowToImageFilter.h>
#include <vtkImageData.h>
#include <vtkNew.h>
#include <cstring>

#define API __declspec(dllexport)
extern "C" {
// Test only. Read the lower data band independently of the header.
API int fv_overlay_probe(void* p, void* w, const char* expected) {
    if (!p || !w || !expected) return -1;
    const char* s = static_cast<vtkTextActor*>(p)->GetInput();
    if (std::strcmp(s ? s : "",expected)!=0) return -2;
    vtkNew<vtkWindowToImageFilter> f;
    f->SetInput(static_cast<vtkRenderWindow*>(w));
    f->ReadFrontBufferOff();
    f->Update();
    auto* image=f->GetOutput();
    if (image->GetDimensions()[0]<400 || image->GetDimensions()[1]<90) return -3;
    int pixels=0;
    for (int y=0; y<90; ++y) {
        for (int x=0; x<400; ++x) {
            auto* rgb=static_cast<unsigned char*>(image->GetScalarPointer(x,y,0));
            if (rgb && rgb[0]>120 && rgb[1]>120 && rgb[2]>120) ++pixels;
        }
    }
    return pixels;
}
}
