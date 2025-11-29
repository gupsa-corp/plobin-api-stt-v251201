# Plobin STT API Service

STT (Speech-to-Text) API 서비스입니다. WhisperLiveKit 기반으로 구축되었습니다.

## 📋 필수 다운로드 항목

### 1. Whisper 모델 파일들
다음 파일들을 `models/stt/` 디렉토리에 배치하세요:
```
models/stt/
├── base.pt        # Whisper base 모델 (용량: ~290MB)
└── small.pt       # Whisper small 모델 (용량: ~990MB)
```

### 2. Python 가상환경 설정
```bash
cd stt-whisperlivekit/
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 3. 필수 라이브러리들 (자동 설치됨)
- PyTorch + CUDA 지원
- Whisper
- WebSocket 지원 라이브러리들
- FastAPI/Uvicorn

## 🚀 실행 방법

### 방법 1: 관리 스크립트 사용 (권장)
```bash
cd stt-whisperlivekit/
./manage.sh start       # 서비스 시작
./manage.sh status      # 상태 확인
./manage.sh logs        # 로그 확인
./manage.sh stop        # 서비스 중지
```

### 방법 2: Docker Compose 직접 사용
```bash
cd stt-whisperlivekit/
docker compose up -d
```

## 📁 디렉토리 구조

```
.
├── stt-whisperlivekit/     # WhisperLiveKit 메인 코드
├── models/stt/             # Whisper 모델 파일들 (gitignore됨)
├── volumes/                # Docker 볼륨 (gitignore됨)
├── stt-image/              # Docker 빌드 관련
└── README.md
```

## ⚠️ 주의사항

- `models/stt/*.pt` 파일들은 용량이 커서 Git에 포함되지 않습니다
- `venv/` 가상환경은 로컬에서 직접 생성해야 합니다
- CUDA 라이브러리들은 `pip install` 시 자동으로 다운로드됩니다
- Docker 서비스는 포트 40002에서 실행됩니다

## 🌐 접근 URL

- HTTP: http://192.168.1.245:40002
- 도메인: http://api.stt.plobin.com:40002
- WebSocket: ws://api.stt.plobin.com:40002/asr

## 📖 API 문서

- Swagger UI: http://api.stt.plobin.com:40002/docs
- API Info: http://api.stt.plobin.com:40002/api/info