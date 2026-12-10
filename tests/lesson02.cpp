#include "ml/lesson02.hpp"

#include <type_traits>

namespace {

using namespace ml;

static_assert(std::is_same_v<decltype(&mean_target), double (*)(Rows)>);

#ifdef ML_CHECK_BEHAVIOR

constexpr std::array samples{Sample{{12, 6}, -1}, Sample{{19, 8}, 4}};
static_assert(mean_target(samples) == 1.5);
static_assert(mean_target(Rows{samples}.first(1)) == -1);
static_assert(mean_target(Rows{samples}.last(1)) == 4);

#endif

}  // namespace
