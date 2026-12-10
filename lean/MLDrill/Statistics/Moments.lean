import MLDrill.Lesson05

/-!
# Конечное распределение мощности

`Ω` — множество возможных исходов измерения. `p.mass ω` задаёт вероятность
исхода, а `y ω` — мощность в ваттах, если он реализуется. Совпадающие
мощности могут отвечать разным исходам. В уроке 02 уже записанные строки
имели одинаковый вес. Здесь веса могут различаться и принимать значение ноль.
-/

set_option autoImplicit false

namespace MLDrill.Statistics

noncomputable section

variable {Ω : Type*} [Fintype Ω]

structure FiniteLaw (Ω : Type*) [Fintype Ω] where
  mass : Ω → ℝ
  nonnegative : ∀ ω, 0 ≤ mass ω
  total : ∑ ω, mass ω = 1

def expectation (p : FiniteLaw Ω) (y : Ω → ℝ) : ℝ :=
  ∑ ω, p.mass ω * y ω

def variance (p : FiniteLaw Ω) (y : Ω → ℝ) : ℝ :=
  expectation p (fun ω => (y ω - expectation p y) ^ 2)

/-- Дисперсия равна второму начальному моменту за вычетом квадрата среднего. -/
theorem variance_second_moment (p : FiniteLaw Ω) (y : Ω → ℝ) :
    variance p y = expectation p (fun ω => (y ω) ^ 2) - (expectation p y) ^ 2 := by
  sorry

/-- Ожидаемая квадратичная ошибка постоянного прогноза состоит из дисперсии
мощности и квадрата отклонения прогноза от математического ожидания. -/
theorem constant_prediction_risk (p : FiniteLaw Ω) (y : Ω → ℝ) (c : ℝ) :
    expectation p (fun ω => (c - y ω) ^ 2) =
      variance p y + (c - expectation p y) ^ 2 := by
  sorry

end
end MLDrill.Statistics
