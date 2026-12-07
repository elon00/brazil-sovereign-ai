import LeanVerify.Transitions
namespace LeanVerify
def brazil_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= brazil_sovereign_aiQuotaCap
end LeanVerify
