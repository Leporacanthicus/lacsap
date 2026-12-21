# Allow generated file to be relocatable.

import os
import platform
def path(p):
    if not p: return ''
    # Follows lit.util.abs_path_preserve_drive, which cannot be imported here.
    return os.path.realpath(os.path.join(os.path.dirname(__file__), p))


import sys
import lit.util

config.llvm_tools_dir = lit_config.substitute("/home/matsp/src/lacsap")
config.llvm_plugin_ext = ".so"
config.python_executable = ""
config.targets_to_build = " X86"
config.default_sysroot = ""

import lit.llvm
lit.llvm.initialize(lit_config, config)

# Let the main config do the real work.
lit_config.load_config(config, "lit.cfg.py")
