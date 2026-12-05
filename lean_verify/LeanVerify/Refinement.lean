import LeanVerify.Correctness
namespace LeanVerify
def tiddi_tokenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tiddi_tokenMint tiddi_tokenInit 2 (2 * tiddi_tokenUnitCostWei)).isSome = true := by decide
example : tiddi_tokenMint { tiddi_tokenInit with locked := 2 } 1 tiddi_tokenUnitCostWei = none := by decide
example : tiddi_tokenAcceptOwner tiddi_tokenInit 0 = none := by decide
end LeanVerify
