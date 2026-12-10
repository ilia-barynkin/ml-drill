import MLDrill.Statistics.Moments

/-!
# Условное среднее и прогноз по режиму

`mode ω` — известный перед прогнозом режим устройства, например простой
или нагрузка. Каждому режиму можно назначить своё число ватт. Вероятность
режима получается сложением вероятностей всех его исходов. Для режима с
нулевой вероятностью условное среднее в этой записи принято равным нулю.
Это согласуется с делением на ноль в Lean.
-/

set_option autoImplicit false

namespace MLDrill.Statistics

noncomputable section

variable {Ω : Type*} [Fintype Ω] {k : ℕ}

def modeMass (p : FiniteLaw Ω) (mode : Ω → Fin k) (r : Fin k) : ℝ :=
  ∑ ω, if mode ω = r then p.mass ω else 0

def conditionalMean (p : FiniteLaw Ω) (mode : Ω → Fin k) (y : Ω → ℝ) (r : Fin k) : ℝ :=
  (∑ ω, if mode ω = r then p.mass ω * y ω else 0) / modeMass p mode r

def modeRisk (p : FiniteLaw Ω) (mode : Ω → Fin k) (y : Ω → ℝ) (f : Fin k → ℝ) : ℝ :=
  expectation p (fun ω => (f (mode ω) - y ω) ^ 2)

/-- Сколько стоит выбор произвольного прогноза f по сравнению с условным
средним? Вырази избыток ожидаемой ошибки через вероятности режимов. -/
theorem mode_risk_decomposition (p : FiniteLaw Ω) (mode : Ω → Fin k)
    (y : Ω → ℝ) (f : Fin k → ℝ) :
    modeRisk p mode y f = modeRisk p mode y (conditionalMean p mode y) +
      ∑ r, modeMass p mode r * (f r - conditionalMean p mode y r) ^ 2 := by
  sorry

/-- Охарактеризуй все оптимальные прогнозы. В каждом режиме с положительной
вероятностью значение определено однозначно, в остальных его можно выбирать. -/
theorem optimal_iff_conditional_mean (p : FiniteLaw Ω) (mode : Ω → Fin k)
    (y : Ω → ℝ) (f : Fin k → ℝ) :
    (∀ g, modeRisk p mode y f ≤ modeRisk p mode y g) ↔
      ∀ r, 0 < modeMass p mode r → f r = conditionalMean p mode y r := by
  sorry

end
end MLDrill.Statistics
