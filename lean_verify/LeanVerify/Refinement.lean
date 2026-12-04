import LeanVerify.Correctness
namespace LeanVerify
def siloxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (siloxMint siloxInit 2 (2 * siloxUnitCostWei)).isSome = true := by decide
example : siloxMint { siloxInit with locked := 2 } 1 siloxUnitCostWei = none := by decide
example : siloxAcceptOwner siloxInit 0 = none := by decide
end LeanVerify
