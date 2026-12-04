import LeanVerify.Correctness
namespace LeanVerify
def spinorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spinorMint spinorInit 2 (2 * spinorUnitCostWei)).isSome = true := by decide
example : spinorMint { spinorInit with locked := 2 } 1 spinorUnitCostWei = none := by decide
example : spinorAcceptOwner spinorInit 0 = none := by decide
end LeanVerify
