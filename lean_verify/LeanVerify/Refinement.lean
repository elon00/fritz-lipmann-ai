import LeanVerify.Correctness
namespace LeanVerify
def fritz_lipmann_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (fritz_lipmann_aiDisburse fritz_lipmann_aiInitReserve 7 200).isSome = true := by decide
example : fritz_lipmann_aiDisburse fritz_lipmann_aiInitReserve 9 200 = none := by decide
example : fritz_lipmann_aiDisburse fritz_lipmann_aiInitReserve 7 600 = none := by decide
end LeanVerify
