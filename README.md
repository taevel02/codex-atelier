# Codex Atelier

`config/AGENTS.md`는 Codex의 전역 지침입니다. 한국어 응답, 스킬 실행 순서, 커밋 규칙은 여기에서 관리합니다. 루트 `AGENTS.md`는 이 저장소의 작업 지침입니다.

## 설치

```bash
./install.sh --dry-run
./install.sh
```

설치기는 전역 지침과 로컬 스킬 `simplify`, `aso`, `seo-audit`를 심볼릭 링크로 연결합니다. 목적지에 다른 파일이나 링크가 있으면 중단합니다.

Waza는 Codex CLI로 설치합니다. 기존 checkout에서 옮길 때는 설치 성공 후 이 저장소의 기존 Waza 링크만 제거합니다.

```bash
codex plugin marketplace add tw93/Waza --ref v3.45.0
codex plugin add waza@waza
```

작업 유형별 스킬은 [스킬 선택 참고표](docs/skill-routing.md)에서 확인할 수 있습니다.

## Caveman과 Ponytail

기본 설치는 `scripts/setup-token-tools.sh`도 실행합니다. 생략하려면 `CODEX_ATELIER_TOKEN_TOOLS=0 ./install.sh`를 사용하세요. 기존 `CODEX_RIG_TOKEN_TOOLS`도 지원합니다.

- Caveman CLI 4.1.0은 npm을 사용합니다. 설치기는 telemetry와 클라우드 routing을 끄고, 필요한 경우 v4.0.1 스킬을 SessionStart hook 없이 설치합니다. 입력 압축은 `caveman codex`로 실행할 때 사용합니다.
- Ponytail v5.4.0은 Codex marketplace로 설치합니다. 새 세션에서 `/hooks`를 열어 사용할 hook을 검토하고 신뢰하세요.

## 검증

`./scripts/verify.sh`는 shell 문법과 저장소가 관리하는 상시 지침 및 스킬 설명의 크기를 검사합니다.

## 출처 및 라이선스

[Waza](https://github.com/tw93/Waza), [Superpowers](https://github.com/obra/superpowers), [Caveman](https://github.com/JuliusBrussee/caveman), [Ponytail](https://github.com/DietrichGebert/ponytail), [Marketing Skills](https://github.com/coreyhaines31/marketingskills) (`aso`, `seo-audit`).

[MIT License](LICENSE)
