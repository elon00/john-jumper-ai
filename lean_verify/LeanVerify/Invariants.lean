import LeanVerify.Transitions
namespace LeanVerify
def john_jumper_aiCurvePrice (supply : Nat) : Nat :=
  john_jumper_aiInitialPrice + john_jumper_aiSlope * supply
end LeanVerify
