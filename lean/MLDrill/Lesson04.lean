import MLDrill.Lesson02

/-!
# 04. Аффинная модель

`Point` хранит два признака в порядке столбцов данных. Прогноз принимает
признаки, уже приведённые к шкале обучения. В `Params` первые два числа
задают изменение прогноза при единичном приращении соответствующего признака,
последнее число — прогноз в начале координат.
-/

set_option autoImplicit false

namespace MLDrill

structure Point where
  x₀ : ℝ
  x₁ : ℝ

structure Params where
  w₀ : ℝ
  w₁ : ℝ
  b : ℝ

noncomputable def predict (p : Params) (x : Point) : ℝ :=
  p.w₀ * x.x₀ + p.w₁ * x.x₁ + p.b

/-- Вырази разность двух прогнозов через разности координат. -/
theorem predict_difference (p : Params) (x z : Point) :
    predict p z - predict p x = p.w₀ * (z.x₀ - x.x₀) + p.w₁ * (z.x₁ - x.x₁) := by
  sorry

/-- Совпадение прогнозов двух моделей в трёх заданных точках достаточно
для совпадения всех трёх параметров. -/
theorem parameters_identifiable (p q : Params)
    (h₀ : predict p ⟨0, 0⟩ = predict q ⟨0, 0⟩)
    (h₁ : predict p ⟨1, 0⟩ = predict q ⟨1, 0⟩)
    (h₂ : predict p ⟨0, 1⟩ = predict q ⟨0, 1⟩) :
    p = q := by
  sorry

end MLDrill
