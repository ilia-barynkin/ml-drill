#include "ml/lesson08.hpp"

#include <type_traits>

namespace {

using namespace ml;

static_assert(std::is_same_v<decltype(&fit), Model (*)(Rows, Scale, double, std::size_t)>);

#ifdef ML_CHECK_BEHAVIOR

constexpr Scale scale{{0, 10}, {2, 14}};
constexpr std::array train{Sample{{0, 14}, 2}, Sample{{2, 10}, 4}};

constexpr auto initial = fit(train, scale, 0.25, 0);
static_assert(initial.w == Features{0, 0} && initial.b == 0);
constexpr auto first = fit(train, scale, 0.25, 1);
static_assert(first.w == Features{1, 0.5} && first.b == 1.5);
constexpr auto second = fit(train, scale, 0.25, 2);
static_assert(second.w == Features{1.375, 0.5} && second.b == 1.875);

#endif

}  // namespace
