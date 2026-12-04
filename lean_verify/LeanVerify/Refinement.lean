import LeanVerify.Correctness
namespace LeanVerify
def reservInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reservMint reservInit 2 (2 * reservUnitCostWei)).isSome = true := by decide
example : reservMint { reservInit with locked := 2 } 1 reservUnitCostWei = none := by decide
example : reservAcceptOwner reservInit 0 = none := by decide
end LeanVerify
