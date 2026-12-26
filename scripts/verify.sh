#!/usr/bin/env bash
# 收线闸门：无参运行，退出码即判决（`wt done` 在合入前跑它）。
set -euo pipefail
cd "$(dirname "$0")/.."

echo "▸ MITNC LICENSE"
grep -qF 'MIT + No Capture License (MITNC-1.1)' LICENSE
grep -qF 'SPDX-License-Identifier: LicenseRef-MITNC-1.1' LICENSE
grep -qF 'Copyright (c) 2026 Kai Zhang' LICENSE

readme=""
for f in README.md README.MD README; do
	if [ -f "$f" ]; then readme=$f; break; fi
done
if [ -n "$readme" ]; then
	echo "▸ README 徽章（$readme）"
	grep -qF 'shields.io/badge/License-MITNC--1.1-red.svg' "$readme"
fi

echo "✓ 闸门通过"
