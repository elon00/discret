import LeanVerify.Correctness
namespace LeanVerify
def discretInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (discretMint discretInit 2 (2 * discretUnitCostWei)).isSome = true := by decide
example : discretMint { discretInit with locked := 2 } 1 discretUnitCostWei = none := by decide
example : discretAcceptOwner discretInit 0 = none := by decide
end LeanVerify
