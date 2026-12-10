#pragma once

#include "ml/lesson06.hpp"
#include "ml/lesson07.hpp"

namespace ml {

// Обучение из нулевой модели, ровно steps полных градиентных шагов.
// При steps == 0 результат — нулевая модель. train непуста, scale фиксирована.
[[nodiscard]] constexpr Model fit(Rows train, Scale scale, double rate, std::size_t steps);

}  // namespace ml
