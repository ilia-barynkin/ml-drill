#pragma once

#include "ml/types.hpp"

namespace ml {

// Среднее арифметическое значений y в непустой выборке.
[[nodiscard]] constexpr double mean_target(Rows rows);

}  // namespace ml
