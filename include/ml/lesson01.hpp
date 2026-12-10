#pragma once

#include "ml/types.hpp"

namespace ml {

// Три непустых последовательных представления исходных строк.
// Предусловия: 0 < n_train < rows.size() и 0 < n_valid < rows.size() - n_train.
[[nodiscard]] constexpr Split split(Rows rows, std::size_t n_train, std::size_t n_valid);

}  // namespace ml
