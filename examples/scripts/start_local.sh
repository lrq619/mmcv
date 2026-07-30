source ~/.bash_profile && conda activate rlhf

# enter into env 
# cd /checkpoint/binary 
# export PYTHONPATH=/checkpoint/binary/SWE-test

# 当前要注意 每次进入terminal 都要 cd /checkpoint/binary/roll-systemr-trace
# update code
# bash examples/scripts/upload_code_to_oss.sh
# bash /data/oss_bucket_0/bufei.gw/codes/agenticRL/update_code_from_oss.sh 
# cd /checkpoint/binary/agenticRL
# touch setup.py
# pip install -e .
# cp -r outp /data/oss_bucket_0/bufei.gw/roll_trace/