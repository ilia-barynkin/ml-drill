#pragma once

#include "ml/lesson11.hpp"

namespace ml {

using Centers = std::array<Features, 2>;

// Индекс ближайшего центра по квадрату евклидова расстояния. При ничьей ответ 0.
[[nodiscard]] constexpr std::size_t cluster(Centers centers, Features point);

// Один шаг Ллойда. Группы заданы исходными центрами. Новый центр каждой непустой
// группы равен среднему её точек по координатам. У пустой группы центр сохраняется.
[[nodiscard]] constexpr Centers recenter(Centers centers, std::span<const Features> points);

// Сумма квадратов расстояний от точек до ближайших центров. Для пустого набора ноль.
[[nodiscard]] constexpr double inertia(Centers centers, std::span<const Features> points);

}  // namespace ml
