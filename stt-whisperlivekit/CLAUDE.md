# WhisperLiveKit 서비스

## 서비스 개요
실시간 음성-텍스트 변환 서비스 (Speech-to-Text)

**Repository**: https://github.com/gupsa-corp/plobin-api-stt-v251201

## 최초 설치 (순서대로 진행)

### 1. 사전 요구사항
- Docker + NVIDIA Container Toolkit 설치됨
- `nvidia-smi` 명령어로 GPU 확인 가능

### 2. 레포 클론
```bash
mkdir -p ~/바탕화면/host/40002
cd ~/바탕화면/host/40002
git clone https://github.com/gupsa-corp/plobin-api-stt-v251201.git
```

### 3. .env 파일 설정
```bash
cd ~/바탕화면/host/40002/plobin-api-stt-v251201/stt-whisperlivekit
cat > .env << 'EOF'
WHISPER_MODEL=base
WHISPER_LANGUAGE=en
SERVICE_PORT=40002
EOF
```

### 4. Docker 컨테이너 실행
```bash
sudo docker compose up -d
```

### 5. 상태 확인
```bash
# 로그 확인
sudo docker logs -f stt-whisperlivekit

# 웹 UI 접속 확인
curl http://localhost:40002/
```

## 일반 실행 (설치 후)
```bash
cd ~/바탕화면/host/40002/plobin-api-stt-v251201/stt-whisperlivekit
sudo docker compose up -d
```

## 포트 정보
- 서비스 포트: 40002
- 내부 포트: 8000

## 접속 정보
- 웹 UI: http://localhost:40002
- WebSocket: ws://localhost:40002/asr

## 설정 변경 (.env)
- `WHISPER_MODEL`: 모델 크기 (tiny, base, small, medium, large-v3)
- `WHISPER_LANGUAGE`: 언어 코드 (en, ko, ja 등)
- `SERVICE_PORT`: 서비스 포트 (40002)

## 트러블슈팅

### 모델 다운로드 느림
첫 실행 시 Whisper 모델 다운로드에 시간 소요. 로그로 진행 확인:
```bash
sudo docker logs -f stt-whisperlivekit
```

### GPU 인식 안됨
```bash
nvidia-smi  # GPU 확인
sudo systemctl restart docker  # Docker 재시작
```

### WebSocket 연결 실패
docker-compose.yml에서 포트 매핑 확인:
```yaml
ports:
  - "40002:8000"
```

## 재빌드 (코드 변경 시)
```bash
sudo docker compose down
sudo docker compose build --no-cache
sudo docker compose up -d
```
