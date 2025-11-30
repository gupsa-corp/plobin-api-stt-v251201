# 40002 STT API (WhisperLiveKit)

## 실행 방법
```bash
cd ~/바탕화면/host/40002/plobin-api-stt-v251201/stt-whisperlivekit
sudo docker compose up -d
```

## 상태 확인
```bash
curl http://localhost:40002/
# HTML 웹 인터페이스 반환
```

## 접속 URL
- 웹 UI: http://localhost:40002
- WebSocket: ws://localhost:40002/asr

## 설정 (.env)
```
WHISPER_MODEL=base
WHISPER_LANGUAGE=en
SERVICE_PORT=40002
```

## 재빌드
```bash
sudo docker compose build --no-cache
sudo docker compose up -d
```
