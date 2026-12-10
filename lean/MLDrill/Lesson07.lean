import MLDrill.Lesson06

/-!
# 07. Один шаг спуска

При положительном размере шага `η` движение идёт против градиента,
вычисленного в старой точке. Квадратичная потеря позволяет выразить
результат шага точно, в том числе когда шаг оказывается слишком большим.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

variable {n : ℕ}

def step (p g : Params) (η : ℝ) : Params := along p g (-η)

/-- Сколько теряет или выигрывает один полный шаг? Выведи точное
разложение по η. `predict g (x i)` здесь означает изменение прогноза на
строке i при единичном смещении параметров вдоль g. -/
theorem risk_after_step (hn : 0 < n) (x : Fin n → Point) (y : Fin n → ℝ)
    (p : Params) (η : ℝ) :
    let g := fullGradient x y p
    risk x y (step p g η) =
      risk x y p - η * paramDot g g + η ^ 2 * mean (fun i => (predict g (x i)) ^ 2) := by
  sorry

/-- Сохраняем веса и меняем только свободный член. При 0 < η < 1
ненулевой градиент по b гарантирует строгое уменьшение потери. -/
theorem intercept_step_decreases (hn : 0 < n) (x : Fin n → Point)
    (y : Fin n → ℝ) (p : Params) {η : ℝ} (hη₁ : 0 < η) (hη₂ : η < 1)
    (hg : (fullGradient x y p).b ≠ 0) :
    risk x y (step p ⟨0, 0, (fullGradient x y p).b⟩ η) < risk x y p := by
  sorry

end
end MLDrill
