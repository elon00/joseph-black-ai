import LeanVerify.Correctness
namespace LeanVerify
def joseph_black_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (joseph_black_aiDisburse joseph_black_aiInitReserve 7 200).isSome = true := by decide
example : joseph_black_aiDisburse joseph_black_aiInitReserve 9 200 = none := by decide
example : joseph_black_aiDisburse joseph_black_aiInitReserve 7 600 = none := by decide
end LeanVerify
