#include "ml/lesson06.hpp"

#include <type_traits>

namespace {

using namespace ml;

static_assert(std::is_same_v<decltype(&gradient), Gradient (*)(Model, Scale, Rows)>);

#ifdef ML_CHECK_BEHAVIOR

constexpr Model model{{2, -4}, 1};
constexpr Scale scale{{10, -2}, {14, 2}};
constexpr std::array samples{Sample{{12, -2}, 4}, Sample{{14, 0}, 2}};
constexpr auto both = gradient(model, scale, samples);
static_assert(both.w == Features{-2, -0.5});
static_assert(both.b == -3);

constexpr auto single = gradient(model, scale, Rows{samples}.first(1));
static_assert(single.w == Features{-2, 0});
static_assert(single.b == -4);

constexpr std::array exact{Sample{{14, 2}, -1}};
constexpr auto stationary = gradient(model, scale, exact);
static_assert(stationary.w == Features{0, 0} && stationary.b == 0);

#endif

}  // namespace
