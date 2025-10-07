# eBookToPdf

E-Book PDF 추출 프로그램 (macOS 지원)<br /><br />
제작 과정 : https://eastshine12.tistory.com/55
<br /><br /><br />

# 프로그램 화면

<img src="gui_image.png" width="500">
<br /><br /><br />

# 실행 방법

## macOS에서 실행

### 방법 1: 자동 실행 스크립트 사용 (권장)

```bash
./run_macos.sh
```

### 방법 2: 수동 실행

```bash
# Python 가상환경 생성 (권장)
python3 -m venv venv
source venv/bin/activate

# 필요한 패키지 설치
pip install -r requirements.txt

# 프로그램 실행
python3 eBookToPdf.py
```

### 방법 3: 실행 파일 생성 후 실행

```bash
# 실행 파일 생성
./build_macos.sh

# 생성된 실행 파일 실행
./dist_macos/ebook_to_pdf_macos
```

## Windows에서 실행

eBookToPdf/dist/ebook_to_pdf.exe
<br/><br/><br/>

# 사용법

1. '좌표 위치 클릭' 버튼 클릭 후 캡처할 영역의 좌측상단, 우측하단 좌표를 구한다.
2. 총 페이지 수와 생성할 PDF 이름을 작성한다.
3. **'저장 폴더 선택' 버튼을 클릭하여 PDF가 저장될 폴더를 선택한다. (선택사항)**
4. 다음 페이지를 넘겨보며 화면이 완전히 랜더링되는 시간을 참고하여 캡처 속도를 조절한다.
5. PDF로 만들기 클릭!
6. 캡처 이미지가 많아지면, PDF 변환 시간이 길어질 수 있으므로 잠시 기다린다.
7. 'PDF 변환 완료!'라는 문구가 뜨면 PDF 생성이 완료된 것이다.
8. **PDF 파일은 선택한 폴더(또는 기본적으로 현재 디렉토리)에 생성된다.**
   <br /><br /><br />

# 사용 시 유의사항

1. **macOS**: 해당 프로그램은 macOS와 Windows 모두에서 실행 가능합니다.
2. **macOS 특별 주의사항**:
    - Retina 디스플레이에서 좌표 설정 시 정확한 영역을 선택해주세요.
    - 시스템 보안 설정으로 인해 접근성 권한이 필요할 수 있습니다.
    - 키보드 이벤트 전송을 위해 보안 설정에서 터미널 또는 Python에 접근 권한을 허용해주세요.
3. 이미지 좌표 영역이 뷰어 영역을 벗어나면 안된다.
4. 반드시 키보드 오른쪽 방향키를 통해 다음 페이지 전환이 되어야 한다.
5. 페이지 수가 많을 경우 PDF 용량이 꽤 되므로 저장 공간이 여유가 있어야 한다.
6. PDF 재생성 오류 시 프로그램을 재실행한다.
