#!/bin/bash
set +x
source "examples/scripts/config_external.sh"

WORKER_COUNT=4
# 替换为mos uri
NEBULA_MODEL=""
ENTRY_FILE="examples/sleep_container.py"

SKIP_OLD_LOG_PROBS=True
NVTE_TORCH_COMPILE=0

CONFIG_PATH=$(basename $(dirname $0))
JOB_NAME='Twin_Train_ALFWorld_32B'

mdl_args="--queue=${QUEUE} \
        --entry=${ENTRY_FILE} \
        --worker_count=${WORKER_COUNT}  \
        --file.cluster_file=examples/scripts/cluster.json \
        --oss_access_id=${OSS_ACCESS_ID} \
        --oss_access_key=${OSS_ACCESS_KEY} \
        --oss_bucket=${OSS_BUCKET} \
        --oss_endpoint=${OSS_ENDPOINT} \
        --job_name=${JOB_NAME} \
        --algo_name=pytorch260 \
        --requirements_file_name=nebula_patch/requirements/${REQUIREMENTS_FILE_NAME} \
        --oss_appendable=true \
        --_NEBULA_MODEL=${NEBULA_MODEL} \
        --nebula_model=${NEBULA_MODEL} \
        "
if [ -n "${OPENLM_TOKEN}" ]; then
    mdl_args="${mdl_args} --env=OPENLM_TOKEN=${OPENLM_TOKEN},SKIP_OLD_LOG_PROBS=${SKIP_OLD_LOG_PROBS},NVTE_TORCH_COMPILE=${NVTE_TORCH_COMPILE}"
fi

nebulactl run mdl --user_params="${args}" $mdl_args
