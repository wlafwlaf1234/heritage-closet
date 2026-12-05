# heritage-closet

휴대폰용 헤리티지 옷장 PWA의 **배포 결과물** 저장소다 (GitHub Pages, main / root).
https://wlafwlaf1234.github.io/heritage-closet/

- `index.html`, `sw.js`, `manifest.webmanifest`, `icon-*.png`, `img/`는 빌드 결과물이다. 직접 고치지 않는다(훅이 막는다).
- 원본: 프로젝트 폴더 `/mnt/project-files/apps/heritage-mobile/`(sheet2data.py → build2.py, template2.html) → `/mnt/project-files/apps/heritage-local/build_pwa.py` → `site/`.
- 갱신 절차는 `heritage-app-update` 스킬을 따른다. `site/`를 `cp`로 복사하고, `README.md`·`CLAUDE.md`·`.claude/`·`.nojekyll`은 지우지 않는다.
- 데이터 기준은 옷장 DB 시트(아티팩트)다. 앱 데이터만 고치지 말고 시트를 먼저 고친다.
- push 전 훅이 sw.js 캐시 목록과 캐시 버전(V)을 점검한다. 배포 뒤에는 `pwa-phone-check` 에이전트로 확인한다.
