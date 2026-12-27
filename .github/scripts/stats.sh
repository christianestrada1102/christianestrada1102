#!/usr/bin/env bash
# Downloads the pieces of the README, already drawn with today's data. A piece that fails keeps its last version
set -uo pipefail
SITE=https://git-stats-topaz.vercel.app/christianestrada1102
PIECES="assemble wall annual streak donut shooter bookshelf parade icon-linkedin icon-x icon-instagram"
ASK=(--data-urlencode "accent=a951d2" --data-urlencode "name=CodeByNas" --data-urlencode "frame=no"
  --data-urlencode "stack=typescript, javascript, react, next.js, vite, tailwind, node.js, express, supabase, postgresql, mysql, firebase, prisma, git, linux, figma, vercel, rust, unity, c#"
  --data-urlencode "links=LinkedIn=https://www.linkedin.com/in/christian-estrada-a59130386/, X=https://x.com/CodeByNAS, Instagram=https://www.instagram.com/christian_estrada1102/")
mkdir -p stats
failed=0
for piece in $PIECES; do
  for mode in dark light; do
    out="stats/$piece$([ $mode = light ] && echo -light).svg"
    if curl -fsSG --retry 3 --max-time 60 "$SITE/$piece.svg" "${ASK[@]}" --data-urlencode "mode=$mode" -o new.svg && [ "$(head -c 4 new.svg)" = "<svg" ]; then mv new.svg "$out"; else echo "Kept the last version of $out"; rm -f new.svg; failed=$((failed + 1)); fi
  done
done
[ $failed -eq 0 ]
