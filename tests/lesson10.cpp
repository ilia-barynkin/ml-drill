#include "ml/lesson10.hpp"

#include <type_traits>

namespace {

using namespace ml;

using Signature = Report (*)(Split, std::span<const double>, std::size_t);
static_assert(std::is_same_v<decltype(&run), Signature>);

#ifdef ML_CHECK_BEHAVIOR

constexpr std::array train{Sample{{0, 20}, 2}, Sample{{2, 10}, 4}};
constexpr std::array valid{Sample{{4, 0}, 3}};
constexpr std::array test{Sample{{4, 30}, 5}, Sample{{0, 10}, 1}};
constexpr std::array rates{0.125, 0.5, 0.25};

constexpr auto result = run(Split{train, valid, test}, rates, 1);
static_assert(result.scale.low == Features{0, 10});
static_assert(result.scale.high == Features{2, 20});
static_assert(result.rate == 0.25);
static_assert(result.model.w == Features{1, 0.5} && result.model.b == 1.5);
static_assert(result.model_mse == 0.25 && result.baseline_mse == 4);

// При других тестовых ответах меняются только измеренные на них ошибки.
constexpr std::array other_test{Sample{{4, 30}, 9}, Sample{{0, 10}, 3}};
constexpr auto other = run(Split{train, valid, other_test}, rates, 1);
static_assert(other.rate == result.rate && other.model.w == result.model.w);
static_assert(other.model.b == result.model.b);
static_assert(other.model_mse == 11.25 && other.baseline_mse == 18);

#endif

}  // namespace
