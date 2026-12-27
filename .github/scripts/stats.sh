#!/usr/bin/env bash
# Downloads the pieces of the README, already drawn with today's data. A piece that fails keeps its last version
set -uo pipefail
SITE=https://git-stats-topaz.vercel.app/christianestrada1102
ACCENT=a951d2
failed=0
mkdir -p stats
# piece, or piece:file to save it with another name, then its own options as name=value
get() {
  local piece=${1%%:*} file=${1##*:} mode out args=(); shift
  for o in "$@"; do args+=(--data-urlencode "$o"); done
  for mode in dark light; do
    out="stats/$file$([ $mode = light ] && echo -light).svg"
    if curl -fsSG --retry 3 --max-time 60 "$SITE/$piece.svg" --data-urlencode "accent=$ACCENT" --data-urlencode "frame=no" --data-urlencode "mode=$mode" ${args[@]+"${args[@]}"} -o new.svg && [ "$(head -c 4 new.svg)" = "<svg" ]; then
      # Every network in the same color
      case $piece in icon-*) sed -i -E "s/(<path [^>]*fill=\")#[0-9a-fA-F]{6}\"/\1#$ACCENT\"/g" new.svg ;; esac
      mv new.svg "$out"
    else echo "Kept the last version of $out"; rm -f new.svg; failed=$((failed + 1)); fi
  done
}
LINKS="links=LinkedIn=https://www.linkedin.com/in/christian-estrada-a59130386/, X=https://x.com/CodeByNAS, Instagram=https://www.instagram.com/christian_estrada1102/"
get assemble "name=CodeByNas"
get typed "text=Full-stack developer | Founder of CotiEstima | Creator of Mi Linux | Lead of INNOVA"
get underline "text=Tech Stack"
get marker "text=GitHub Stats"
get selection "text=Portfolio"
get dock:dock-1 "stack=typescript, javascript, react, next.js, vite, tailwind, node.js, express, supabase, postgresql"
get dock:dock-2 "stack=mysql, firebase, prisma, git, linux, figma, vercel, rust, unity, c#"
get streak
get donut
get shooter "name=CodeByNas"
get tabs "items=CotiEstima=AI-powered quotes for freelancers and suppliers | Mi Linux=AI assistant that guides Spanish speakers through setting up Linux | SafeZone=Emergency alerts app, built in 48 hours at MIT-iCaTech | HAVEN=Detects online fraud in seconds, made for Latin America"
get icon-linkedin "$LINKS"
get icon-x "$LINKS"
get icon-instagram "$LINKS"
get parade
[ $failed -eq 0 ]
