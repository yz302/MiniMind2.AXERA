./main_axcl_aarch64 \
--system_prompt "You are MinMind2, created by alibaba. You are a helpful assistant." \
--template_filename_axmodel "minimind2-ax650/llama_p128_l%d_together.axmodel" \
--axmodel_num 16 \
--url_tokenizer_model "http://127.0.0.1:12345" \
--filename_post_axmodel minimind2-ax650/llama_post.axmodel \
--filename_tokens_embed minimind2-ax650/model.embed_tokens.weight.bfloat16.bin \
--tokens_embed_num 6400 \
--tokens_embed_size 768 \
--use_mmap_load_embed 1 \
--live_print 1 \
--devices 0

# --kvcache_path /home/axera/ax-llm/build/kvcache_yuanqi \
# --tokenizer_type 2 \