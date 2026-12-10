#include "ml/lesson03.hpp"

#include <type_traits>

namespace {

using namespace ml;

static_assert(std::is_same_v<decltype(&fit_scale), Scale (*)(Rows)>);
static_assert(std::is_same_v<decltype(&transform), Features (*)(Scale, Features)>);

#ifdef ML_CHECK_BEHAVIOR

constexpr std::array samples{
    Sample{{10, 0}, 33}, Sample{{6, 8}, -20}, Sample{{14, -8}, 40}
};
constexpr auto scale = fit_scale(samples);
static_assert(scale.low == Features{6, -8});
static_assert(scale.high == Features{14, 8});
static_assert(transform(scale, {8, 4}) == Features{0.25, 0.75});
static_assert(transform(scale, {2, 16}) == Features{-0.5, 1.5});

constexpr std::array fixed{
    Sample{{10, 4}, 0}, Sample{{30, 4}, 2}, Sample{{20, 4}, 3}
};
constexpr auto fixed_scale = fit_scale(fixed);
static_assert(fixed_scale.low == Features{10, 4});
static_assert(fixed_scale.high == Features{30, 4});
static_assert(transform(fixed_scale, {40, 24}) == Features{1.5, 0});

#endif

}  // namespace
