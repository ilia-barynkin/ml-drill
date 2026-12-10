import MLDrill.Lesson11

/-!
# 12. Два центра и шаг Ллойда

Центры и точки заданы в нормализованных координатах. Так как числа вещественные,
утверждения о монотонности относятся к точной арифметике. Индекс false обозначает
первый центр, true — второй.
-/

set_option autoImplicit false

namespace MLDrill.Lesson12

open scoped BigOperators

open MLDrill.Lesson11 (sqDist)

/-- Среднее по каждой координате группы; в задаче о центре группа непуста. -/
noncomputable def centroid {n : ℕ} (x : Fin n → Point) : Point :=
  ⟨(∑ i, (x i).x₀) / (n : ℝ), (∑ i, (x i).x₁) / (n : ℝ)⟩

/-- 1. Для фиксированной непустой группы среднее минимизирует сумму квадратов
расстояний среди всех положений её центра. -/
theorem centroid_minimizes {n : ℕ} (hn : 0 < n) (x : Fin n → Point) (c : Point) :
    (∑ i, sqDist (x i) (centroid x)) ≤ ∑ i, sqDist (x i) c := by
  sorry

/-- Цена для двух центров, когда для каждой точки задан номер группы. -/
noncomputable def assignedCost {n : ℕ} (x : Fin n → Point) (centers : Bool → Point)
    (group : Fin n → Bool) : ℝ := ∑ i, sqDist (x i) (centers (group i))

/-- Инерция относит каждую точку к ближайшему центру. -/
noncomputable def inertia {n : ℕ} (x : Fin n → Point) (centers : Bool → Point) : ℝ :=
  ∑ i, min (sqDist (x i) (centers false)) (sqDist (x i) (centers true))

/-- 2. При любых назначенных номерах групп инерция не превосходит их цены. -/
theorem inertia_le_assigned {n : ℕ} (x : Fin n → Point) (centers : Bool → Point)
    (group : Fin n → Bool) :
    inertia x centers ≤ assignedCost x centers group := by
  sorry

/-- 3. Пусть группы выбраны по ближайшему старому центру, а перемещение центров
не увеличило цену этих фиксированных групп. Тогда после повторного назначения
инерция также не возрастёт. Это связывает две операции одного шага Ллойда. -/
theorem lloyd_descent {n : ℕ} (x : Fin n → Point) (old next : Bool → Point)
    (group : Fin n → Bool)
    (nearest : ∀ i k, sqDist (x i) (old (group i)) ≤ sqDist (x i) (old k))
    (moved : assignedCost x next group ≤ assignedCost x old group) :
    inertia x next ≤ inertia x old := by
  sorry

end MLDrill.Lesson12
