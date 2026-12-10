#pragma once

#include "ml/lesson05.hpp"
#include "ml/lesson08.hpp"

namespace ml {

// Каждый кандидат обучается с нуля на train. Выбор по наименьшей MSE на valid.
// При равных ошибках выигрывает первый кандидат. Обе выборки и rates непусты.
[[nodiscard]] constexpr double choose_rate(Rows train, Rows valid, Scale scale,
                                           std::span<const double> rates, std::size_t steps);

}  // namespace ml
