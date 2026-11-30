source /tmp/snap >/dev/null 2>&1 || true
export AI_AGENT="${AI_AGENT:-hermes-agent}" HERMES_AGENT="${HERMES_AGENT:-true}"
export GIT_PAGER="${GIT_PAGER:-cat}" PAGER="${PAGER:-cat}"
builtin cd -- '/c/x' || exit 126
eval 'echo hi

__hermes_rc=$? __hermes_ps=("${PIPESTATUS[@]}"); (exit $__hermes_rc) && :'
__hermes_ec=$?
umask 077
__hermes_snap_tmp=$(mktemp /tmp/snap.tmp.XXXX) && { { ( unset ${!HERMES_SESSION_*} ${!HERMES_CRON_AUTO_DELIVER_*} AI_AGENT HERMES_AGENT HERMES_DELEGATED_CHILD_CONTEXT HERMES_CRON_SESSION ${!HERMES_RPC_*} HERMES_KERNEL_DIR HERMES_UI_SESSION_ID 2>/dev/null; builtin export -n SHELLOPTS BASHOPTS 2>/dev/null; export -p; ) || true; } >| "$__hermes_snap_tmp" && mv -f "$__hermes_snap_tmp" /tmp/snap; } 2>/dev/null || rm -f "$__hermes_snap_tmp" 2>/dev/null || true
printf '\n__PIPE__%s__PIPE__\n' "${__hermes_ps[*]-}"
printf '\n__CWD__%s__CWD__\n' "$(pwd -P)"
exit $__hermes_ec