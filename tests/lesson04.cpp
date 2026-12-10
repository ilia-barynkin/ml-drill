#include "ml/lesson04.hpp"

#include <type_traits>

namespace {

using namespace ml;

static_assert(std::is_same_v<decltype(&predict), double (*)(Model, Features)>);

#ifdef ML_CHECK_BEHAVIOR

constexpr Model model{{2, -4}, 3};
static_assert(predict(model, {0, 0}) == 3);
static_assert(predict(model, {1, 0.5}) == 3);
static_assert(predict(model, {-1, 2}) == -7);
static_assert(predict(Model{{0, 0}, 5}, {20, -3}) == 5);

#endif

}  // namespace
