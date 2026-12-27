#!/usr/bin/env bash
# Downloads the pieces of the README, already drawn with today's data. A piece that fails keeps its last version
set -uo pipefail
SITE=https://git-stats-topaz.vercel.app/christianestrada1102
ACCENT=a951d2
failed=0
mkdir -p stats
# piece, then its own options as name=value
get() {
  local piece=$1 mode out args=(); shift
  for o in "$@"; do args+=(--data-urlencode "$o"); done
  for mode in dark light; do
    out="stats/$piece$([ $mode = light ] && echo -light).svg"
    if curl -fsSG --retry 3 --max-time 60 "$SITE/$piece.svg" --data-urlencode "accent=$ACCENT" --data-urlencode "frame=no" --data-urlencode "mode=$mode" ${args[@]+"${args[@]}"} -o new.svg && [ "$(head -c 4 new.svg)" = "<svg" ]; then
      # Every network in the same color
      case $piece in icon-*) sed -i -E "s/(<path [^>]*fill=\")#[0-9a-fA-F]{6}\"/\1#$ACCENT\"/g" new.svg ;; esac
      mv new.svg "$out"
    else echo "Kept the last version of $out"; rm -f new.svg; failed=$((failed + 1)); fi
  done
}
LINKS="links=LinkedIn=https://www.linkedin.com/in/christian-estrada-a59130386/, X=https://x.com/CodeByNAS, Instagram=https://www.instagram.com/christian_estrada1102/"
get bauhaus "name=CodeByNas" "text=Full-stack developer"
get city "name=CodeByNas"
get stickers "stack=typescript, javascript, react, next.js, vite, tailwind, node.js, express, supabase, postgresql, mysql, firebase, prisma, git, linux, figma, vercel, rust, unity, c#"
get shooter "name=CodeByNas"
get services "items=CotiEstima=AI-powered quotes for freelancers and suppliers | Mi Linux=AI assistant that guides Spanish speakers through setting up Linux | HAVEN=Detects online fraud in seconds, made for Latin America | SafeZone=Emergency alerts app, built in 48 hours at MIT-iCaTech | EthMexico=Faster withdrawals from Layer 2, built at ETHMexico Monterrey"
get icon-linkedin "$LINKS"
get icon-x "$LINKS"
get icon-instagram "$LINKS"
get parade
[ $failed -eq 0 ]
