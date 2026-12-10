import MLDrill.Lesson04

/-!
# 05. Средняя квадратичная ошибка

`mse ŷ y` сравнивает два столбца с одинаковыми индексами. В `risk x y p`
столбец прогнозов даёт модель `p`. Признаки `x` уже преобразованы шкалой.
`mean`, `mse` и `risk` всегда используют делитель n.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

variable {n : ℕ}

def mse (ŷ y : Fin n → ℝ) : ℝ := mean (fun i => (ŷ i - y i) ^ 2)

def risk (x : Fin n → Point) (y : Fin n → ℝ) (p : Params) : ℝ :=
  mse (fun i => predict p (x i)) y

/-- Ошибка нулевая ровно при точном совпадении в каждой строке. -/
theorem mse_zero_iff (hn : 0 < n) (ŷ y : Fin n → ℝ) :
    mse ŷ y = 0 ↔ ∀ i, ŷ i = y i := by
  sorry

/-- При переводе и наблюдений, и прогнозов в другие единицы MSE умножается
на квадрат коэффициента перевода. Общая добавка на неё не влияет. -/
theorem mse_change_units (ŷ y : Fin n → ℝ) (a b : ℝ) :
    mse (fun i => a * ŷ i + b) (fun i => a * y i + b) = a ^ 2 * mse ŷ y := by
  sorry

/-- Квадрат средней ошибки со знаком даёт нижнюю оценку MSE. -/
theorem squared_bias_le_mse (hn : 0 < n) (ŷ y : Fin n → ℝ) :
    (mean (fun i => ŷ i - y i)) ^ 2 ≤ mse ŷ y := by
  sorry

end
end MLDrill
