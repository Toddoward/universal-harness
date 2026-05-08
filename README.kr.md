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

각 AI 도구마다 설정 파일을 중복으로 만드는 대신(e.g., `.agents/`, `.claude/`, `.gemini/`), 이 하네스는 핵심이 되는 `.ai_harness/` 디렉토리를 사용합니다. 그리고 심볼릭 링크(Symlink)를 통해 각 에이전트의 규격에 맞게 매핑합니다.

```directory
.universal-harness/
├── .ai_harness/                # 🌟 모든 AI 에이전트가 공유하는 핵심 디렉토리
│   └── CONSTITUTION.md         # 공통 원칙 (가이드라인)
├── .ai_docs/                   # AI 컨텍스트용 문서 저장소
├── EXAMPLES.md                 # 안티패턴 해결을 위한 영어 참조 문서
├── EXAMPLES.kr.md              # 안티패턴 해결을 위한 한국어 참조 문서
├── README.md                   # 영어 문서
├── README.kr.md                # 한국어 문서
├── setup_links.sh              # Linux/Mac용 설치 스크립트 (Bash)
└── setup_links.ps1             # Windows용 설치 스크립트 (PowerShell)
```

## 설치 및 설정 방법
**Linux / macOS 사용자 🐧🍎**
1. 프로젝트 루트에서 터미널을 엽니다.
2. 실행 권한을 부여하고 스크립트를 실행합니다:

```bash
chmod +x setup_links.sh
./setup_links.sh
```

3. (선택 사항) `.env`에 API 키를 설정하고 아래의 명령어로 API 키를 환경 변수로 등록합니다.

```bash
export $(grep -v '^#' .env | xargs)
```

**Windows 사용자 🪟**
1. PowerShell을 관리자 권한으로 실행하거나, 설정에서 개발자 모드를 활성화하세요.
2. 스크립트를 실행합니다:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process
.\setup_links.ps1
```

3. (선택 사항) `.env`에 API 키를 설정하고 아래의 명령어로 API 키를 환경 변수로 등록합니다.

```powershell
Get-Content .env | Where-Object { $_ -and -not $_.StartsWith("#") } | ForEach-Object { $name, $value = $_.Split('=', 2); [System.Environment]::SetEnvironmentVariable($name, $value, "Process") }
```

4. 이제 모든 AI 에이전트들을 통해 일관된 개발을 즐길 수 있습니다. 🤗

### 심볼릭 링크의 주요 기능:

- Codex: `AGENTS.md`를 `CONSTITUTION.md`로 연결합니다. 그리고 `.agents/`디렉토리를 연결합니다.
- Claude Code: `CLAUDE.md`를 `CONSTITUTION.md`로 연결합니다. 그리고 `.claude/`와 `.claudedoc/`디렉토리를 연결합니다.
- Gemini CLI: `GEMINI.md`를 `CONSTITUTION.md`로 연결합니다. 그리고 `.gemini/`디렉토리를 연결합니다.

*참고: 토큰 사용량 최적화 및 처리 속도 향상을 위해 실제 AI가 읽는 핵심 지시문 파일(`.ai_harness/` 내부 파일)은 모두 영어로 작성되어 있으며 이후 작성할 파일들은 영어로 작성하는 것을 권장합니다.*