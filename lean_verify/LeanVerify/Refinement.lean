import LeanVerify.Correctness
namespace LeanVerify
def carbongreenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carbongreenMint carbongreenInit 2 (2 * carbongreenUnitCostWei)).isSome = true := by decide
example : carbongreenMint { carbongreenInit with locked := 2 } 1 carbongreenUnitCostWei = none := by decide
example : carbongreenAcceptOwner carbongreenInit 0 = none := by decide
end LeanVerify
