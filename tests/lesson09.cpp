#include "ml/lesson09.hpp"

#include <type_traits>

namespace {

using namespace ml;

using Signature = double (*)(Rows, Rows, Scale, std::span<const double>, std::size_t);
static_assert(std::is_same_v<decltype(&choose_rate), Signature>);

#ifdef ML_CHECK_BEHAVIOR

constexpr std::array train{Sample{{7, 3}, 4}};
constexpr std::array valid{Sample{{7, 3}, 2}};
constexpr Scale scale{{7, 3}, {7, 3}};
constexpr std::array rates{0.125, 0.5, 0.25};
static_assert(choose_rate(train, valid, scale, rates, 1) == 0.25);
static_assert(choose_rate(train, valid, scale, rates, 0) == 0.125);

constexpr std::array tied_valid{Sample{{7, 3}, 3}};
constexpr std::array larger_first{0.5, 0.25};
constexpr std::array smaller_first{0.25, 0.5};
static_assert(choose_rate(train, tied_valid, scale, larger_first, 1) == 0.5);
static_assert(choose_rate(train, tied_valid, scale, smaller_first, 1) == 0.25);

#endif

}  // namespace
