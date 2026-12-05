import LeanVerify.Correctness
namespace LeanVerify
def zkrollInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkrollMint zkrollInit 2 (2 * zkrollUnitCostWei)).isSome = true := by decide
example : zkrollMint { zkrollInit with locked := 2 } 1 zkrollUnitCostWei = none := by decide
example : zkrollAcceptOwner zkrollInit 0 = none := by decide
end LeanVerify
