#include "ml/lesson05.hpp"

#include <type_traits>

namespace {

using namespace ml;

static_assert(std::is_same_v<decltype(&mse), double (*)(Model, Scale, Rows)>);

#ifdef ML_CHECK_BEHAVIOR

constexpr Model model{{2, -4}, 1};
constexpr Scale scale{{10, -2}, {14, 2}};
constexpr std::array samples{Sample{{10, -2}, 3}, Sample{{14, 0}, 0}};
static_assert(mse(model, scale, samples) == 2.5);
static_assert(mse(model, scale, Rows{samples}.first(1)) == 4);

constexpr std::array exact{Sample{{14, 2}, -1}};
static_assert(mse(model, scale, exact) == 0);

#endif

}  // namespace
