#!/bin/bash
# 직원 시작/종료를 .status/log.txt에 한 줄씩 기록한다. 사무실 앱이 이 파일을 읽는다.
d="${CLAUDE_PROJECT_DIR:-.}/.status"
mkdir -p "$d"
in=$(cat)
f(){ echo "$in" | grep -o "\"$1\" *: *\"[^\"]*\"" | head -1 | sed 's/.*: *"//;s/"$//'; }
id=$(f agent_id); ty=$(f agent_type)
echo "$(date +%s) $1 ${id:-x} ${ty:-unknown}" >> "$d/log.txt"
if [ "$1" = start ] && [ "$ty" = senior ]; then
  n=$(grep -c " start .* senior$" "$d/log.txt")
  [ "$n" -ge 20 ] && echo "{\"systemMessage\":\"⚠️ Opus(senior) $n번째 호출입니다 (20회 초과). 비용 주의!\"}"
fi
exit 0
