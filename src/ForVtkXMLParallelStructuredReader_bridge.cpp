// Shared ABI dispatch for parallel image, rectilinear and structured grid XML readers.
#include <cstdio>
#include <vtkXMLPImageDataReader.h>
#include <vtkXMLPRectilinearGridReader.h>
#include <vtkXMLPStructuredGridReader.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
extern "C" {
__declspec(dllexport) void* fv_ps_reader_new(int k){
 switch(k){case 1:return vtkXMLPImageDataReader::New();case 2:return vtkXMLPRectilinearGridReader::New();case 3:return vtkXMLPStructuredGridReader::New();default:return nullptr;}}
__declspec(dllexport) void fv_ps_reader_file(void* p,int k,const char* s){
 if(!p||!s)return;
 switch(k){case 1:static_cast<vtkXMLPImageDataReader*>(p)->SetFileName(s);break;
 case 2:static_cast<vtkXMLPRectilinearGridReader*>(p)->SetFileName(s);break;
 case 3:static_cast<vtkXMLPStructuredGridReader*>(p)->SetFileName(s);break;}}
__declspec(dllexport) int fv_ps_reader_update(void* p,int k){
 if(!p)return 0;
 switch(k){
 case 1: {
    auto* r = static_cast<vtkXMLPImageDataReader*>(p);

    const char* filename = r->GetFileName();

    std::fprintf(stderr,
        "[Parallel XML reader] PVTI filename: %s\n",
        filename ? filename : "(null)");

    if (!filename)
        return 0;

    const int canRead = r->CanReadFile(filename);

    std::fprintf(stderr,
        "[Parallel XML reader] CanReadFile: %d\n",
        canRead);

    if (!canRead)
        return 0;

    r->Update();

    auto* output = r->GetOutput();

    std::fprintf(stderr,
        "[Parallel XML reader] Output: %p\n",
        static_cast<void*>(output));

    if (output) {
        std::fprintf(stderr,
            "[Parallel XML reader] Points: %lld, Cells: %lld\n",
            static_cast<long long>(output->GetNumberOfPoints()),
            static_cast<long long>(output->GetNumberOfCells()));
    }

    return output != nullptr ? 1 : 0;
}
 case 2: {
    auto* r = static_cast<vtkXMLPRectilinearGridReader*>(p);
    const char* filename = r->GetFileName();

    std::fprintf(stderr, "[Parallel XML reader] PVTR filename: %s\n",
                 filename ? filename : "(null)");

    if (!filename) return 0;

    int canRead = r->CanReadFile(filename);
    std::fprintf(stderr, "[Parallel XML reader] PVTR CanReadFile: %d\n", canRead);

    if (!canRead) return 0;

    r->Update();

    auto* output = r->GetOutput();

    std::fprintf(stderr, "[Parallel XML reader] PVTR Output: %p\n",
                 static_cast<void*>(output));

    if (output) {
        std::fprintf(stderr, "[Parallel XML reader] PVTR Points: %lld, Cells: %lld\n",
                     static_cast<long long>(output->GetNumberOfPoints()),
                     static_cast<long long>(output->GetNumberOfCells()));
    }

    return output != nullptr ? 1 : 0;
}
 case 3: {
    auto* r = static_cast<vtkXMLPStructuredGridReader*>(p);
    const char* filename = r->GetFileName();

    std::fprintf(stderr, "[Parallel XML reader] PVTS filename: %s\n",
                 filename ? filename : "(null)");

    if (!filename) return 0;

    int canRead = r->CanReadFile(filename);

    std::fprintf(stderr,
                 "[Parallel XML reader] PVTS CanReadFile: %d\n", canRead);

    if (!canRead) return 0;

    r->Update();

    auto* output = r->GetOutput();

    std::fprintf(stderr, "[Parallel XML reader] PVTS Output: %p\n",
                 static_cast<void*>(output));

    if (output) {
        std::fprintf(stderr,
                     "[Parallel XML reader] PVTS Points: %lld, Cells: %lld\n",
                     static_cast<long long>(output->GetNumberOfPoints()),
                     static_cast<long long>(output->GetNumberOfCells()));
    }

    return output != nullptr ? 1 : 0;
}
 default:return 0;}}
__declspec(dllexport) void* fv_ps_reader_output(void* p,int k){
 if(!p)return nullptr;
 switch(k){
 case 1:{auto* d=static_cast<vtkXMLPImageDataReader*>(p)->GetOutput();if(!d)return nullptr;d->Register(nullptr);return d;}
 case 2:{auto* d=static_cast<vtkXMLPRectilinearGridReader*>(p)->GetOutput();if(!d)return nullptr;d->Register(nullptr);return d;}
 case 3:{auto* d=static_cast<vtkXMLPStructuredGridReader*>(p)->GetOutput();if(!d)return nullptr;d->Register(nullptr);return d;}
 default:return nullptr;}}
}
