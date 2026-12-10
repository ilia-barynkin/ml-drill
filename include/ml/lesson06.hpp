#pragma once

#include "ml/lesson03.hpp"
#include "ml/lesson04.hpp"

namespace ml {

// Частные производные полной MSE по w[0], w[1] и b в точке model.
// В train лежат исходные признаки. Выборка непуста, scale фиксирована.
[[nodiscard]] constexpr Gradient gradient(Model model, Scale scale, Rows train);

}  // namespace ml
