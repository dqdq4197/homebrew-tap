# homebrew-tap

[Peeko](https://github.com/dqdq4197/peeko)를 Homebrew로 설치하는 저장소입니다. macOS 14 이상에서 동작하는 메뉴 막대 화면 캡처 앱입니다.

```bash
brew install --cask dqdq4197/tap/peeko
```

`untrusted` 오류가 나면 아래를 한 번 실행한 뒤 다시 설치합니다. 공식 저장소가 아닌 곳의 앱을 허용하는 명령입니다.

```bash
brew trust --cask dqdq4197/tap/peeko
```

업데이트는 이렇게 합니다.

```bash
brew update
brew upgrade --cask peeko
```

Homebrew 없이 쓰려면 [Peeko 릴리즈](https://github.com/dqdq4197/peeko/releases/latest)에서 zip을 받아 압축을 풀고 Peeko를 응용 프로그램 폴더로 옮기세요.

새 버전 소식과 이슈는 [dqdq4197/peeko](https://github.com/dqdq4197/peeko)에 있습니다. 이 저장소에는 brew가 읽는 설치 정보만 둡니다.
