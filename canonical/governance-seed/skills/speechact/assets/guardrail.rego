package speechact.guardrail

import future.keywords.if

default allow := false

# Auto-allow read-only Assertives
allow if {
    input.speech_act == "ASSERTIVE"
    input.felicity.read_only_verified == true
}

# Auto-allow Declarations ONLY inside isolated sandboxes
allow if {
    input.speech_act == "DECLARATION"
    input.environment == "ephemeral_sandbox"
    input.felicity.schema_valid == true
}

# Production Declarations require verified human principal sign-off
allow if {
    input.speech_act == "DECLARATION"
    input.environment == "production"
    input.felicity.schema_valid == true
    input.felicity.dry_run_attached == true
    input.principal_authorization.approved == true
    input.principal_authorization.signature != ""
}
