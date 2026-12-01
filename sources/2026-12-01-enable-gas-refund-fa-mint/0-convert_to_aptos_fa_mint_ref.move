// Script hash: f527cc5e 
// Create and store the APT fungible asset MintRef used for gas refunds.
// This script MUST be run before enabling GAS_REFUND_FA_MINT.
script {
    use aptos_framework::aptos_governance;
    use aptos_framework::transaction_fee;

    fun main(proposal_id: u64) {
        let framework_signer = aptos_governance::resolve_multi_step_proposal(
            proposal_id,
            @0x1,
            vector[159u8,16u8,179u8,130u8,126u8,100u8,162u8,178u8,130u8,157u8,187u8,153u8,158u8,228u8,73u8,192u8,173u8,42u8,166u8,32u8,22u8,144u8,225u8,61u8,131u8,125u8,118u8,115u8,238u8,248u8,38u8,234u8,],
        );
        transaction_fee::convert_to_aptos_fa_mint_ref(&framework_signer);
    }
}
