# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.1-base

# install custom nodes into comfyui (first node with --mode remote to fetch updated cache)
# No registry-verified custom nodes found in the workflow.
# The workflow contains unknown_registry nodes that have no aux_id (GitHub repo) and therefore could not be resolved automatically:
#  - LoadAndResizeImage (unknown_registry, no aux_id provided)
#  - GetImageSize (unknown_registry, no aux_id provided)
#  - ModelSamplingSD3 (unknown_registry, no aux_id provided)
#  - ModelSamplingSD3 (unknown_registry, no aux_id provided)
#  - ImageResizeKJv2 (unknown_registry, no aux_id provided)
#  - UNETLoader (unknown_registry, no aux_id provided)
#  - CompressImages (unknown_registry, no aux_id provided)
#  - UNETLoader (unknown_registry, no aux_id provided)
#  - LoadImage (unknown_registry, no aux_id provided)

# download models into comfyui
RUN comfy model download --url https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors --relative-path models/text_encoders --filename umt5_xxl_fp8_e4m3fn_scaled.safetensors
RUN comfy model download --url https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/vae/wan_2.1_vae.safetensors --relative-path models/vae --filename wan_2.1_vae.safetensors
RUN comfy model download --url https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/diffusion_models/wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors --relative-path models/diffusion_models --filename wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors
RUN comfy model download --url https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/diffusion_models/wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors --relative-path models/diffusion_models --filename wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors

# copy all input data (like images or videos) into comfyui (uncomment and adjust if needed)
# COPY input/ /comfyui/input/
