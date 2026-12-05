import LeanVerify.Invariants
namespace LeanVerify
theorem john_jumper_ai_curve_price_nonzero (supply : Nat) :
    john_jumper_aiCurvePrice supply > 0 := by
  unfold john_jumper_aiCurvePrice john_jumper_aiInitialPrice
  omega

theorem john_jumper_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : john_jumper_aiDisburse st caller amt = none := by
  simp [john_jumper_aiDisburse, hAuth]

theorem john_jumper_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : john_jumper_aiDisburse st caller amt = none := by
  unfold john_jumper_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
