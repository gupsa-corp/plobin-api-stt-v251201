# WhisperLiveKit 서비스

## 서비스 개요
실시간 음성-텍스트 변환 서비스 (Speech-to-Text)

## 포트 정보
- 서비스 포트: 40002
- 내부 포트: 8000

## 실행 방법
```bash
cd ~/바탕화면/host/40002/plobin-api-stt-v251201/stt-whisperlivekit
sudo docker compose up -d
```

## 접속 정보
- URL: http://localhost:40002
- WebSocket: ws://localhost:40002/asr

## 설정 변경 (.env)
- WHISPER_MODEL: 모델 크기 (tiny, base, small, medium, large-v3)
- WHISPER_LANGUAGE: 언어 코드 (en, ko, ja 등)
- SERVICE_PORT: 서비스 포트 (40002)
