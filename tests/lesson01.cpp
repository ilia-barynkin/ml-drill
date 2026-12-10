#include "ml/lesson01.hpp"

#include <type_traits>

namespace {

using namespace ml;

using Signature = Split (*)(Rows, std::size_t, std::size_t);
static_assert(std::is_same_v<decltype(&split), Signature>);

#ifdef ML_CHECK_BEHAVIOR

constexpr std::array samples{
    Sample{{0, 0}, 8}, Sample{{1, 0}, 6}, Sample{{2, 0}, 7},
    Sample{{3, 0}, 5}, Sample{{4, 0}, 3}, Sample{{5, 0}, 9}
};

constexpr auto parts = split(samples, 2, 1);
static_assert(parts.train.size() == 2 && parts.train.data() == samples.data());
static_assert(parts.valid.size() == 1 && parts.valid.data() == samples.data() + 2);
static_assert(parts.test.size() == 3 && parts.test.data() == samples.data() + 3);

// Одна строка по каждому краю, четыре в середине.
constexpr auto edges = split(samples, 1, 4);
static_assert(edges.train.size() == 1 && edges.train[0].y == 8);
static_assert(edges.valid.size() == 4 && edges.valid[3].y == 3);
static_assert(edges.test.size() == 1 && edges.test[0].y == 9);

#endif

}  // namespace
