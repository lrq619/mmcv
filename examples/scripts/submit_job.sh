#!/bin/bash
set +x

workdir=$(cd $(dirname $0)/../scripts; pwd)
source $workdir/config.sh

# sh examples/scripts/submit_job.sh 4 examples/scripts/sleep.sh debug
# sh examples/scripts/submit_job.sh 1 examples/redundant_nebula/run_frozenlake_metrics.sh pipeline

# 参数顺序：
# $1: WORLD_SIZE
# $2: run.sh (user_params)
# $3: MODE (可选，默认 debug, 可选值: debug, pipeline)

QUEUE="cipp_algo_l20x"
WORLD_SIZE=$1
MODE=${3:-debug}

if [ "$MODE" == "pipeline" ]; then
    entry_file=examples/scripts/run_pipeline.sh
    echo "Running in PIPELINE mode"
else
    entry_file=examples/scripts/run_debug_instance.sh
    echo "Running in DEBUG mode"
fi

chmod +x $entry_file

job_dir=$(echo "$2" | sed 's:.*/\([^/]*\)/[^/]*$:\1:')

JOB_NAME="ROLLTwin-Pipeline"
NEBULA_PROJECT="alimama_nebula2"
# NEBULA_PROJECT="nebula_trial"

# shellcheck disable=SC2086
echo ${JOB_NAME}
echo "${entry_file}"
echo "${WORLD_SIZE}"

mdl_args="--queue=${QUEUE} \
        --entry=${entry_file} \
        --user_params="$2" \
        --nebula_project=${NEBULA_PROJECT} \
        --worker_count=${WORLD_SIZE}  \
        --file.cluster_file=examples/scripts/cluster.json \
        --oss_access_id=${OSS_ACCESS_ID} \
        --oss_access_key=${OSS_ACCESS_KEY} \
        --oss_bucket=${OSS_BUCKET} \
        --oss_endpoint=${OSS_ENDPOINT} \
        --custom_docker_image=reg.docker.alibaba-inc.com/mdl/roll_cu124_torch260_vllm:latest \
        --job_name=${JOB_NAME} \
        "

    mdl_args="${mdl_args} --env=OPENLM_TOKEN=${OPENLM_TOKEN}"
echo ${mdl_args}

nebulactl run mdl $mdl_args
