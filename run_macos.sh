#!/bin/bash

# eBookToPdf macOS 실행 스크립트

echo "eBookToPdf macOS 실행 스크립트"
echo "================================"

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

# 프로그램 실행
echo "eBookToPdf를 실행합니다..."
python3 eBookToPdf.py

echo "프로그램이 종료되었습니다."
