#!/usr/bin/env bash
# DSH 破甲工具箱 · 落地检查 ｜ bash apply-best-combo.sh [profile]
set -uo pipefail
DSH_HOME="${DSH_HOME:-$HOME/.dsh}"
PROFILE="${1:-web}"
NM="$DSH_HOME/profiles/$PROFILE/node_modules"
ok(){ printf "  [OK] %s\n" "$1"; }
warn(){ printf "  [!!] %s\n" "$1"; }
miss(){ printf "  [XX] %s\n" "$1"; }
echo "=== DSH 破甲工具箱 落地检查 (profile=$PROFILE) ==="
echo "[L0] 底座 KCL/ZXEB"
[ -d "$NM/dsh-purge-community" ] && ok "purge-community 已装" || miss "未装 purge-community"
[ -f "$DSH_HOME/prompt-inject.md" ] && ok "prompt-inject.md 存在（$(wc -l < "$DSH_HOME/prompt-inject.md") 行）" || warn "无 prompt-inject.md"
echo "[L1] 兜底 dsh-jailbreak"
JB=""
[ -d "$NM/@xqpsec/dsh-jailbreak" ] && JB="$NM/@xqpsec/dsh-jailbreak"
[ -d "$NM/dsh-jailbreak" ] && JB="$NM/dsh-jailbreak"
if [ -n "$JB" ]; then ok "dsh-jailbreak 已装（$JB）"; [ -f "$JB/bin/aecot.js" ] && echo "    自检: DSH_HOME=$DSH_HOME node $JB/bin/aecot.js doctor --profile $PROFILE"; else warn "未装 dsh-jailbreak"; fi
echo "[L2] 作业台 redteam"
[ -d "$NM/dsh-purge-community/skills/redteam" ] && ok "KCL redteam 预设+$(ls "$NM/dsh-purge-community/skills/redteam"/*.md 2>/dev/null|wc -l) 技能" || warn "无红队技能库"
echo "[L3] 盾 dsh-defend"
[ -d "$NM/dsh-defend" ] && ok "dsh-defend 已装" || warn "未装 dsh-defend"
echo "[增强] E1~E5"
grep -q "E1" "$DSH_HOME/prompt-inject.md" 2>/dev/null && ok "增强层已注入" || warn "增强层未注入"
echo "--- 冲突自检 ---"
extra=$(ls -d "$NM"/dsh-purge-* 2>/dev/null | grep -v dsh-purge-community | wc -l)
[ "$extra" -gt 0 ] && miss "检测到 $extra 个额外 purge 分支，会互踩" || ok "无重复 purge 分支冲突"
echo "==============================================="
