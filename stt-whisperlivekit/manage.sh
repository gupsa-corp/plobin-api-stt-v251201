#!/bin/bash

# STT Service Management Script
# 사용법: ./manage.sh [start|stop|restart|status|logs|install-service|remove-service]

# 현재 스크립트 디렉토리 기준으로 경로 설정
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMPOSE_FILE="${SCRIPT_DIR}/docker-compose.yml"
SERVICE_NAME="stt-service"
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}.service"

case "$1" in
    start)
        echo "Starting STT service..."
        cd "${SCRIPT_DIR}"
        docker compose up -d
        echo "STT service started on port 40002"
        ;;
    stop)
        echo "Stopping STT service..."
        cd "${SCRIPT_DIR}"
        docker compose down
        echo "STT service stopped"
        ;;
    restart)
        echo "Restarting STT service..."
        cd "${SCRIPT_DIR}"
        docker compose down
        sleep 2
        docker compose up -d
        echo "STT service restarted"
        ;;
    status)
        echo "STT service status:"
        docker ps | grep stt-whisperlivekit-40002
        echo ""
        echo "Health check:"
        curl -s http://localhost:40002/api/info | python3 -m json.tool 2>/dev/null || echo "Service not responding"
        ;;
    logs)
        echo "STT service logs (last 50 lines):"
        docker logs --tail 50 stt-whisperlivekit-40002
        ;;
    install-service)
        echo "Installing systemd service..."
        # 동적으로 systemd 서비스 파일 생성
        sudo tee $SERVICE_FILE > /dev/null << EOF
[Unit]
Description=WhisperLiveKit STT Service (Port 40002)
Requires=docker.service
After=docker.service
StartLimitIntervalSec=0

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStartPre=-/usr/bin/docker compose -f ${SCRIPT_DIR}/docker-compose.yml down
ExecStart=/usr/bin/docker compose -f ${SCRIPT_DIR}/docker-compose.yml up -d
ExecStop=/usr/bin/docker compose -f ${SCRIPT_DIR}/docker-compose.yml down
TimeoutStartSec=120
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF
        sudo systemctl daemon-reload
        sudo systemctl enable $SERVICE_NAME
        echo "Systemd service installed and enabled"
        echo "Service file created at: $SERVICE_FILE"
        echo "Use: sudo systemctl start $SERVICE_NAME"
        ;;
    remove-service)
        echo "Removing systemd service..."
        sudo systemctl stop $SERVICE_NAME 2>/dev/null
        sudo systemctl disable $SERVICE_NAME 2>/dev/null
        sudo rm -f $SERVICE_FILE
        sudo systemctl daemon-reload
        echo "Systemd service removed"
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status|logs|install-service|remove-service}"
        echo ""
        echo "Commands:"
        echo "  start           - Start STT service"
        echo "  stop            - Stop STT service"
        echo "  restart         - Restart STT service"
        echo "  status          - Check service status"
        echo "  logs            - Show service logs"
        echo "  install-service - Install as systemd service (auto-start on boot)"
        echo "  remove-service  - Remove systemd service"
        exit 1
        ;;
esac