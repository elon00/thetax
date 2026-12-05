import LeanVerify.Correctness
namespace LeanVerify
def thetaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thetaxMint thetaxInit 2 (2 * thetaxUnitCostWei)).isSome = true := by decide
example : thetaxMint { thetaxInit with locked := 2 } 1 thetaxUnitCostWei = none := by decide
example : thetaxAcceptOwner thetaxInit 0 = none := by decide
end LeanVerify
