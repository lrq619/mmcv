REPO_NAME=$(basename $(dirname $(realpath "$0")))

CODE_TAR_FILE="/data/oss_bucket_0/xianliu/codes/${REPO_NAME}/package_codes.tar.gz"
CODE_DIR="/checkpoint/binary/${REPO_NAME}"
mkdir -p "${CODE_DIR}"

tar --warning=no-unknown-keyword --overwrite -xzf "${CODE_TAR_FILE}" -C "${CODE_DIR}"


cp /data/oss_bucket_0/zixing/agentic/.bashrc /root/.bashrc

source ~/.bashrc

if ! command -v tmux &> /dev/null; then
    sudo yum install tmux -y
    echo "tmux installed successfully."
fi