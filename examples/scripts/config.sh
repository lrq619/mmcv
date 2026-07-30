# 关于oss挂载详细参考手册：https://aliyuque.antfin.com/uxctvg/gh8c24/xmbycq#Rw6B3
## oss bucket挂载到本地的路径是/data/oss_bucket_0/
## 如果要访问原bucket中oss path为：oss://your_bucket/dir1/dir2/file_name的文件，
## 对应的本地挂载路径是：/data/oss_bucket_0/dir1/dir2/file_name

# OSS_ACCESS_ID="<your-oss-access-id>"
# OSS_ACCESS_KEY="<your-oss-access-key-secret>"
# OSS_ENDPOINT="oss-cn-hangzhou-internal.aliyuncs.com"
# OSS_BUCKET="rlhf"

OSS_ACCESS_ID="<your-oss-access-id>"
OSS_ACCESS_KEY="<your-oss-access-key-secret>"
OSS_BUCKET="rlhf"
OSS_ENDPOINT="cn-hangzhou.oss.aliyuncs.com"


# OSS_ACCESS_ID_2="<your-oss-access-id-2>"
# OSS_ACCESS_KEY_2="<your-oss-access-key-secret-2>"
# OSS_ENDPOINT_2="oss-cn-hangzhou-internal.aliyuncs.com"
# OSS_BUCKET_2="nebula-cv-hz2"

# set this when you use odps
#ODPS_PROJECT="nebula_ai_dev"
#ODPS_TABLE="odps://nebula_ai_dev/tables/data_insight_v1_4_new/tag=20240601"

# 如果你用到 OpenLM Datasets 请先申请 Token
# https://aliyuque.antfin.com/alimama-nebula/vbw69h/tkwsyrgee6rof6po
# OPENLM_TOKEN="<your-openlm-token>"

# 星云训练队列名
#QUEUE="ind_std_algo"
#QUEUE="pailitao_algo_high_a800"
# QUEUE="tbstars_hz_safety"
QUEUE="nebula_hz_test"
# QUEUE="nebula_ag88_test"
# QUEUE="nebula_test_l20x"
# QUEUE="nebula_inno_test"
# QUEUE="cipp_algo_l20x"
# QUEUE="alimama_k2_l20x"
# QUEUE="gul_rec_experience_L20X"
