import LeanVerify.Invariants
namespace LeanVerify
theorem tunnelx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tunnelx_gateMint st amt val = none := by
  simp [tunnelx_gateMint, hLock]

theorem tunnelx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tunnelx_gateUnitCostWei) : tunnelx_gateMint st amt val = none := by
  unfold tunnelx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem tunnelx_gate_zero_owner_rejected (st : ContractState) :
    tunnelx_gateAcceptOwner st 0 = none := by
  simp [tunnelx_gateAcceptOwner]
end LeanVerify
