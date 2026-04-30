# LangChain + vLLM + MCP + AutoGen 一键 Demo

## 一键运行

### Mock 模式（无需安装依赖）

```bash
bash run_demo.sh
```

### Real 模式（自动安装依赖 + 调用 vLLM）

先启动 vLLM OpenAI 接口：

```bash
python -m vllm.entrypoints.openai.api_server \
  --model Qwen/Qwen2.5-7B-Instruct \
  --dtype auto \
  --port 8000
```

然后：

```bash
VLLM_BASE_URL=http://127.0.0.1:8000/v1 \
VLLM_MODEL=Qwen/Qwen2.5-7B-Instruct \
bash run_demo.sh real
```

> `run_demo.sh real` 会自动执行 `python3 -m pip install -r requirements.txt`，避免 `ModuleNotFoundError: langchain_openai`。

## function call 验证点

- 是否返回 `tool_calls`
- tool 是否为 `get_weather`
- 参数是否包含 `city`
- MCP 执行结果是否包含 `forecast`

通过时输出：

```text
✅ FUNCTION_CALL_VERIFICATION: PASS
```
