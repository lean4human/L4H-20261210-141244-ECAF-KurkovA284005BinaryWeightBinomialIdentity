-- trureturing-ref: 75d35c90d23c9bb5f9d522d802d92a296e35395f
import Target
import D5.S1.Digit.KurkovWeightProductBinomial

theorem wishpool_solution : wishpool_target_prop := by
  have ha : ∀ t : ℕ,
      kurkovA284005 t = D5.S1.Digit.KurkovWeightProductBinomial.a t := by
    intro t
    induction t using Nat.strong_induction_on with
    | h t ih =>
      cases t with
      | zero => simp [kurkovA284005, D5.S1.Digit.KurkovWeightProductBinomial.a]
      | succ t =>
        rw [kurkovA284005, D5.S1.Digit.KurkovWeightProductBinomial.a]
        rw [ih ((t + 1) / 2) (by omega)]
        rfl
  intro m n
  simpa only [ha] using D5.S1.Digit.KurkovWeightProductBinomial.result m n
