#pragma once

#include "ml/types.hpp"

namespace ml {

// Прогноз для уже преобразованных признаков. b — прогноз при нулевых координатах.
[[nodiscard]] constexpr double predict(Model model, Features scaled);

}  // namespace ml
