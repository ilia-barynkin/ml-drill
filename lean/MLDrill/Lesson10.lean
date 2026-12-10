import MLDrill.Lesson03
import MLDrill.Lesson09

/-!
# 10. Замороженная модель и тестовый отчёт

`Batch` содержит сырые признаки и измерения мощности. Поля `Report`
хранят шкалу, выбранный индекс кандидата, модель и две ошибки на тесте.
Индекс однозначно задаёт размер шага через общий массив rates. Предикат
`RunSpec` описывает, из каких данных получено каждое поле отчёта.
-/

set_option autoImplicit false

namespace MLDrill

noncomputable section

structure Batch (n : ℕ) where
  raw : Fin n → Point
  y : Fin n → ℝ

structure Scale where
  low : Point
  high : Point

def FitsScale {n : ℕ} (t : Batch n) (s : Scale) : Prop :=
  FitsColumn (fun i => (t.raw i).x₀) s.low.x₀ s.high.x₀ ∧
  FitsColumn (fun i => (t.raw i).x₁) s.low.x₁ s.high.x₁

def scaled {n : ℕ} (s : Scale) (t : Batch n) (i : Fin n) : Point :=
  ⟨scaleValue s.low.x₀ s.high.x₀ (t.raw i).x₀,
   scaleValue s.low.x₁ s.high.x₁ (t.raw i).x₁⟩

structure Report (k : ℕ) where
  scale : Scale
  chosen : Fin k
  model : Params
  modelMSE : ℝ
  baselineMSE : ℝ

def RunSpec {a b c k : ℕ} (t : Batch a) (v : Batch b) (u : Batch c)
    (rates : Fin k → ℝ) (steps : ℕ) (r : Report k) : Prop :=
  0 < a ∧ 0 < b ∧ 0 < c ∧
  FitsScale t r.scale ∧
  FirstMin (validationLoss (scaled r.scale t) t.y (scaled r.scale v) v.y rates steps) r.chosen ∧
  r.model = fit (scaled r.scale t) t.y (rates r.chosen) steps ∧
  r.modelMSE = risk (scaled r.scale u) u.y r.model ∧
  r.baselineMSE = mse (fun _ => mean t.y) u.y

/-- Два эксперимента совпадают на train и validation. При любых двух
тестовых блоках даже разной длины шкала, выбранный индекс и модель совпадают. -/
theorem test_independent_parameters {a b c d k : ℕ}
    (t : Batch a) (v : Batch b) (u : Batch c) (u' : Batch d)
    (rates : Fin k → ℝ) (steps : ℕ) (r r' : Report k)
    (h : RunSpec t v u rates steps r) (h' : RunSpec t v u' rates steps r') :
    r.scale = r'.scale ∧ r.chosen = r'.chosen ∧ r.model = r'.model := by
  sorry

/-- Тестовая ошибка базовой модели складывается из разброса целей внутри
теста и квадрата разности средних train и test. -/
theorem baseline_test_decomposition {a b c k : ℕ}
    (t : Batch a) (v : Batch b) (u : Batch c) (rates : Fin k → ℝ)
    (steps : ℕ) (r : Report k) (h : RunSpec t v u rates steps r) :
    r.baselineMSE = mse (fun _ => mean u.y) u.y + (mean t.y - mean u.y) ^ 2 := by
  sorry

end
end MLDrill
