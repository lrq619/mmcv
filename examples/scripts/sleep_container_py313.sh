#!/bin/bash
set +x
source "examples/scripts/config.sh"

WORKER_COUNT=1
# 替换为mos uri
NEBULA_MODEL=""
ENTRY_FILE="examples/sleep_container.py"

AI_SCHEDULE_URL="https://nebula-cv.oss-cn-zhangjiakou.aliyuncs.com/docker_image/ai_scheduler/ai_scheduler-0.10.20-py3-none-any.whl"
ENTRY="/checkpoint/binary/train_package/entry_uv.sh"
DOCKER_IMAGE="hub.docker.alibaba-inc.com/mdl/mdl0.6:user_cu131_gcc13_py3.13.12_torch2100_20260317003627"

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
        --requirements_file_name=${REQUIREMENTS_FILE_NAME} \
        --oss_appendable=true \
        --_NEBULA_MODEL=${NEBULA_MODEL} \
        --nebula_model=${NEBULA_MODEL} \
        --docker_image=${DOCKER_IMAGE} \
        --worker_command=exec sh -l $ENTRY --ai_scheduler_url=${AI_SCHEDULE_URL} \
        --scheduler_command=exec sh -l $ENTRY --ai_scheduler_url=${AI_SCHEDULE_URL} \
        --is_need_scheduler=true \
        "
if [ -n "${OPENLM_TOKEN}" ]; then
    mdl_args="${mdl_args} --env=OPENLM_TOKEN=${OPENLM_TOKEN},SKIP_OLD_LOG_PROBS=${SKIP_OLD_LOG_PROBS},NVTE_TORCH_COMPILE=${NVTE_TORCH_COMPILE}"
fi

nebulactl run mdl --user_params="${args}" $mdl_args
