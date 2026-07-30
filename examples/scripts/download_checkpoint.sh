#!/bin/bash
set +x

workdir=$(cd $(dirname $0); pwd)
source $workdir/config_external.sh
OSS_ENDPOINT="cn-hangzhou.oss.aliyuncs.com"

CKPT_DIR="exps/twin/frozenlake/FZ-Proxy-Training-Testing/models/actor_train-0/checkpoint-1"
LOCAL_DIR="/Users/pumpkin/Downloads/Project/TWIN/CKPT/checkpoint-1"

OSS_CODES_DIR="oss://rlhf/pumpkin/${CKPT_DIR}"
ossutilmac64 config -e $OSS_ENDPOINT -i $OSS_ACCESS_ID -k $OSS_ACCESS_KEY -L CH

echo "Downloading checkpoint from ${OSS_CODES_DIR} to ${LOCAL_DIR}"

ossutilmac64 cp -r "${OSS_CODES_DIR}/" "$LOCAL_DIR" --jobs 10

echo "Download to ${LOCAL_DIR} completed"
