// ForVtk v0.1.0-alpha: VTK string-array ABI bridge.
// FBS-1.0: C ABI only; public Fortran API and ownership semantics unchanged.
#include <vtkAbstractArray.h>
#include <vtkFieldData.h>
#include <vtkSmartPointer.h>
#include <vtkStringArray.h>
#include <vtkType.h>

#include <cstring>
#include <limits>
#include <string>

#if defined(_WIN32)
#  define FORVTK_EXPORT extern "C" __declspec(dllexport)
#else
#  define FORVTK_EXPORT extern "C" __attribute__((visibility("default")))
#endif

FORVTK_EXPORT void* fv_br_string_new()
{
    return vtkStringArray::New();
}

FORVTK_EXPORT void fv_br_string_set_name(void* pointer, const char* name)
{
    if (!pointer || !name) return;
    static_cast<vtkStringArray*>(pointer)->SetName(name);
}

FORVTK_EXPORT long long fv_br_string_insert_next(void* pointer, const char* value)
{
    if (!pointer || !value) return -1;
    auto* array = static_cast<vtkStringArray*>(pointer);
    return static_cast<long long>(array->InsertNextValue(value));
}

FORVTK_EXPORT int fv_bn_string_components(void* pointer)
{
    if (!pointer) return -1;
    return static_cast<vtkStringArray*>(pointer)->GetNumberOfComponents();
}

FORVTK_EXPORT long long fv_bn_string_values(void* pointer)
{
    if (!pointer) return -1;
    return static_cast<long long>(static_cast<vtkStringArray*>(pointer)->GetNumberOfValues());
}

FORVTK_EXPORT int fv_bn_string_value(void* pointer, long long index, char* buffer, int capacity)
{
    if (!pointer || !buffer || capacity <= 0 || index < 0) return -1;
    auto* array = static_cast<vtkStringArray*>(pointer);
    if (index >= static_cast<long long>(array->GetNumberOfValues())) return -1;
    const std::string value = array->GetValue(static_cast<vtkIdType>(index));
    if (value.size() >= static_cast<std::size_t>(capacity) ||
        value.size() > static_cast<std::size_t>(std::numeric_limits<int>::max())) return -1;
    std::memcpy(buffer, value.data(), value.size());
    buffer[value.size()] = '\0';
    return static_cast<int>(value.size());
}

FORVTK_EXPORT int fv_br_add_string(void* field, void* pointer)
{
    if (!field || !pointer) return -1;
    auto* data = static_cast<vtkFieldData*>(field);
    auto* source = static_cast<vtkStringArray*>(pointer);
    return data->AddArray(source);
}

FORVTK_EXPORT void* fv_bn_get_abstract_array(void* field, const char* name)
{
    if (!field || !name) return nullptr;
    auto* data = static_cast<vtkFieldData*>(field);
    auto* source = vtkStringArray::SafeDownCast(data->GetAbstractArray(name));
    if (!source) return nullptr;
    source->Register(nullptr);
    return source; // Retained reference; vtkObjectHandle::Delete releases it.
}
