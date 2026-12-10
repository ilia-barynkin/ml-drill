import MLDrill.Lesson09
import Mathlib.Data.Fintype.Card

/-!
# 11. Ближайший сосед и ошибки классификации

Ученик доказывает свойства правила 1-NN для бинарной метки. Расстояния уже вычислены
в одной шкале. Индексы `Fin n` соответствуют порядку наблюдений в train.
-/

set_option autoImplicit false

namespace MLDrill.Lesson11

/-- Квадрат расстояния между двумя точками в общей шкале. -/
noncomputable def sqDist (a b : Point) : ℝ := (a.x₀ - b.x₀)^2 + (a.x₁ - b.x₁)^2

/-- 1. Запрос совпадает с обучающей точкой k. Если все дубликаты этой точки имеют
одинаковую метку, то классификатор воспроизводит метку k. Предикат первого
минимума `FirstMin` взят из урока 09. -/
theorem exact_on_consistent_point {n : ℕ} (x : Fin n → Point) (label : Fin n → Bool)
    (j k : Fin n) (hj : FirstMin (fun i => sqDist (x i) (x k)) j)
    (consistent : ∀ i, x i = x k → label i = label k) :
    label j = label k := by
  sorry

/-- 2. Выбранная метка совпадёт с меткой образца k, если каждый образец другого
класса строго дальше, чем k. Сам k может оказаться не первым и даже не ближайшим. -/
theorem label_of_separation {n : ℕ} (d : Fin n → ℝ) (label : Fin n → Bool)
    (j k : Fin n) (hj : FirstMin d j)
    (hsep : ∀ i, label i ≠ label k → d k < d i) :
    label j = label k := by
  sorry

/-- Число строк с заданной парой «фактическая метка, предсказанная метка». -/
def cell {n : ℕ} (truth predicted : Fin n → Bool) (actual forecast : Bool) : ℕ :=
  (Finset.univ.filter fun i => truth i = actual ∧ predicted i = forecast).card

/-- 3. Четыре ячейки матрицы ошибок учитывают каждое наблюдение ровно один раз. -/
theorem four_cells_total {n : ℕ} (truth predicted : Fin n → Bool) :
    cell truth predicted true true + cell truth predicted false true +
      cell truth predicted false false + cell truth predicted true false = n := by
  sorry

end MLDrill.Lesson11
