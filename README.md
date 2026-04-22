# LangChain + vLLM + MCP + AutoGen 一键 Demo

这个仓库提供一套**可一键跑通**的最小示例，目标是演示：

- AutoGen 负责任务协调
- LangChain 负责模型调用与工具路由
- vLLM 提供 OpenAI-compatible Chat Completions
- MCP 作为工具协议层
- 附带 function call 结构化校验（工具名、参数、执行结果）

## 1. 一键运行（推荐先跑 Mock 验证）

```bash
bash run_demo.sh
```

默认会运行 `mock` 模式（无需 GPU / 无需 vLLM 服务），但会完整走一遍：

1. 生成模型 function-call 响应（mock）
2. 校验 tool call 格式
3. 执行 MCP tool（本地示例）
4. 输出验证结果（PASS/FAIL）

## 2. 切换到真实 vLLM

先启动你的 vLLM OpenAI 接口（示例）：

```bash
python -m vllm.entrypoints.openai.api_server \
  --model Qwen/Qwen2.5-7B-Instruct \
  --dtype auto \
  --port 8000
```

然后运行：

```bash
VLLM_BASE_URL=http://127.0.0.1:8000/v1 \
VLLM_MODEL=Qwen/Qwen2.5-7B-Instruct \
python demo.py --mode real --verify
```

## 3. 功能点（function call 验证）

`demo.py` 会验证以下内容：

- 是否返回了 `tool_calls`
- tool 名是否为 `get_weather`
- 参数是否包含 `city`
- MCP tool 执行结果是否包含 `forecast`

验证通过会输出：

```text
✅ FUNCTION_CALL_VERIFICATION: PASS
```

## 4. 文件说明

- `demo.py`: 主流程（AutoGen 协调 + LangChain/vLLM 调用 + MCP tool + 校验）
- `run_demo.sh`: 一键入口
- `requirements.txt`: 依赖清单（真实模式才需要）

