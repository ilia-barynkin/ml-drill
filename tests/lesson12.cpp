#include "ml/lesson12.hpp"

#include <type_traits>

namespace {

using namespace ml;

using ClusterSignature = std::size_t (*)(Centers, Features);
using RecenterSignature = Centers (*)(Centers, std::span<const Features>);
using InertiaSignature = double (*)(Centers, std::span<const Features>);
static_assert(std::is_same_v<decltype(&cluster), ClusterSignature>);
static_assert(std::is_same_v<decltype(&recenter), RecenterSignature>);
static_assert(std::is_same_v<decltype(&inertia), InertiaSignature>);

#ifdef ML_CHECK_BEHAVIOR

constexpr Centers initial{Features{0, 0}, Features{1, 1}};
constexpr std::array points{Features{0, 0}, Features{0.5, 0.5}, Features{0.5, 1}, Features{1, 1}};
static_assert(cluster(initial, {0.5, 0.5}) == 0);
static_assert(cluster(initial, {0.5, 1}) == 1);
constexpr auto next = recenter(initial, points);
static_assert(next[0] == Features{0.25, 0.25} && next[1] == Features{0.75, 1});
static_assert(inertia(initial, points) == 0.75);
static_assert(inertia(next, points) == 0.375);

// Обе строки распределяются относительно исходной пары центров.
constexpr Centers on_axis{Features{0, 0}, Features{1, 0}};
constexpr std::array near_border{Features{0.5, 0}, Features{0.625, 0}};
constexpr auto batch = recenter(on_axis, near_border);
static_assert(batch[0] == near_border[0] && batch[1] == near_border[1]);

constexpr std::array only_right{Features{0.75, 1}};
constexpr auto one_group = recenter(initial, only_right);
static_assert(one_group[0] == initial[0] && one_group[1] == only_right[0]);
static_assert(recenter(initial, {}) == initial);
static_assert(inertia(initial, {}) == 0);

#endif

}  // namespace
