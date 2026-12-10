#pragma once

#include "ml/types.hpp"

namespace ml {

// Границы каждого признака по непустой обучающей выборке.
[[nodiscard]] constexpr Scale fit_scale(Rows train);

// Каждая неконстантная координата переходит из [low, high] в [0, 1] линейно.
// За границами линейная зависимость продолжается. При low == high результат равен нулю.
[[nodiscard]] constexpr Features transform(Scale scale, Features raw);

}  // namespace ml
