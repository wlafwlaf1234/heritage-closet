#!/usr/bin/env bash
# PreToolUse(Bash): git push 직전에 오프라인 캐시(sw.js)가 깨지지 않았는지 확인한다.
# sw.js FILES 중 하나라도 없으면 휴대폰에서 서비스워커 설치(addAll)가 통째로 실패한다.
cmd=$(python3 -c 'import json,sys;print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)
case "$cmd" in *"git push"*) ;; *) exit 0;; esac
root=$(cd "$(dirname "$0")/../.." && pwd)
cd "$root" || exit 0
python3 - <<'PY' || exit 2
import re,os,sys,subprocess
sw=open('sw.js',encoding='utf8').read()
files=re.findall(r'"((?:img/)[^"]+)"',sw)
ref=[f for f in re.findall(r'"([^"]+\.(?:html|webmanifest|png))"',sw)]
missing=[f for f in files+ref if not os.path.exists(f)]
ondisk=['img/'+f for f in os.listdir('img')]
unlisted=sorted(set(ondisk)-set(files))
err=[]
if missing: err.append('sw.js에 있지만 파일이 없음: '+', '.join(missing[:10]))
if unlisted: err.append('img/에 있지만 sw.js 캐시 목록에 없음(오프라인에서 안 보임): '+', '.join(unlisted[:10]))
# 내용이 바뀌었는데 캐시 버전 V가 그대로면 휴대폰이 새 버전을 안 받는다
def sh(*a):
    return subprocess.run(a,capture_output=True,text=True).stdout
base=sh('git','merge-base','HEAD','origin/main').strip()
if base:
    changed=sh('git','diff','--name-only',base,'HEAD').split()
    if any(c=='index.html' or c.startswith('img/') for c in changed):
        old=re.search(r'const V="([^"]+)"',sh('git','show',base+':sw.js') or '')
        new=re.search(r'const V="([^"]+)"',sw)
        if old and new and old.group(1)==new.group(1):
            err.append('index.html/img가 바뀌었는데 sw.js 캐시 버전(V=%s)이 그대로임. build_pwa.py로 다시 빌드하세요.'%new.group(1))
if err:
    print('push 차단:\n- '+'\n- '.join(err),file=sys.stderr); sys.exit(1)
PY
exit 0
