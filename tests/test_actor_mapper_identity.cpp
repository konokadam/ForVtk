#include <vtkActor.h>
#include <vtkDataSetMapper.h>
#include <vtkNew.h>
#include <vtkPolyDataMapper.h>
#include <vtkProperty.h>
#include <vtkWeakPointer.h>

extern "C" void fv_actor_mapper(void*, void*);

int main()
{
    vtkNew<vtkActor> actor;
    vtkWeakPointer<vtkPolyDataMapper> previous;
    {
        vtkNew<vtkPolyDataMapper> poly;
        previous = poly.GetPointer();
        fv_actor_mapper(actor.GetPointer(), poly.GetPointer());
        if (actor->GetMapper() != poly.GetPointer()) return 1;
    }
    if (!previous || actor->GetMapper() != previous.GetPointer()) return 2;

    vtkNew<vtkDataSetMapper> dataset;
    fv_actor_mapper(actor.GetPointer(), dataset.GetPointer());
    if (previous || actor->GetMapper() != dataset.GetPointer()) return 3;

    // A valid VTK object of the wrong class must not replace the active mapper.
    vtkNew<vtkProperty> property;
    fv_actor_mapper(actor.GetPointer(), property.GetPointer());
    if (actor->GetMapper() != dataset.GetPointer()) return 4;
    return 0;
}
