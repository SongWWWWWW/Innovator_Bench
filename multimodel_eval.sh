export HF_HUB_OFFLINE=1
export HF_DATASETS_CACHE="/mnt/innovator/code/yangboxue/lmms-eval/hf_datasets_cache"
export CUDA_VISIBLE_DEVICES=0,1,2,3,4,5,6,7
export log_path="/mnt/innovator/data/wangcong/log/multimodel"

source /mnt/innovator/miniconda3/etc/profile.d/conda.sh
conda activate lmms

cd /mnt/innovator/code/yangboxue/lmms-eval

MODEL_PATH='/mnt/innovator/code/wenzichen/LLaVA-OneVision-1.5/TEST/LLaVA-OneVision-1.5-RL/experiments/checkpoints/root/0109_SFT_Stage1_44M_Mixed_AII_Sci_Data_V2_iter_0157285_sft_780K_hf-STAGE2-RL-GSPO/0109-trial1/default/epoch1epochstep1126globalstep6499'

accelerate launch --num_processes=8 --main_process_port=11191 \
    -m lmms_eval \
    --model llava_onevision1_5 \
    --model_args pretrained=$MODEL_PATH,max_pixels=3240000 \
    --tasks aime24_figures \
    --batch_size 1 \
    --log_samples \
    --output_path $log_path --verbosity=DEBUG \
    # --limit 8
