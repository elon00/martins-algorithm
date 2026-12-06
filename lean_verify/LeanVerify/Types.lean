-- Grounded in martins-algorithm (main.py, agents/scanner_agent.py, agents/__init__.py, data/blockchain.py)
namespace LeanVerify
def martins_algorithmQuotaCap : Nat := 10000
def martins_algorithmEpochUnit : Nat := 100000
inductive MartinsAlgorithmStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
