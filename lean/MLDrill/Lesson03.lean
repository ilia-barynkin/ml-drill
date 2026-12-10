import MLDrill.Lesson02

/-!
# 03. Масштаб, подобранный на train

Один столбец признаков задаётся функцией `x : Fin n → ℝ`. Контракт
`FitsColumn` связывает границы с конкретными строками обучения.
Функция `scaleValue` применяет уже выбранные границы к одному числу.
Одинаковые нижняя и верхняя границы означают постоянный признак.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

def FitsColumn {n : ℕ} (x : Fin n → ℝ) (lo hi : ℝ) : Prop :=
  (∀ i, lo ≤ x i ∧ x i ≤ hi) ∧ (∃ i, x i = lo) ∧ (∃ i, x i = hi)

def scaleValue (lo hi v : ℝ) : ℝ :=
  if lo = hi then 0 else (v - lo) / (hi - lo)

/-- Любые две пары наблюдаемых экстремумов одного столбца совпадают. -/
theorem bounds_unique {n : ℕ} (x : Fin n → ℝ) {lo hi lo' hi' : ℝ}
    (h : FitsColumn x lo hi) (h' : FitsColumn x lo' hi') :
    lo = lo' ∧ hi = hi' := by
  sorry

/-- Каждое значение обучающего столбца после преобразования лежит в [0, 1].
Утверждение охватывает и постоянный столбец. -/
theorem train_column_in_unit_interval {n : ℕ} (x : Fin n → ℝ) {lo hi : ℝ}
    (h : FitsColumn x lo hi) (i : Fin n) :
    0 ≤ scaleValue lo hi (x i) ∧ scaleValue lo hi (x i) ≤ 1 := by
  sorry

/-- Сравни два случая на новом наблюдении. Постоянный обучающий столбец
всегда даёт ноль. Над верхней границей непостоянного результат больше единицы. -/
theorem constant_or_extrapolated (lo hi v : ℝ) :
    scaleValue lo lo v = 0 ∧
    (lo < hi → hi < v → 1 < scaleValue lo hi v) := by
  sorry

end
end MLDrill
