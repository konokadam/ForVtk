#include <vtkActor.h>
#include <vtkCellArray.h>
#include <vtkDataSetMapper.h>
#include <vtkImageData.h>
#include <vtkLookupTable.h>
#include <vtkMapper.h>
#include <vtkNew.h>
#include <vtkPoints.h>
#include <vtkPolyData.h>
#include <vtkProperty.h>
#include <vtkRenderer.h>
#include <vtkRenderWindow.h>
#include <vtkWindowToImageFilter.h>
#include <iostream>
#include <initializer_list>
#include <type_traits>
#include <utility>

static_assert(std::is_same<decltype(std::declval<vtkMapper&>().GetScalarVisibility()),
                           vtkTypeBool>::value, "Unexpected mapper return type");
static_assert(std::is_same<decltype(std::declval<vtkProperty&>().GetPointSize()),
                           float>::value, "Unexpected point size type");

extern "C" {
void vtkProperty_SetPointSize(void*, double);
double vtkProperty_GetPointSize(void*);
void vtkDataSetMapper_ScalarVisibilityOn(void*);
void vtkDataSetMapper_ScalarVisibilityOff(void*);
int vtkDataSetMapper_GetScalarVisibility(void*);
void fv_c2_mapper_lut(void*, void*);
}

int main()
{
    vtkNew<vtkDataSetMapper> mapper;
    vtkNew<vtkLookupTable> table;
    auto* m = mapper.GetPointer();
    fv_c2_mapper_lut(m, table.GetPointer());
    for (int expected : {1, 0, 1}) {
        if (expected) vtkDataSetMapper_ScalarVisibilityOn(m);
        else vtkDataSetMapper_ScalarVisibilityOff(m);
        if (vtkDataSetMapper_GetScalarVisibility(m) != expected) return 1;
        if (m->GetLookupTable() != table.GetPointer()) return 2;
    }

    vtkNew<vtkPoints> points;
    vtkNew<vtkCellArray> vertices;
    for (int i = -1; i <= 1; ++i) {
        vtkIdType id = points->InsertNextPoint(i, 0., 0.);
        vertices->InsertNextCell(1, &id);
    }
    vtkNew<vtkPolyData> data;
    data->SetPoints(points);
    data->SetVerts(vertices);
    m->SetInputData(data);
    m->ScalarVisibilityOff();
    vtkNew<vtkActor> actor;
    actor->SetMapper(m);
    auto* style = actor->GetProperty();
    style->SetRepresentationToPoints();
    style->LightingOff();
    style->SetColor(1., 1., 1.);
    vtkNew<vtkRenderer> renderer;
    renderer->SetBackground(0., 0., 0.);
    renderer->AddActor(actor);
    vtkNew<vtkRenderWindow> window;
    window->SetOffScreenRendering(1);
    window->SetMultiSamples(0);
    window->SetSize(240, 160);
    window->AddRenderer(renderer);
    renderer->ResetCamera();

    int previous = 0;
    for (double size : {1., 3.5, 5.}) {
        vtkProperty_SetPointSize(style, size);
        if (vtkProperty_GetPointSize(style) != size) return 3;
        window->Render();
        vtkNew<vtkWindowToImageFilter> capture;
        capture->SetInput(window);
        capture->SetInputBufferTypeToRGB();
        capture->ReadFrontBufferOff();
        capture->Update();
        auto* image = capture->GetOutput();
        auto* rgb = static_cast<unsigned char*>(image->GetScalarPointer());
        if (!rgb) return 4;
        int count = 0;
        for (vtkIdType i = 0; i < image->GetNumberOfPoints(); ++i)
            if (rgb[3*i] > 128) ++count;
        std::cout << "Point size " << size << " pixels " << count << std::endl;
        if (count <= previous) return 5;
        previous = count;
    }
    window->Finalize();
    std::cout << "DISPLAY_CONTRACT_PASS lut_identity=1 pixel_growth=1\n";
}
