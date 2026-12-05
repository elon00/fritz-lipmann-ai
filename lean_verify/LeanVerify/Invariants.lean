import LeanVerify.Transitions
namespace LeanVerify
def fritz_lipmann_aiCurvePrice (supply : Nat) : Nat :=
  fritz_lipmann_aiInitialPrice + fritz_lipmann_aiSlope * supply
end LeanVerify
