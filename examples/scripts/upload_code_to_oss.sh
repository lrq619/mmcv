OSS_ACCESS_ID="<your-oss-access-id>"
OSS_ACCESS_KEY="<your-oss-access-key-secret>"
OSS_ENDPOINT="cn-hangzhou.oss.aliyuncs.com"

LOCAL_DIR=$(dirname "$(dirname "$(dirname "$0")")")
REPO_NAME=$(basename $(dirname $(dirname $(dirname $(realpath "$0")))))

tar_file_name="package_codes.tar.gz"
OSS_CODES_DIR="oss://rlhf/xianliu/codes/${REPO_NAME}"


ossutilmac64 config -e $OSS_ENDPOINT -i $OSS_ACCESS_ID -k $OSS_ACCESS_KEY -L CH
ossutilmac64 rm -rf "$OSS_CODES_DIR"

tar -czf "/tmp/$tar_file_name" --exclude='2_reward_time' --exclude='plot' --exclude='assets' --exclude='0_reward_test' --exclude='.git' --exclude='.idea' --exclude='docs' --exclude='blogs' --exclude='.venv' "$LOCAL_DIR"/

ossutilmac64 cp "/tmp/$tar_file_name" "$OSS_CODES_DIR/${tar_file_name}" --update --jobs 10
ossutilmac64 set-acl "$OSS_CODES_DIR/${tar_file_name}" public-read
ossutilmac64 cp -r "./examples/scripts/update_code_from_oss.sh" "$OSS_CODES_DIR/update_code_from_oss.sh" --update

rm -rf "/tmp/$tar_file_name"