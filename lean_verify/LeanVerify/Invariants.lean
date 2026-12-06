import LeanVerify.Transitions
namespace LeanVerify
def martins_algorithmWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= martins_algorithmQuotaCap
end LeanVerify
