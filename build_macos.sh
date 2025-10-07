#!/bin/bash

# eBookToPdf macOS 실행 파일 빌드 스크립트

echo "eBookToPdf macOS 실행 파일 빌드 스크립트"
echo "========================================"

# Python 버전 확인
if ! command -v python3 &> /dev/null; then
    echo "오류: Python3가 설치되어 있지 않습니다."
    echo "Python3를 설치한 후 다시 시도해주세요."
    exit 1
fi

# 가상환경 생성 (없는 경우)
if [ ! -d "venv" ]; then
    echo "가상환경을 생성합니다..."
    python3 -m venv venv
fi

# 가상환경 활성화
echo "가상환경을 활성화합니다..."
source venv/bin/activate

# 패키지 설치
echo "필요한 패키지를 설치합니다..."
pip install -r requirements.txt
pip install pyinstaller

# 기존 빌드 디렉토리 정리
if [ -d "dist_macos" ]; then
    echo "기존 빌드 디렉토리를 정리합니다..."
    rm -rf dist_macos
fi

# PyInstaller로 실행 파일 생성
echo "macOS 실행 파일을 생성합니다..."
pyinstaller --onefile --windowed --name "ebook_to_pdf_macos" --distpath dist_macos eBookToPdf.py

if [ $? -eq 0 ]; then
    echo "빌드가 완료되었습니다!"
    echo "실행 파일 위치: dist_macos/ebook_to_pdf_macos"
    echo ""
    echo "실행 방법:"
    echo "  ./dist_macos/ebook_to_pdf_macos"
else
    echo "빌드 중 오류가 발생했습니다."
    exit 1
fi
