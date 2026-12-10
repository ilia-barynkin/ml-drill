#pragma once

#include "ml/lesson02.hpp"
#include "ml/lesson09.hpp"

namespace ml {

// Шкала, веса и константный базовый прогноз определяются только по train.
// Выбор rate идёт по valid. Обе итоговые MSE измеряются по test.
// Все части split и список rates непусты.
[[nodiscard]] constexpr Report run(Split split, std::span<const double> rates, std::size_t steps);

}  // namespace ml
