```cpp
// columnar_types.h
#ifndef COLUMNAR_TYPES_H
#define COLUMNAR_TYPES_H

#include <cstdint>
#include <vector>
#include <string>
#include <memory>

// Base data type for columnar storage
enum class ColumnarType {
    INT32,
    INT64,
    FLOAT,
    DOUBLE,
    STRING
};

// Columnar data structure
struct ColumnarData {
    ColumnarType type;
    std::vector<std::unique_ptr<void>> values;
};

// Utility function to get the type name
std::string get_columnar_type_name(ColumnarType type);

#endif // COLUMNAR_TYPES_H
