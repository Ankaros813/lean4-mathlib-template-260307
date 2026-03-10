# LeanWork

Lean 4 작업을 바로 시작할 수 있도록 정리한 템플릿 저장소입니다.

압축을 풀거나 저장소를 내려받은 뒤 `LeanWork` 폴더를 열면 아래처럼 두 개의 예제 프로젝트가 들어 있습니다.

```text
LeanWork
|- MyProof
`- MyMathProof
```

## 들어 있는 프로젝트

- `MyProof`: 기본 Lean 4 예제 프로젝트
- `MyMathProof`: `mathlib`가 연결된 Lean 4 예제 프로젝트

## 1. 에디터 설치

`Visual Studio Code` 또는 `Cursor` 중 하나를 설치합니다.

- VS Code: <https://code.visualstudio.com/Download>
- Cursor: <https://cursor.com/download>

설치 후 Extensions에서 `Lean 4`를 검색해 설치합니다.

추가로 `Python`, `Jupyter`, `Codex` 같은 확장도 함께 설치하면 작업하기 편합니다.

## 2. Lean 도구 설치

Lean 4 확장을 설치하면 보통 `elan`, `lean`, `lake` 설치 안내가 함께 뜹니다.

자동 설치가 되지 않으면 `elan`을 직접 설치합니다.

- elan releases: <https://github.com/leanprover/elan/releases>
- Windows: `elan-init.exe` 실행
- macOS / Linux:

```bash
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
```

설치 후 터미널에서 아래 명령으로 확인합니다.

```bash
lean --version
lake --version
```

## 3. 작업 폴더 만들기

바탕화면 기준 예시는 아래와 같습니다.

```bash
cd ~/Desktop
mkdir LeanWork
cd LeanWork
```

이미 이 저장소를 받았다면 위 단계는 새로 만들 필요 없이, 받은 `LeanWork` 폴더를 그대로 사용하면 됩니다.

## 4. mathlib 프로젝트 만들기

`mathlib`가 포함된 새 프로젝트를 처음부터 만들 때는 아래 순서로 진행합니다.

```bash
lake +leanprover-community/mathlib4:lean-toolchain new MyMathProof math
cd MyMathProof
lake update
lake exe cache get
lake build
```

이 저장소 안의 `MyMathProof`는 위 과정을 미리 반영해 둔 예제입니다.

## 5. 이 저장소 사용하는 방법

### 방법 A. Git으로 받기

```bash
git clone https://github.com/Ankaros813/lean4-mathlib-template-260307.git LeanWork
cd LeanWork
```

위처럼 마지막 인자로 `LeanWork`를 주면 내려받은 폴더 이름이 바로 `LeanWork`가 됩니다.

### 방법 B. ZIP으로 받기

GitHub의 `Code > Download ZIP`은 항상 저장소 이름과 브랜치 이름 기준으로 압축을 풉니다.

즉 GitHub 기본 ZIP만으로는 압축 해제 직후 폴더 이름을 정확히 `LeanWork`로 고정할 수 없습니다.

정확히 `LeanWork` 폴더가 나오게 하려면 아래 둘 중 하나를 사용해야 합니다.

- 저장소를 받은 뒤 폴더 이름을 `LeanWork`로 바꾸기
- `LeanWork.zip` 같은 별도 배포 ZIP을 사용하기

이 저장소에는 원하는 구조의 ZIP을 만들 수 있도록 `make-release-zip.ps1` 스크립트를 포함했습니다.

```powershell
powershell -ExecutionPolicy Bypass -File .\make-release-zip.ps1
```

그러면 저장소 바깥에 `LeanWork.zip`이 만들어지고, 압축을 풀면 아래처럼 보입니다.

```text
LeanWork
|- MyProof
`- MyMathProof
```

## 6. 각 프로젝트 빌드

기본 Lean 4 예제:

```bash
cd MyProof
lake build
```

mathlib 예제:

```bash
cd MyMathProof
lake exe cache get
lake build
```

## 권장 Git 설정

- Visibility: `Public`
- README: `ON`
- License: `MIT`
- `.gitignore`: Lean 빌드 캐시와 패키지 폴더는 반드시 제외

이 저장소 루트의 `.gitignore`는 `MyProof`, `MyMathProof` 안에서 생기는 `.lake`, `.build`, `lake-packages`, `*.olean` 같은 파일을 전부 제외하도록 설정되어 있습니다.
