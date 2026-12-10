import MLDrill.Lesson07

/-!
# 08. Обучение за фиксированное число шагов

`epochs x y η k initial` обозначает k применений одного и того же
правила обучения. На каждом шаге меняется точка, в которой оценивается
градиент. `fit` проекта всегда начинает с трёх нулевых параметров.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

variable {n : ℕ}

def epochs (x : Fin n → Point) (y : Fin n → ℝ) (η : ℝ) (k : ℕ) (initial : Params) : Params :=
  (fun p => step p (fullGradient x y p) η)^[k] initial

def fit (x : Fin n → Point) (y : Fin n → ℝ) (η : ℝ) (k : ℕ) : Params :=
  epochs x y η k ⟨0, 0, 0⟩

/-- Остановка и продолжение с сохранёнными параметрами дают результат
одной серии шагов суммарной длины. -/
theorem training_resume (x : Fin n → Point) (y : Fin n → ℝ) (η : ℝ)
    (first more : ℕ) :
    fit x y η (first + more) = epochs x y η more (fit x y η first) := by
  sorry

/-- После преобразования двух постоянных столбцов каждый вход равен (0, 0).
Найди свободный член после k шагов и докажи, что веса остаются нулевыми.
Формула включает случай k = 0. -/
theorem intercept_only_trajectory (hn : 0 < n) (y : Fin n → ℝ) (η : ℝ) (k : ℕ) :
    fit (fun _ => ⟨0, 0⟩) y η k =
      ⟨0, 0, mean y * (1 - (1 - 2 * η) ^ k)⟩ := by
  sorry

end
end MLDrill
