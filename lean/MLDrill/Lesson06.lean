import MLDrill.Lesson05
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow

/-!
# 06. Полный градиент MSE

Остаток `res i` имеет знак «прогноз минус наблюдение». Компоненты
`fullGradient` соответствуют весам и свободному члену в том же порядке,
что и в `Params`. В задаче о производной `d` задаёт любое направление
изменения трёх параметров, а `t` — величину перемещения вдоль него.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

variable {n : ℕ}

def fullGradient (x : Fin n → Point) (y : Fin n → ℝ) (p : Params) : Params :=
  let res := fun i => predict p (x i) - y i
  ⟨2 * mean (fun i => res i * (x i).x₀),
   2 * mean (fun i => res i * (x i).x₁),
   2 * mean res⟩

def along (p d : Params) (t : ℝ) : Params :=
  ⟨p.w₀ + t * d.w₀, p.w₁ + t * d.w₁, p.b + t * d.b⟩

def paramDot (p d : Params) : ℝ := p.w₀ * d.w₀ + p.w₁ * d.w₁ + p.b * d.b

/-- Установи производную средней потери в любом направлении. Её значение
в исходной точке равно скалярному произведению градиента и направления. -/
theorem risk_has_directional_derivative (hn : 0 < n)
    (x : Fin n → Point) (y : Fin n → ℝ) (p d : Params) :
    HasDerivAt (fun t : ℝ => risk x y (along p d t))
      (paramDot (fullGradient x y p) d) 0 := by
  sorry

/-- Нулевой градиент по свободному члену эквивалентен совпадению среднего
прогноза со средним наблюдением. Остальные компоненты могут быть ненулевыми. -/
theorem intercept_stationary_iff (hn : 0 < n)
    (x : Fin n → Point) (y : Fin n → ℝ) (p : Params) :
    (fullGradient x y p).b = 0 ↔ mean (fun i => predict p (x i)) = mean y := by
  sorry

end
end MLDrill
