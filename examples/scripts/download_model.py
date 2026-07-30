from openlm_hub import repo_download 
import os
import time
start_time = time.time()
model_name = 'Qwen/Qwen3-VL-8B-Instruct'
loacl_dir = f'/tmp/models/Qwen/{model_name.split("/")[-1]}'
os.makedirs(loacl_dir, exist_ok=True)
dir = repo_download(model_name, local_dir=loacl_dir)
print(f"Download model {model_name} as {dir}.")
end_time = time.time()
print(f"Time taken: {end_time - start_time} seconds")