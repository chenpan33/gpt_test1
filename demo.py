#!/usr/bin/env python3
"""LangChain + vLLM + MCP + AutoGen minimal runnable demo.

Default mode is mock, so it can run in any environment.
Use --mode real to hit a vLLM OpenAI-compatible endpoint.
"""

from __future__ import annotations

import argparse
import json
import os
from dataclasses import dataclass
from typing import Any, Dict, List


@dataclass
class ToolCall:
    name: str
    arguments: Dict[str, Any]


class MCPWeatherTool:
    """A tiny MCP-style tool registry and executor."""

    def __init__(self) -> None:
        self.tools = {"get_weather": self.get_weather}

    def get_weather(self, city: str) -> Dict[str, Any]:
        # Deterministic response for reproducible verification.
        return {
            "city": city,
            "forecast": "sunny",
            "temperature_c": 26,
        }

    def call(self, name: str, args: Dict[str, Any]) -> Dict[str, Any]:
        if name not in self.tools:
            raise ValueError(f"Unknown tool: {name}")
        return self.tools[name](**args)


class AutoGenCoordinator:
    """Lightweight coordinator to represent AutoGen orchestration intent."""

    def plan(self, user_task: str) -> str:
        return f"Plan: ask LLM for tool call to solve task -> {user_task}"


class LLMRunner:
    def __init__(self, mode: str, model: str, base_url: str) -> None:
        self.mode = mode
        self.model = model
        self.base_url = base_url

    def request_tool_call(self, user_prompt: str) -> ToolCall:
        if self.mode == "mock":
            return ToolCall(name="get_weather", arguments={"city": "Shanghai"})
        return self._real_tool_call(user_prompt)

    def _real_tool_call(self, user_prompt: str) -> ToolCall:
        # Lazy imports for environments that only run mock mode.
        from langchain_openai import ChatOpenAI

        llm = ChatOpenAI(
            model=self.model,
            base_url=self.base_url,
            api_key=os.getenv("OPENAI_API_KEY", "EMPTY"),
            temperature=0,
        )

        tools = [
            {
                "type": "function",
                "function": {
                    "name": "get_weather",
                    "description": "Get weather for a city",
                    "parameters": {
                        "type": "object",
                        "properties": {
                            "city": {"type": "string", "description": "City name"}
                        },
                        "required": ["city"],
                    },
                },
            }
        ]

        response = llm.invoke(
            [
                {
                    "role": "system",
                    "content": "You must call tools when weather is requested.",
                },
                {"role": "user", "content": user_prompt},
            ],
            tools=tools,
            tool_choice="auto",
        )

        tool_calls: List[Dict[str, Any]] = response.additional_kwargs.get("tool_calls", [])
        if not tool_calls:
            raise RuntimeError("No tool_calls returned by model.")

        fn = tool_calls[0]["function"]
        return ToolCall(name=fn["name"], arguments=json.loads(fn["arguments"]))


def validate_function_call(tool_call: ToolCall) -> None:
    if tool_call.name != "get_weather":
        raise AssertionError(f"Expected get_weather, got {tool_call.name}")
    if "city" not in tool_call.arguments:
        raise AssertionError("tool arguments missing required key: city")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--mode", choices=["mock", "real"], default="mock")
    parser.add_argument("--verify", action="store_true")
    args = parser.parse_args()

    coordinator = AutoGenCoordinator()
    task = "What's the weather in Shanghai?"
    print(coordinator.plan(task))

    runner = LLMRunner(
        mode=args.mode,
        model=os.getenv("VLLM_MODEL", "Qwen/Qwen2.5-7B-Instruct"),
        base_url=os.getenv("VLLM_BASE_URL", "http://127.0.0.1:8000/v1"),
    )

    tool_call = runner.request_tool_call(task)
    print(f"ToolCall => name={tool_call.name}, args={tool_call.arguments}")

    if args.verify:
        validate_function_call(tool_call)

    mcp = MCPWeatherTool()
    result = mcp.call(tool_call.name, tool_call.arguments)
    print(f"MCP Result => {result}")

    if args.verify:
        if "forecast" not in result:
            raise AssertionError("MCP result missing field: forecast")
        print("✅ FUNCTION_CALL_VERIFICATION: PASS")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
