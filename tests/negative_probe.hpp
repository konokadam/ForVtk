// ForVtk-specific regression helper, not part of the VTK public API.
#pragma once
#include <vtkDataSet.h>
#include <vtkDataArray.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkMultiBlockDataSet.h>
#include <vtkDataObject.h>
#include <vtkSmartPointer.h>
#include <cmath>

namespace forvtk_negative_test {
inline bool mutate(vtkDataSet* dataset) {
    if (!dataset) return false;
    for (int association = 0; association < 2; ++association) {
        auto* fields = association == 0 ? static_cast<vtkFieldData*>(dataset->GetPointData())
                                        : static_cast<vtkFieldData*>(dataset->GetCellData());
        if (!fields) continue;
        for (int i = 0; i < fields->GetNumberOfArrays(); ++i) {
            auto* array = vtkDataArray::SafeDownCast(fields->GetAbstractArray(i));
            if (!array || array->GetNumberOfTuples() < 1 || array->GetNumberOfComponents() < 1) continue;
            const double old_value = array->GetComponent(0, 0);
            if (!std::isfinite(old_value)) continue;
            const double changed = old_value + 1024.0;
            if (changed == old_value) continue;
            array->SetComponent(0, 0, changed);
            return array->GetComponent(0, 0) != old_value;
        }
    }
    return false;
}
inline bool mutate(vtkMultiBlockDataSet* blocks) {
    if (!blocks) return false;
    for (unsigned int i = 0; i < blocks->GetNumberOfBlocks(); ++i) {
        auto* item = blocks->GetBlock(i);
        if (auto* nested = vtkMultiBlockDataSet::SafeDownCast(item)) {
            if (mutate(nested)) return true;
        } else if (auto* dataset = vtkDataSet::SafeDownCast(item)) {
            if (mutate(dataset)) return true;
        }
    }
    return false;
}
} // namespace forvtk_negative_test
