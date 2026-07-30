REPO_NAME=$(basename $(dirname $(realpath "$0")))

CODE_TAR_FILE="/data/oss_bucket_0/pumpkin/codes/${REPO_NAME}/package_codes.tar.gz"
CODE_DIR="/checkpoint/binary/${REPO_NAME}"
mkdir -p "${CODE_DIR}"

tar --warning=no-unknown-keyword --overwrite -xzf "${CODE_TAR_FILE}" -C "${CODE_DIR}"
source ~/.bashrc
