import LeanVerify.Invariants
namespace LeanVerify
theorem joseph_black_ai_curve_price_nonzero (supply : Nat) :
    joseph_black_aiCurvePrice supply > 0 := by
  unfold joseph_black_aiCurvePrice joseph_black_aiInitialPrice
  omega

theorem joseph_black_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : joseph_black_aiDisburse st caller amt = none := by
  simp [joseph_black_aiDisburse, hAuth]

theorem joseph_black_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : joseph_black_aiDisburse st caller amt = none := by
  unfold joseph_black_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
