#!/bin/bash

# ============================================================================
# pre-push gate: is the pushed tree stamped as having passed the local gate?
#
# Thin delegate to the shared tool in ~/src/utils. The pre-push stage used to
# re-run every suite (10+ min under the resource cap); now finish_auto.sh's
# gate leaves a receipt (the tree hash) and this only compares against it.
#
# Usage:
#   scripts/check_gate_stamp.sh check   # pre-commit's pre-push stage (~1 s)
#   scripts/check_gate_stamp.sh full    # the old pre-push suites, then stamp
# ============================================================================

set -euo pipefail

readonly SHARED_GATE="${UTILS_ROOT:-$HOME/src/utils}/scripts/gate_stamp.sh"
readonly LOCAL_GATE="$(dirname "$0")/gate_stamp_local.sh"

main() {
    local gate=""
    if [[ -x "$LOCAL_GATE" ]]; then
        gate="$LOCAL_GATE"
    elif [[ -x "$SHARED_GATE" ]]; then
        gate="$SHARED_GATE"
    else
        echo "Error: gate-stamp tool not found at $LOCAL_GATE or $SHARED_GATE" >&2
        exit 1
    fi

    exec bash "$gate" "$@"
}

main "$@"
