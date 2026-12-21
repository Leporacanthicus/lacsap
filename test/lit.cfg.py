import os
import platform
import re
import subprocess
import tempfile

import lit.formats
import lit.util

from lit.llvm import llvm_config
from lit.llvm.subst import ToolSubst
from lit.llvm.subst import FindTool

import lit.llvm
lit.llvm.initialize(lit_config, config)

config.name = "Lacsap"

use_lit_shell = True

config.test_format = lit.formats.ShTest(execute_external=not use_lit_shell)

# suffixes: A list of file extensions to treat as test files.
config.suffixes = [
    ".pas"
    ]

config.lacsap_tools_dir = "../"

config.environment["PATH"] += ":" + config.lacsap_tools_dir
config.substitutions.append(("%PATH%", config.environment["PATH"]))
config.environment["FILECHECK_OPTS"] = "--dump-input=fail --dump-input-filter=all"

config.excludes = [
    "Inputs",
]

tools = [
    ToolSubst(
        "%lacsap",
        command=FindTool("lacsap"),
        unresolved="fatal")
]

llvm_config.add_tool_substitutions(tools)
