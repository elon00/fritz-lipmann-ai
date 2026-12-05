import LeanVerify.Invariants
namespace LeanVerify
theorem fritz_lipmann_ai_curve_price_nonzero (supply : Nat) :
    fritz_lipmann_aiCurvePrice supply > 0 := by
  unfold fritz_lipmann_aiCurvePrice fritz_lipmann_aiInitialPrice
  omega

theorem fritz_lipmann_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : fritz_lipmann_aiDisburse st caller amt = none := by
  simp [fritz_lipmann_aiDisburse, hAuth]

theorem fritz_lipmann_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : fritz_lipmann_aiDisburse st caller amt = none := by
  unfold fritz_lipmann_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
