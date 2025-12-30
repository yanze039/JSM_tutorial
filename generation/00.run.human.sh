export CC=/usr/bin/gcc
export CXX=/usr/bin/g++
export PATH=/usr/bin:$PATH
export LD_LIBRARY_PATH=/usr/lib64:$LD_LIBRARY_PATH

export XDG_CACHE_HOME=/orcd/home/002/yanze039/orcd/pool/RNA_design/cache

export HF_HOME=/orcd/home/002/yanze039/orcd/pool/RNA_design/cache
export TRITON_CACHE_DIR=/orcd/home/002/yanze039/orcd/pool/RNA_design/cache
export TORCHINDUCTOR_CACHE_DIR=/orcd/home/002/yanze039/orcd/pool/RNA_design/cache
export LITDATA_CACHE_DIR=/orcd/home/002/yanze039/orcd/pool/RNA_design/cache

export OMP_NUM_THREADS=8
export MKL_NUM_THREADS=8
export MAKEFLAGS="-j8"
export CMAKE_BUILD_PARALLEL_LEVEL=8
export XDG_CACHE_HOME=/orcd/home/002/yanze039/orcd/pool/RNA_design/cache

export CUDA_VISIBLE_DEVICES=0
batch_size=5
batch_token_size=65536

for temperature in 1.0 0.9
do
# --> CHANGE BELOW IF NEEDED
HYDRA_FULL_ERROR=1 python -u -m 00_generate \
  "training.finetune_from='epoch=5-step=1309466.ckpt'" \
  +temperature=$temperature \
  +protein_sequences=example.yaml \
  +max_generating_length=8000 \
  +output_dir=generation_results_1000/temperature_$temperature \
  +num_batches=5 \
  +batch_size=200
# --> CHANGE ABOVE IF NEEDED
done
