import MLDrill.Lesson08

/-!
# 09. Выбор размера шага на validation

`rates : Fin k → ℝ` — список кандидатов в порядке эксперимента.
`validationLoss` обучает на одних строках и измеряет MSE на других.
Обе группы признаков выражены в одной шкале обучения. Число шагов
у кандидатов одинаково. Порядок индексов определяет исход ничьей.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

def validationLoss {a b k : ℕ} (x : Fin a → Point) (y : Fin a → ℝ)
    (v : Fin b → Point) (z : Fin b → ℝ) (rates : Fin k → ℝ) (steps : ℕ)
    (i : Fin k) : ℝ := risk v z (fit x y (rates i) steps)

/-- Индекс первого минимума. У любого более раннего кандидата
ошибка должна быть строго больше. -/
def FirstMin {k : ℕ} (loss : Fin k → ℝ) (i : Fin k) : Prop :=
  (∀ j, loss i ≤ loss j) ∧ ∀ j, j < i → loss i < loss j

/-- В конечном непустом списке потерь существует ровно один индекс,
удовлетворяющий этому правилу, включая список с повторами. -/
theorem first_min_exists_unique {k : ℕ} (hk : 0 < k) (loss : Fin k → ℝ) :
    ∃! i, FirstMin loss i := by
  sorry

/-- Умножение всех значений validation MSE на общий положительный коэффициент
и добавление общей константы сохраняют выбранный индекс, в том числе при ничьей. -/
theorem selection_invariant {k : ℕ} (loss : Fin k → ℝ) (i : Fin k)
    {a : ℝ} (ha : 0 < a) (b : ℝ) :
    FirstMin (fun j => a * loss j + b) i ↔ FirstMin loss i := by
  sorry

/-- При нуле шагов все кандидаты стартуют и заканчивают в одной точке.
Правило выбора возвращает первый индекс, даже если значения rates различаются. -/
theorem zero_steps_pick_first {a b k : ℕ}
    (x : Fin a → Point) (y : Fin a → ℝ) (v : Fin b → Point) (z : Fin b → ℝ)
    (rates : Fin k → ℝ) (i : Fin k)
    (hi : FirstMin (validationLoss x y v z rates 0) i) : i.val = 0 := by
  sorry

end
end MLDrill
