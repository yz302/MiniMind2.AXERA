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
  - coming soon

|Chips|w8a16|
|--|--|
|AX650| 90  tokens/s |

## How to use

Download all files from this repository to the device

```python
root@ax650:/home/yz/ax650/llm/MiniMind2# tree -L 1
.
|-- README.md
|-- config.json
|-- demo_api.jpg
|-- gradio_demo.py
|-- main_api
|-- main_ax650
|-- main_axcl_aarch64
|-- main_axcl_x86
|-- minimind2-ax650
|-- minimind2_tokenizer
|-- minimind2_tokenizer_uid.py
|-- post_config.json
|-- run_minimaind2_api.sh
|-- run_minimaind2_ctx_ax650.sh
|-- run_minimaind2_ctx_axcl_aarch64.sh
`-- run_minimaind2_ctx_axcl_x86.sh

```

#### Start the Tokenizer service

Install requirement

```
pip install transformers jinja2
```

```
root@ax650:/home/yz/ax650/llm/MiniMind2# python3 minimind2_tokenizer_uid.py 
Server running at http://0.0.0.0:12345
```

#### Inference with AX650 Host, such as M4N-Dock(爱芯派Pro) or AX650N DEMO Board

:warning:Open **another terminal** and run `sh run_minimaind2_ctx_ax650.sh`

```python
root@ax650:/home/yz/ax650/llm/MiniMind2# sh run_minimaind2_ctx_ax650.sh

```

#### Inference with M.2 Accelerator card

[What is M.2 Accelerator card?](https://axcl-docs.readthedocs.io/zh-cn/latest/doc_introduction.html), Show this DEMO based on Raspberry PI 5.

```python
(base) axera@raspberrypi:/home/yz/ax650/llm/MiniMind2 $ sh run_minimaind2_ctx_axcl_aarch64.sh
```

#### Inference via api

Start the Tokenizer service，Then start the api service，

```shell
root@ax650:/home/yz/ax650/llm/MiniMind2# sh run_minimaind2_api.sh 
```

Change the  gradio_demo.py   API_URL = "http://xx.xx.xx.xx:8000" (your AX650 Host IP)   Open **another terminal** and run `python3 gradio_demo.py`

```
root@ax650:/home/yz/ax650/llm/MiniMind2# python3 gradio_demo.py 
/home/yz/ax650/llm/MiniMind2/gradio_demo.py:102: UserWarning: You have not specified a value for the `type` parameter. Defaulting to the 'tuples' format for chatbot messages, but this is deprecated and will be removed in a future version of Gradio. Please set type='messages' instead, which uses openai-style dictionaries with 'role' and 'content' keys.
  chatbot = gr.Chatbot(elem_id="chatbox", label="Axera Chat",height=500)
* Running on local URL:  http://0.0.0.0:7860
* To create a public link, set `share=True` in `launch()`.
```

you can start in your local chrome with url http://xx.xx.xx.xx:7860 (your AX650 Host IP) : 

<img src="./demo_api.jpg" alt="demo_api" style="zoom:100%;" />