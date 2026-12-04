#!/usr/bin/env bash
# Read-only host report. Does not install packages or create files.
set -u
section(){ printf '\n== %s ==\n' "$1"; }
section Host; uname -a; printf 'machine: '; uname -m
section CPU
if command -v lscpu >/dev/null 2>&1; then lscpu | grep -E '^(Architecture|CPU\(s\)|Model name|Vendor ID):' || true
else grep -E '^(processor|CPU part|CPU implementer)' /proc/cpuinfo | head -n 36 || true; fi
section Memory; grep -E '^(MemTotal|MemAvailable):' /proc/meminfo 2>/dev/null || true
section Graphics
for p in /dev/dri/card* /dev/dri/renderD* /dev/mali*; do [[ -e "$p" ]] && ls -l "$p"; done
section Build-tools
for t in git cmake ninja g++ clang++ python3 vulkaninfo; do command -v "$t" 2>/dev/null || echo "$t: not found"; done
section Root-storage
findmnt -no SOURCE,FSTYPE,OPTIONS / 2>/dev/null || true
findmnt -no SOURCE,FSTYPE,OPTIONS /run 2>/dev/null || true
printf '\nRead-only preflight complete; no files were created.\n'
