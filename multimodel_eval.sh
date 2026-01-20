export HF_HUB_OFFLINE=1
export HF_DATASETS_CACHE="/mnt/innovator/code/yangboxue/lmms-eval/hf_datasets_cache"
export CUDA_VISIBLE_DEVICES=0,1,2,3,4,5,6,7

MODEL_PATH='/mnt/innovator/code/yangboxue/LLaVA-OneVision-1.5/checkpoints/stage_1.5_mid_training_llava_ov_8b_85M_1029_v1_iter_0077327_hf'

accelerate launch --num_processes=8 --main_process_port=11191 \
    -m lmms_eval \
    --model llava_onevision1_5 \
    --model_args pretrained=$MODEL_PATH,max_pixels=3240000 \
    --tasks ai2d \
    --batch_size 1 \
    --log_samples \
    --output_path ./logs/0115/ --verbosity=DEBUG \
    --limit 8
