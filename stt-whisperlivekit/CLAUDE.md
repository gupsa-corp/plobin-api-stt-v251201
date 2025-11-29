# WhisperLiveKit 서비스

## 서비스 개요
실시간 음성-텍스트 변환 서비스 (Speech-to-Text)

## 포트 정보
- 서비스 포트: 40002
- 내부 포트: 8000

## 실행 방법

```bash
cd /home/gupsa/문서/Host/40002/stt-whisperlivekit
docker compose up -d
```

## 접속 정보
- URL: http://localhost:40002
- 관리자 ID: .env 파일의 SERVICE_ADMIN_ID 참조
- 관리자 비밀번호: .env 파일의 SERVICE_ADMIN_PASSWORD 참조

## 설정 변경
.env 파일에서 다음 항목을 수정할 수 있습니다:
- WHISPER_MODEL: 모델 크기 (tiny, base, small, medium, large-v3)
- WHISPER_LANGUAGE: 언어 코드 (en, ko, ja 등)
- ENABLE_DIARIZATION: 화자 식별 기능 (true/false)
- TARGET_LANGUAGE: 번역 대상 언어

## 주의사항
- 현재 CPU 버전으로 설정됨 (Dockerfile.cpu 사용)
- GPU 사용 시 docker-compose.yml에서 Dockerfile로 변경 필요
- 첫 실행 시 모델 다운로드로 시간이 소요될 수 있음
