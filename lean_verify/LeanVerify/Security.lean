import LeanVerify.Invariants
namespace LeanVerify
theorem lootx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lootxMint st amt val = none := by
  simp [lootxMint, hLock]

theorem lootx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lootxUnitCostWei) : lootxMint st amt val = none := by
  unfold lootxMint
  simp [Nat.not_le_of_lt hUnder]

theorem lootx_zero_owner_rejected (st : ContractState) :
    lootxAcceptOwner st 0 = none := by
  simp [lootxAcceptOwner]
end LeanVerify
