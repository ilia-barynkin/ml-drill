#pragma once

#include <array>
#include <cstddef>
#include <span>

namespace ml {

using Features = std::array<double, 2>;

struct Sample {
    Features x;
    double y;
};

// Владелец исходных строк должен жить дольше всех их представлений.
using Rows = std::span<const Sample>;

struct Split {
    Rows train;
    Rows valid;
    Rows test;
};

struct Scale {
    Features low;
    Features high;
};

struct Model {
    Features w;
    double b;
};

struct Gradient {
    Features w;
    double b;
};

struct Report {
    Scale scale;
    Model model;
    double rate;
    double model_mse;
    double baseline_mse;
};

}  // namespace ml
