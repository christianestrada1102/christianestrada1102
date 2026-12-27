#!/usr/bin/env bash
# Downloads the pieces of the README, already drawn with today's data. A piece that fails keeps its last version
set -uo pipefail
SITE=https://git-stats-topaz.vercel.app/christianestrada1102
ACCENT=ab53d4
failed=0
mkdir -p stats
# piece, or piece:file to save it with another name, then its own options as name=value
get() {
  local piece=${1%%:*} file=${1##*:} mode out args=(); shift
  for o in "$@"; do args+=(--data-urlencode "$o"); done
  for mode in dark light; do
    out="stats/$file$([ $mode = light ] && echo -light).svg"
    if curl -fsSG --retry 3 --max-time 60 "$SITE/$piece.svg" --data-urlencode "accent=$ACCENT" --data-urlencode "frame=no" --data-urlencode "mode=$mode" ${args[@]+"${args[@]}"} -o new.svg && [ "$(head -c 4 new.svg)" = "<svg" ]; then
      case $piece in
        # Every logo in the color of the text, not in the color of each network
        icon-*) sed -i -E "s/(<path [^>]*fill=\")#[0-9a-fA-F]{6}/\1$([ $mode = light ] && echo '#1f2328' || echo '#f0f6fc')/" new.svg ;;
        # The name alone: without the username repeated below, and centered
        current) perl -0pi -e 's/<g transform="translate\([^"]*scale\(0\.026[^"]*"[^>]*>.*?<\/g>//s; s/(<g transform="translate\([0-9.]+ )207(\) scale\(0\.1\))/${1}221$2/' new.svg
          # Its lines take the colors of the top languages: keep them purple and blue whichever is first
          perl -pi -e 's/#(?!(?:c794e4|ab53d4|73408f|7355dd|3178c6|686d73|a5a7a9|f0f6fc|1f2328|0d1117|ffffff)\b)[0-9a-f]{6}\b/#3178c6/gi' new.svg ;;
        # Only the icons, like the links: no bar behind, no movement, and every logo in one color
        dock) local tile='#191e24' line='#34383e' logo='#f0f6fc'; [ $mode = light ] && tile='#f5f5f5' line='#d9dadb' logo='#1f2328'
          sed -i -E -e 's/<rect x="57" y="57" width="886"[^>]*>//' -e 's/<g class="i"[^>]*>/<g>/g' -e "s/(rx=\"17.28\" fill=\")#[0-9a-fA-F]{6}(\"\/><(path|g) [^>]*fill=\")#[0-9a-fA-F]{6}/\1$tile\" stroke=\"$line\" stroke-width=\"2\2$logo/g" -e '1s/viewBox="0 0 1000 168" width="1000" height="168"/viewBox="76 63 848 86" width="848" height="86"/' new.svg ;;
        ring) perl -pi .github/scripts/purple.pl new.svg ;;
        # Three Claudes in white like the logos (gray on a light page, so their eyes are seen)
        parade) sed -i "s/#d97757/$([ $mode = light ] && echo '#a5a7a9' || echo '#f0f6fc')/gI" new.svg; perl -0pi .github/scripts/parade.pl new.svg; LIGHT=$([ $mode = light ] && echo 1 || true) perl -0pi .github/scripts/luna.pl new.svg ;;
      esac
      mv new.svg "$out"
    else echo "Kept the last version of $out"; rm -f new.svg; failed=$((failed + 1)); fi
  done
}
LINKS="links=LinkedIn=https://www.linkedin.com/in/christian-estrada-a59130386/, X=https://x.com/CodeByNAS, Instagram=https://www.instagram.com/christian_estrada1102/"
get current "name=</> CodeByNas"
get dock:stack-1 "stack=typescript, javascript, react, next.js, vite, tailwind, node.js, express, supabase, postgresql"
get dock:stack-2 "stack=mysql, firebase, prisma, git, linux, figma, vercel, rust, unity, c#"
get dock:stack-3 "stack=luau, bash, python, blender, tauri, astro, three.js, docker, redis, stripe"
get brackets:title-stack "text=Tech Stack"
get brackets:title-portfolio "text=Portfolio Preview"
get drum
get city
get ring
get icon-linkedin "$LINKS"
get icon-x "$LINKS"
get icon-instagram "$LINKS"
get parade "agents=claude, codex, cursor"
[ $failed -eq 0 ]
