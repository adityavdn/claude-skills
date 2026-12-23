#!/usr/bin/env python3
"""Compress a large tool-output-like file with Headroom and print the result.

Usage: HEADROOM_TELEMETRY=off <headroom-python> compress_file.py <file> [question]
Prints a one-line summary to stderr and the compressed content to stdout.
"""
import json
import sys

from headroom import compress

path = sys.argv[1]
question = sys.argv[2] if len(sys.argv) > 2 else "Summarise this output and find anything abnormal."
text = open(path, encoding="utf-8", errors="replace").read()
messages = [
    {"role": "user", "content": question},
    {"role": "assistant", "content": None, "tool_calls": [
        {"id": "1", "type": "function", "function": {"name": "run_query", "arguments": "{}"}}]},
    {"role": "tool", "tool_call_id": "1", "content": text},
]
result = compress(messages, model="claude-sonnet-4-5")
out = result.messages[-1]["content"]
print(f"headroom: saved {result.tokens_saved} tokens ({result.compression_ratio:.0%})", file=sys.stderr)
print(out if isinstance(out, str) else json.dumps(out))
