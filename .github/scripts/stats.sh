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
      # Every network in the same color, without the line below
      case $piece in button-*) sed -i -E -e "s/(<rect width=\"48\" height=\"[0-9.]+\" fill=\")#[0-9a-fA-F]{6}/\1#$ACCENT/" -e 's/<rect class="u"[^>]*>//' new.svg ;;
        # One hairline between two projects, not two
        services) sed -i -E 's/<g transform="translate\(0 105\)"><rect class="x"[^>]*><\/g>//' new.svg ;; esac
      mv new.svg "$out"
    else echo "Kept the last version of $out"; rm -f new.svg; failed=$((failed + 1)); fi
  done
}
LINKS="links=LinkedIn=https://www.linkedin.com/in/christian-estrada-a59130386/, X=https://x.com/CodeByNAS, Instagram=https://www.instagram.com/christian_estrada1102/"
get assemble "name=CodeByNas"
get shooter "name=CodeByNas"
get hello "name=Christian Estrada" "text=A full-stack developer from Chihuahua, Mexico"
get dialogue "name=CodeByNas" "text=I take products from idea to launch | I founded CotiEstima: AI-powered quotes for freelancers | I created Mi Linux: an AI guide to set up Linux in Spanish | I lead INNOVA, a tech community of 350+ members"
get scramble "text=Tech Stack"
get stickers "stack=typescript, javascript, react, next.js, vite, tailwind, node.js, express, supabase, postgresql, mysql, firebase, prisma, git, linux, figma, vercel, rust, unity, c#"
get scramble:projects "text=Projects"
get services:project-portfolio "items=Portfolio=Everything I have built, in one place"
get services:project-cotiestima "items=CotiEstima=AI-powered quotes for freelancers and suppliers"
get services:project-milinux "items=Mi Linux=AI assistant that guides Spanish speakers through setting up Linux"
get button-linkedin "$LINKS"
get button-x "$LINKS"
get button-instagram "$LINKS"
get parade
[ $failed -eq 0 ]
