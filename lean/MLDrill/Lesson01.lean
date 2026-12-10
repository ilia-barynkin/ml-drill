import Mathlib.Data.List.TakeDrop

/-!
# 01. Хронологическое разбиение

Порядок списка совпадает с порядком измерений. `a` и `b` — количества строк
для обучения и выбора гиперпараметров. Тест начинается после обеих частей.
Свойства относятся к позициям строк, поэтому одинаковые значения могут
встречаться в разных частях.
-/

set_option autoImplicit false

namespace MLDrill

variable {α : Type*}

def trainPart (a : ℕ) (rows : List α) := rows.take a

def validPart (a b : ℕ) (rows : List α) := (rows.drop a).take b

def testPart (a b : ℕ) (rows : List α) := rows.drop (a + b)

/-- Присоединение трёх частей восстанавливает исходные строки в исходном порядке. -/
theorem split_reconstructs (rows : List α) (a b : ℕ) :
    trainPart a rows ++ validPart a b rows ++ testPart a b rows = rows := by
  sorry

/-- При допустимых границах все части имеют назначенную длину, последняя непуста. -/
theorem split_sizes (rows : List α) {a b : ℕ}
    (ha : 0 < a) (hb : 0 < b) (hroom : a + b < rows.length) :
    (trainPart a rows).length = a ∧ (validPart a b rows).length = b ∧
    (testPart a b rows).length = rows.length - (a + b) ∧
    (trainPart a rows).length > 0 ∧ (validPart a b rows).length > 0 ∧
    (testPart a b rows).length > 0 := by
  sorry

/-- Дополнительные измерения в конце истории сохраняют первые два блока. -/
theorem split_stable_under_append (rows extra : List α) (a b : ℕ)
    (hlen : a + b ≤ rows.length) :
    trainPart a (rows ++ extra) = trainPart a rows ∧
    validPart a b (rows ++ extra) = validPart a b rows := by
  sorry

end MLDrill
