.PHONY: dev prod health stop logs

# Chạy development (browser hiện ra màn hình, hot-reload)
dev:
	HEADLESS=false docker compose -f docker-compose.yml up --build

# Chạy production (browser ẩn, chạy nền)
prod:
	HEADLESS=true docker compose -f docker-compose.yml up -d --build

# Kiểm tra health
health:
	@curl -sf http://localhost:3001/api/status | python3 -m json.tool || echo "Backend not reachable"

# Dừng tất cả service
stop:
	docker compose -f docker-compose.yml down

# Xem logs
logs:
	docker compose -f docker-compose.yml logs -f
