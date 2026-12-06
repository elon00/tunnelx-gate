-- Grounded in tunnelx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tunnelx_gateUnitCostWei : Nat := 100000
def tunnelx_gateMaxCap : Nat := 10000
def tunnelx_gateDecimals : Nat := 18
inductive TunnelxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
