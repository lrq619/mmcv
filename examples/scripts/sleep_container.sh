#!/bin/bash
set +x
source "examples/scripts/config.sh"

WORKER_COUNT=1
# 替换为mos uri
NEBULA_MODEL=""
ENTRY_FILE="examples/scripts/sleep_container.py"

SKIP_OLD_LOG_PROBS=True
NVTE_TORCH_COMPILE=0

CONFIG_PATH=$(basename $(dirname $0))
JOB_NAME='agentic_pipeline_debug'
REQUIREMENTS_FILE_NAME='requirements_torch280_vllm.txt'

mdl_args="--queue=${QUEUE} \
        --entry=${ENTRY_FILE} \
        --worker_count=${WORKER_COUNT}  \
        --file.cluster_file=examples/scripts/cluster.json \
        --oss_access_id=${OSS_ACCESS_ID} \
        --oss_access_key=${OSS_ACCESS_KEY} \
        --oss_bucket=${OSS_BUCKET} \
        --oss_endpoint=${OSS_ENDPOINT} \
        --job_name=${JOB_NAME} \
        --algo_name=pytorch280 \
        --requirements_file_name=${REQUIREMENTS_FILE_NAME} \
        --oss_appendable=true \
        --_NEBULA_MODEL=${NEBULA_MODEL} \
        --nebula_model=${NEBULA_MODEL} \
        "
if [ -n "${OPENLM_TOKEN}" ]; then
    mdl_args="${mdl_args} --env=OPENLM_TOKEN=${OPENLM_TOKEN},SKIP_OLD_LOG_PROBS=${SKIP_OLD_LOG_PROBS},NVTE_TORCH_COMPILE=${NVTE_TORCH_COMPILE}"
fi

nebulactl run mdl --user_params="${args}" $mdl_args
