import LeanVerify.Transitions
namespace LeanVerify
def joseph_black_aiCurvePrice (supply : Nat) : Nat :=
  joseph_black_aiInitialPrice + joseph_black_aiSlope * supply
end LeanVerify
