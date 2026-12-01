#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later

if [ -n "${PYTHONPYCACHEPREFIX:-}" ]; then
    exec kitty "$@"
fi

# The distro package lacks the optimized bytecode Kitty requests on startup.
# Keep a writable cache for Kitty's Python process and hide it from the shell.
export PYTHONPYCACHEPREFIX="${XDG_CACHE_HOME:-$HOME/.cache}/kitty/pycache"
exec kitty -o 'env=PYTHONPYCACHEPREFIX' "$@"
