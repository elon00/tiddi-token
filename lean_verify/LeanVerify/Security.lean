import LeanVerify.Invariants
namespace LeanVerify
theorem tiddi_token_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tiddi_tokenMint st amt val = none := by
  simp [tiddi_tokenMint, hLock]

theorem tiddi_token_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tiddi_tokenUnitCostWei) : tiddi_tokenMint st amt val = none := by
  unfold tiddi_tokenMint
  simp [Nat.not_le_of_lt hUnder]

theorem tiddi_token_zero_owner_rejected (st : ContractState) :
    tiddi_tokenAcceptOwner st 0 = none := by
  simp [tiddi_tokenAcceptOwner]
end LeanVerify
