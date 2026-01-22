# /bin/bash

source /mnt/innovator/miniconda3/etc/profile.d/conda.sh
conda activate astro

cd /mnt/innovator/code/wangcong/Evaluation/AstroVisBench/generate_code

export TF_ENABLE_ONEDNN_OPTS=0
export OPENAI_API_KEY="sk-123456"
export OPENAI_BASE_URL="http://0.0.0.0:23333/v1"

rm /mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_eval_results.json
rm /mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_eval_results_*.json
rm /mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_output.json

echo "Generating AstroVisBench evaluation responses..."
python generate_code.py \
/mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_queries.json \
/mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_eval_results.json \
Qwen3 \
OA \
--generate-pro-only # Only complete the processing sections


cd ../
echo "Split the generated responses into separate files..."
python split_queries.py \
/mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_eval_results.json \
/mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_eval_results_ \
27 \


export OMP_NUM_THREADS=1
export MKL_NUM_THREADS=1
export OPENBLAS_NUM_THREADS=1
echo "Generation completed. Starting evaluation..."
/usr/local/mpi/bin/mpirun --oversubscribe --allow-run-as-root -np 27 \
/mnt/innovator/miniconda3/envs/astro/bin/python \
/mnt/innovator/code/wangcong/Evaluation/AstroVisBench/exec_bench.py \
/mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_eval_results_ \
/mnt/innovator/data/wangcong/data/astrovisbench/bench_environment \
--true-cache /mnt/innovator/data/wangcong/data/astrovisbench/gt_processing_cache \
--gen-cache /mnt/innovator/data/wangcong/.astrocache/gen_cache \
--vis-cache /mnt/innovator/data/wangcong/.astrocache/vis_cache \
--outfile /mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_output \
--temp-caching \
--min-diff-only \
--run-all \
--MPI \

python combine.py /mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_output



python aggregate_results.py \
/mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_output_merged.json \
/mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_final_results.json \


# /mnt/innovator/miniconda3/envs/astro/bin/python \
# /mnt/innovator/code/wangcong/Evaluation/AstroVisBench/exec_bench.py \
# /mnt/innovator/data/wangcong/temp/astrovisbench/astrovisbench_eval_results_0.json \
# /mnt/innovator/data/wangcong/data/astrovisbench/bench_environment \
# --true-cache /mnt/innovator/data/wangcong/data/astrovisbench/gt_processing_cache \
# --gen-cache /mnt/innovator/data/wangcong/.astrocache/gen_cache \
# --vis-cache /mnt/innovator/data/wangcong/.astrocache/vis_cache \
# --outfile /mnt/innovator/data/wangcong/temp/astrovisbench/debug_test.json \
# --skip-test

# qwen3 30a3 base {'per_success_pro': 0.024009603841536616}
# s1 8B base  {'per_success_pro': 0.016339869281045753}
# qwen3 8B base {'per_success_pro': 0.017146776406035666}
# qwen3 30a3 instruct {'per_success_pro': 0.036944270507201005}

