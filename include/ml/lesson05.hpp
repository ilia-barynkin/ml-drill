#pragma once

#include "ml/lesson03.hpp"
#include "ml/lesson04.hpp"

namespace ml {

// Средний квадрат ошибки прогноза по всем строкам непустой выборки.
// Признаки в rows исходные, границы scale уже определены на train.
[[nodiscard]] constexpr double mse(Model model, Scale scale, Rows rows);

}  // namespace ml
