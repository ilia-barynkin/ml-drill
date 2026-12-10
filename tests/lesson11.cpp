#include "ml/lesson11.hpp"

#include <type_traits>

namespace {

using namespace ml;

using DistanceSignature = double (*)(Features, Features);
using NearestSignature = bool (*)(std::span<const Labeled>, Features);
using ConfusionSignature = Confusion (*)(std::span<const bool>, std::span<const bool>);
static_assert(std::is_same_v<decltype(&squared_distance), DistanceSignature>);
static_assert(std::is_same_v<decltype(&nearest_label), NearestSignature>);
static_assert(std::is_same_v<decltype(&confusion), ConfusionSignature>);

#ifdef ML_CHECK_BEHAVIOR

static_assert(squared_distance({0.75, 0.5}, {0, 0}) == 0.8125);
static_assert(squared_distance({0.5, 1}, {0.5, 1}) == 0);

constexpr std::array train{Labeled{{0.5, 0.5}, true}, Labeled{{0.75, 0}, false}};
static_assert(nearest_label(train, {0, 0}));
static_assert(!nearest_label(train, {0.75, 0}));

constexpr std::array tie{Labeled{{0, 0}, false}, Labeled{{1, 0}, true}};
constexpr std::array reversed{tie[1], tie[0]};
static_assert(!nearest_label(tie, {0.5, 0}));
static_assert(nearest_label(reversed, {0.5, 0}));

constexpr std::array truth{true, false, false, false, false, false, true, true, true, true};
constexpr std::array guess{true, true, true, false, false, false, false, false, false, false};
constexpr auto counts = confusion(truth, guess);
static_assert(counts.tp == 1 && counts.fp == 2);
static_assert(counts.tn == 3 && counts.fn == 4);
constexpr auto empty = confusion({}, {});
static_assert(empty.tp == 0 && empty.fp == 0 && empty.tn == 0 && empty.fn == 0);

#endif

}  // namespace
