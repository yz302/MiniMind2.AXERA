---
license: apache-2.0
language:
- en
base_model:
- jingyaogong/MiniMind2
pipeline_tag: text-generation
library_name: transformers
tags:
- llama
- Int8
---


# MiniMind2-Int8

This version of MiniMind2-Int8 has been converted to run on the Axera NPU using **w8a16** quantization.

This model has been optimized with the following LoRA: 

Compatible with Pulsar2 version: 4.2

## Convert tools links:

For those who are interested in model conversion, you can try to export axmodel through the original repo :
https://huggingface.co/jingyaogong/MiniMind2

[Pulsar2 Link, How to Convert LLM from Huggingface to axmodel](https://pulsar2-docs.readthedocs.io/en/latest/appendix/build_llm.html) 

[AXera NPU LLM Runtime](https://github.com/AXERA-TECH/ax-llm) 


## Support Platform

- AX650
  - [M4N-Dock(爱芯派Pro)](https://wiki.sipeed.com/hardware/zh/maixIV/m4ndock/m4ndock.html)
  - [M.2 Accelerator card](https://axcl-docs.readthedocs.io/zh-cn/latest/doc_introduction.html)
- AX630C
  - *developing*

|Chips|w8a16|
|--|--|
|AX650| 102  tokens/s |

## How to use

Download all files from this repository to the device

```
root@ax650:/mnt/qtang/llm-test/qwen3-0.6b# tree -L 1
.
|-- main_ax650
|-- main_axcl_aarch64
|-- main_axcl_x86
|-- post_config.json
|-- qwen2.5_tokenizer
|-- qwen3-0.6b-ax650
|-- qwen3_tokenizer
|-- qwen3_tokenizer_uid.py
|-- run_qwen3_0.6b_int8_ctx_ax650.sh
|-- run_qwen3_0.6b_int8_ctx_axcl_aarch64.sh
`-- run_qwen3_0.6b_int8_ctx_axcl_x86.sh
```

#### Start the Tokenizer service

Install requirement

```
pip install transformers jinja2
```

```
root@ax650:/mnt/qtang/llm-test/qwen3-0.6b# python3 qwen3_tokenizer_uid.py
None of PyTorch, TensorFlow >= 2.0, or Flax have been found. Models won't be available and only tokenizers, configuration and file/data utilities can be used.
Server running at http://0.0.0.0:12345
```

#### Inference with AX650 Host, such as M4N-Dock(爱芯派Pro) or AX650N DEMO Board

Open another terminal and run `run_qwen3_0.6b_int8_ctx_ax650.sh`

```


```

#### Inference with M.2 Accelerator card

[What is M.2 Accelerator card?](https://axcl-docs.readthedocs.io/zh-cn/latest/doc_introduction.html), Show this DEMO based on Raspberry PI 5.

```

```
