TARGET_SRC_GITHUB=$1
TARGET_NAME=$2

sudo echo "Wiping previous-run artifacts"
sudo rm -rf ./local_run/.shellphish/
sudo rm -rf /shared/fuzzer_sync/*
docker rm -f $(docker ps -aq)
rm -rf /shared/docker-locks/*

echo "Starting Artiphishell!"

# Ask the user if they want to do a delta mode
echo "Do you want to run in DELTA mode?"
read -r DELTA_MODE

if [ "$DELTA_MODE" = "yes" ]; then
    echo "Which base commit you want to use?"
    read -r BASE_COMMIT
    echo "Which ref commit you want to use?"
    read -r REFERENCE_COMMIT
else
    DELTA_MODE="no"
    echo "Running in full mode (no diff info)"
fi


if [ "$DELTA_MODE" = "no" ]; then
EXTRA_ENV='-T patchery_smart -T patchery -T coverage_trace -T kumushi_delta_java -T quick_seed_delta -T submitter -T patchery_delta -T vuln_model_scan -T grammar_agent_explore_delta -T grammar_agent_explore -T grammar_guy_fuzz -T aflpp_cross_node_sync -T grammar_composer_run -T corpus_inference_trace -T corpus_inference_llm -T corpus_kickstart -T aflpp_trigger_upscale -T semgrep_analysis --global-script-env ARTIPHISHELL_CCACHE_DISABLE=1' CUSTOM_OSS_FUZZ_TARGETS_REPO=git@github.com:degrigis/artiphishell-ossfuzz-targets.git ./local_run/run_local.sh $1 $2
else
EXTRA_ENV='-T patchery -T patchery_smart -T coverage_trace -T kumushi_delta_java -T quick_seed_delta -T submitter -T patchery_delta -T vuln_model_scan -T grammar_agent_explore_delta -T grammar_agent_explore -T grammar_guy_fuzz -T aflpp_cross_node_sync -T grammar_composer_run -T corpus_inference_trace -T corpus_inference_llm -T corpus_kickstart -T aflpp_trigger_upscale -T semgrep_analysis --global-script-env ARTIPHISHELL_CCACHE_DISABLE=1' CUSTOM_OSS_FUZZ_TARGETS_REPO=git@github.com:degrigis/artiphishell-ossfuzz-targets.git ./local_run/run_local.sh $1 $2 "" $BASE_COMMIT $REFERENCE_COMMIT
fi
