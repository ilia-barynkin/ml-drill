#include "ml/lesson07.hpp"

#include <type_traits>

namespace {

using namespace ml;

static_assert(std::is_same_v<decltype(&step), Model (*)(Model, Gradient, double)>);

#ifdef ML_CHECK_BEHAVIOR

constexpr Model start{{1, 4}, -2};
constexpr Gradient slope{{-4, 2}, 8};
constexpr auto next = step(start, slope, 0.25);
static_assert(next.w == Features{2, 3.5});
static_assert(next.b == -4);

constexpr auto stationary = step(start, Gradient{{0, 0}, 0}, 0.5);
static_assert(stationary.w == start.w && stationary.b == start.b);

#endif

}  // namespace
