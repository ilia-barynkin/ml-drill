#pragma once

#include "ml/types.hpp"

namespace ml {

// Модель после одного шага в направлении против градиента.
// Все компоненты градиента относятся к одной исходной модели.
[[nodiscard]] constexpr Model step(Model model, Gradient grad, double rate);

}  // namespace ml
