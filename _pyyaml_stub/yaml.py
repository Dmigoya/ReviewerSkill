"""Minimal PyYAML stub used only for init_skill tooling.

This stub is intentionally small: only safe_load is implemented and
supports simple key: value pairs used in SKILL.md frontmatter.
"""

import re


class YAMLError(Exception):
    pass


def safe_load(text):
    if text is None:
        return None
    if not isinstance(text, str):
        raise TypeError("safe_load expects a string")
    data = {}
    for raw_line in text.splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#"):
            continue
        match = re.match(r"^([A-Za-z0-9_-]+)\s*:\s*(.*)$", line)
        if not match:
            raise YAMLError(f"Unsupported YAML line: {raw_line}")
        key, value = match.group(1), match.group(2)
        data[key] = value
    return data
