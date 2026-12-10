import MLDrill.Statistics.Moments

/-!
# Точность среднего двух независимых измерений

Оба измерения имеют закон `p` и используют одну и ту же функцию мощности
`y`. При независимых измерениях пара исходов (a, b) имеет вероятность
`p.mass a * p.mass b`. Эта модель допускает повторное выпадение одного
исхода. Оценивается неизвестное среднее распределения, а ошибка измеряется
по всем возможным парам показаний.
-/

set_option autoImplicit false

namespace MLDrill.Statistics

noncomputable section

variable {Ω : Type*} [Fintype Ω]

def iidPairExpectation (p : FiniteLaw Ω) (f : Ω → Ω → ℝ) : ℝ :=
  ∑ a, ∑ b, p.mass a * p.mass b * f a b

def pairMean (y : Ω → ℝ) (a b : Ω) : ℝ := (y a + y b) / 2

/-- Среднее двух показаний даёт несмещённую оценку. Усреднение этой оценки
по возможным парам возвращает среднее самого распределения. -/
theorem pair_mean_unbiased (p : FiniteLaw Ω) (y : Ω → ℝ) :
    iidPairExpectation p (pairMean y) = expectation p y := by
  sorry

/-- Квадратичная ошибка оценки среднего по двум независимым измерениям
в ожидании составляет половину дисперсии отдельного показания. -/
theorem pair_mean_squared_error (p : FiniteLaw Ω) (y : Ω → ℝ) :
    iidPairExpectation p (fun a b => (pairMean y a b - expectation p y) ^ 2) =
      variance p y / 2 := by
  sorry

end
end MLDrill.Statistics
