[🇬🇧 English (English)](./README.md) | [🇰🇷 한국어 (Korean)](./README.kr.md)

# 유니버설 AI 하네스 (Universal AI Harness)

다양한 LLM CLI 도구 및 에디터(Cursor, Claude Code, Gemini CLI, Aider 등)에서 일관된 동작을 보장하기 위해 설계된 **통합 AI 개발자 하네스**입니다. 

이 저장소는 LLM이 흔히 저지르는 코딩 실수를 줄이기 위한 **Andrej Karpathy의 4가지 핵심 가이드라인**을 구현하며, 모든 AI 어시스턴트가 단일 진실 공급원(Single Source of Truth, SSOT)을 바탕으로 작동하도록 합니다.

## 4가지 핵심 원칙
1. **코딩 전 사고 (Think Before Coding)**: 실행 전, 가정을 명확히 하고 트레이드오프를 파악합니다.
2. **단순함 우선 (Simplicity First)**: 문제를 해결하는 최소한의 코드를 작성하며 과도한 추상화를 피합니다.
3. **정밀한 수정 (Surgical Changes)**: 꼭 필요한 부분만 수정하며, 주변 코드를 불필요하게 리팩토링하지 않습니다.
4. **목표 주도 실행 (Goal-Driven Execution)**: 검증 가능한 성공 기준(주로 테스트)을 정의하고 통과할 때까지 반복합니다.

## 디렉토리 아키텍처

각 AI 도구마다 설정 파일을 중복으로 만드는 대신(e.g., `.cursor`, `.gemini`), 이 하네스는 핵심이 되는 `.ai_harness/` 디렉토리를 사용합니다. 그리고 심볼릭 링크(Symlink)를 통해 각 에이전트의 규격에 맞게 매핑합니다.

```directory
.universal-harness/
├── .ai_docs/                    # 각 AI 도구의 문서 디렉토리
├── .ai_harness/                 # 🌟 모든 AI가 공유하는 코어 디렉토리
│   ├── CONSTITUTION.md          # 공통 원칙 (가이드라인)
│   ├── commands/
│   ├── rules/                   # Cursor 호환 룰셋
│   │   └── karpathy-guidelines.mdc
│   ├── skills/                  # CLI 도구 호환 스킬셋
│   ├── specs/
│   └── steering/
├── EXAMPLES.md                  # 안티패턴 및 해결책 예시 참조 문서
├── README.md                    # 영문 문서
├── README.kr.md                 # 국문 문서
└── setup_links.sh               # 심볼릭 링크 자동 생성 유틸리티
```

## 설치 및 설정 방법

1. 프로젝트 루트에 `.ai_harness/` 디렉토리와 `setup_links.sh` 파일을 복사합니다.
2. 설정 스크립트 `bash setup_links.sh`를 실행하여 사용 중인 AI 도구에 맞는 심볼릭 링크를 생성합니다.

```bash
chmod +x setup_links.sh
./setup_links.sh
```

3. (선택 사항) `.env`에 API 키를 설정하고 아래의 명령어로 API 키를 환경 변수로 등록합니다.

```bash
export $(grep -v '^#' .env | xargs)
```

4. 이제 모든 AI 에이전트들을 통해 일관된 개발을 즐길 수 있습니다. 🤗

### 스크립트 실행 시 연결되는 구조:

- Cursor: `.cursor/rules/` 폴더가 `.ai_harness/rules/`로 연결됩니다.

- Claude Code: 루트의 `CLAUDE.md`가 `.ai_harness/CONSTITUTION.md`로 연결되며 `.claude/`가 `.ai_harness/`와 연결하게 됩니다. 또한 `.claudedoc/`은 `.ai_docs/`와 연결됩니다.

- Gemini CLI: 루트의 `GEMINI.md`가 `.ai_harness/CONSTITUTION.md`로 연결되며, `.gemini/`가 `.ai_harness/`와 연결됩니다.

*참고: 토큰 사용량 최적화 및 처리 속도 향상을 위해 실제 AI가 읽는 핵심 지시문 파일(`.ai_harness/` 내부 파일 및 `EXAMPLES.md`)은 모두 영어로 작성되어 있으며 이후 작성할 파일들은 영어로 작성하는 것을 권장합니다.*