import Mathlib.Algebra.BigOperators.Field
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# 02. Среднее как постоянный прогноз

`y : Fin n → ℝ` задаёт столбец измеренной мощности. Индекс различает
наблюдения с равными показаниями. В статистических утверждениях `hn`
означает, что выборка непуста. Для константного прогноза `c` суммарная
квадратичная потеря измеряется в ваттах в квадрате.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

variable {n : ℕ}

def mean (y : Fin n → ℝ) : ℝ := (∑ i, y i) / (n : ℝ)

def constSSE (y : Fin n → ℝ) (c : ℝ) : ℝ := ∑ i, (c - y i) ^ 2

/-- Сумма отклонений наблюдений от их среднего равна нулю. -/
theorem sum_centered (hn : 0 < n) (y : Fin n → ℝ) :
    ∑ i, (y i - mean y) = 0 := by
  sorry

/-- Насколько хуже константа c, зависит только от её расстояния до среднего
и размера выборки. Установи точное равенство для суммы квадратов. -/
theorem constSSE_decomposition (hn : 0 < n) (y : Fin n → ℝ) (c : ℝ) :
    constSSE y c = constSSE y (mean y) + (n : ℝ) * (c - mean y) ^ 2 := by
  sorry

/-- Среднее — единственная константа с минимальной суммой квадратов. -/
theorem mean_unique_minimizer (hn : 0 < n) (y : Fin n → ℝ) (c : ℝ) :
    (∀ a : ℝ, constSSE y c ≤ constSSE y a) ↔ c = mean y := by
  sorry

end
end MLDrill
