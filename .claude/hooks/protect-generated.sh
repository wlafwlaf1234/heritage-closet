#!/usr/bin/env bash
# PreToolUse(Edit|Write|MultiEdit): 빌드 결과물을 직접 고치지 못하게 막는다.
# 원본은 프로젝트 폴더 apps/heritage-mobile/template2.html, apps/heritage-local/build_pwa.py 이다.
f=$(python3 -c 'import json,sys;print(json.load(sys.stdin).get("tool_input",{}).get("file_path",""))' 2>/dev/null)
root=$(cd "$(dirname "$0")/../.." && pwd)
case "$f" in
  "$root/index.html"|"$root/sw.js"|"$root/manifest.webmanifest"|"$root"/img/*)
    echo "차단: $(basename "$f")은(는) build_pwa.py가 만드는 결과물이라 다음 빌드 때 덮어써집니다. /mnt/project-files/apps/heritage-mobile/template2.html 또는 /mnt/project-files/apps/heritage-local/build_pwa.py를 고친 뒤 다시 빌드하세요 (heritage-app-update 스킬)." >&2
    exit 2;;
esac
exit 0
