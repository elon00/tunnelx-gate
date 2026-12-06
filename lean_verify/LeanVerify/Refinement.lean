import LeanVerify.Correctness
namespace LeanVerify
def tunnelx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tunnelx_gateMint tunnelx_gateInit 2 (2 * tunnelx_gateUnitCostWei)).isSome = true := by decide
example : tunnelx_gateMint { tunnelx_gateInit with locked := 2 } 1 tunnelx_gateUnitCostWei = none := by decide
example : tunnelx_gateAcceptOwner tunnelx_gateInit 0 = none := by decide
end LeanVerify
