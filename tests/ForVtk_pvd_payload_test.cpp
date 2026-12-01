// ForVtk-specific TEST helper; not a native VTK API or public ForVtk binding.
#include <vtkCell.h>
#include <vtkCellData.h>
#include <vtkDoubleArray.h>
#include <vtkIntArray.h>
#include <vtkNew.h>
#include <vtkPointData.h>
#include <vtkPoints.h>
#include <vtkSmartPointer.h>
#include <vtkTetra.h>
#include <vtkUnstructuredGrid.h>
#include <vtkXMLUnstructuredGridReader.h>
#include <vtkXMLUnstructuredGridWriter.h>

#include <cmath>
#include <cstdio>
#include <filesystem>
#include <iostream>
#include <string>

namespace {
constexpr double tol = 1.0e-10;

bool verify(vtkUnstructuredGrid* grid, int step) {
    if (!grid || grid->GetNumberOfPoints() != 5 || grid->GetNumberOfCells() != 2)
        return false;
    constexpr double coords[5][3] = {
        {0., 0., 0.}, {1., 0., 0.}, {0., 1., 0.},
        {0., 0., 1.}, {1., 1., 1.}
    };
    for (vtkIdType p = 0; p < 5; ++p) {
        double xyz[3];
        grid->GetPoint(p, xyz);
        for (int c = 0; c < 3; ++c)
            if (std::abs(xyz[c] - coords[p][c]) > tol) return false;
    }
    const vtkIdType connectivity[2][4] = {{0, 1, 2, 3}, {1, 2, 3, 4}};
    for (vtkIdType cell = 0; cell < 2; ++cell) {
        vtkCell* current = grid->GetCell(cell);
        if (!current || current->GetCellType() != VTK_TETRA || current->GetNumberOfPoints() != 4)
            return false;
        for (vtkIdType p = 0; p < 4; ++p)
            if (current->GetPointId(p) != connectivity[cell][p]) return false;
    }
    auto* temperature = vtkDoubleArray::SafeDownCast(grid->GetPointData()->GetArray("Temperature"));
    auto* node_id = vtkIntArray::SafeDownCast(grid->GetPointData()->GetArray("NodeId"));
    auto* pressure = vtkDoubleArray::SafeDownCast(grid->GetCellData()->GetArray("Pressure"));
    if (!temperature || !node_id || !pressure ||
        grid->GetPointData()->GetNumberOfArrays() != 2 ||
        grid->GetCellData()->GetNumberOfArrays() != 1 ||
        temperature->GetNumberOfComponents() != 1 ||
        node_id->GetNumberOfComponents() != 1 ||
        pressure->GetNumberOfComponents() != 1 ||
        temperature->GetNumberOfTuples() != 5 ||
        node_id->GetNumberOfTuples() != 5 ||
        pressure->GetNumberOfTuples() != 2) return false;
    for (int p = 0; p < 5; ++p) {
        if (std::abs(temperature->GetValue(p) - (130.0 + 25.0 * step + 2.0 * p)) > tol ||
            node_id->GetValue(p) != p) return false;
    }
    for (int c = 0; c < 2; ++c)
        if (std::abs(pressure->GetValue(c) - (100.0 + 7.0 * step + c)) > tol) return false;
    return true;
}

vtkSmartPointer<vtkUnstructuredGrid> create(int step) {
    vtkNew<vtkPoints> points;
    constexpr double coords[5][3] = {
        {0., 0., 0.}, {1., 0., 0.}, {0., 1., 0.},
        {0., 0., 1.}, {1., 1., 1.}
    };
    for (const auto& xyz : coords) points->InsertNextPoint(xyz);
    vtkNew<vtkUnstructuredGrid> grid;
    grid->SetPoints(points);
    vtkIdType a[4] = {0, 1, 2, 3};
    vtkIdType b[4] = {1, 2, 3, 4};
    grid->InsertNextCell(VTK_TETRA, 4, a);
    grid->InsertNextCell(VTK_TETRA, 4, b);
    vtkNew<vtkDoubleArray> temperature;
    temperature->SetName("Temperature");
    vtkNew<vtkIntArray> node_id;
    node_id->SetName("NodeId");
    for (int p = 0; p < 5; ++p) {
        temperature->InsertNextValue(130.0 + 25.0 * step + 2.0 * p);
        node_id->InsertNextValue(p);
    }
    vtkNew<vtkDoubleArray> pressure;
    pressure->SetName("Pressure");
    for (int c = 0; c < 2; ++c) pressure->InsertNextValue(100.0 + 7.0 * step + c);
    grid->GetPointData()->AddArray(temperature);
    grid->GetPointData()->AddArray(node_id);
    grid->GetCellData()->AddArray(pressure);
    return grid;
}
} // namespace

#if defined(_WIN32)
#define FORVTK_EQ_API __declspec(dllexport)
#else
#define FORVTK_EQ_API
#endif

extern "C" FORVTK_EQ_API int forvtk_pvd_payload_step(const char* directory, int step, int operation) {
    if (!directory || step < 0 || step >= 5 || (operation != 0 && operation != 1)) return 0;
    char filename[32];
    std::snprintf(filename, sizeof(filename), "step_%03d.vtu", step);
    const std::filesystem::path path = std::filesystem::path(directory) / filename;
    if (operation == 0) {
        auto grid = create(step);
        vtkNew<vtkXMLUnstructuredGridWriter> writer;
        writer->SetFileName(path.string().c_str());
        writer->SetInputData(grid);
        if (writer->Write() != 1) return 0;
        std::cout << "EQ_FIXTURE_OK step=" << step << " file=" << path.string() << '\n';
        return 1;
    }
    if (!std::filesystem::is_regular_file(path)) return 0;
    vtkNew<vtkXMLUnstructuredGridReader> reader;
    reader->SetFileName(path.string().c_str());
    reader->Update();
    if (!verify(reader->GetOutput(), step)) return 0;
    std::cout << "EQ_PAYLOAD_OK step=" << step << " points=5 cells=2 arrays=3" << '\n';
    return 1;
}
