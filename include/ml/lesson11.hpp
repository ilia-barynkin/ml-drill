#pragma once

#include "ml/types.hpp"

namespace ml {

struct Labeled {
    Features x;  // Координаты после преобразования шкалой train.
    bool high;   // Истинно при мощности, равной порогу или превышающей его.
};

struct Confusion {
    std::size_t tp;
    std::size_t fp;
    std::size_t tn;
    std::size_t fn;
};

// Квадрат евклидова расстояния между точками в общей шкале.
[[nodiscard]] constexpr double squared_distance(Features a, Features b);

// Метка ближайшего соседа. Множество train непусто, query в той же шкале.
// При одинаковом расстоянии выбирается первая ближайшая строка.
[[nodiscard]] constexpr bool nearest_label(std::span<const Labeled> train, Features query);

// Число совпадений и ошибок по двум классам. Положительный класс обозначен true.
// Диапазоны имеют одинаковую длину и могут быть пустыми.
[[nodiscard]] constexpr Confusion confusion(std::span<const bool> truth,
                                            std::span<const bool> predicted);

}  // namespace ml
