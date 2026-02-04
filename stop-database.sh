#!/bin/bash

echo "======================================"
echo "  停止 QA Healthcare 数据库服务"
echo "======================================"
echo ""

echo "🛑 停止 Docker Compose 服务..."
docker-compose down

echo ""
echo "✅ 数据库服务已停止！"
echo ""
echo "💡 提示:"
echo "  重新启动: ./start-database.sh"
echo "  删除数据卷: docker-compose down -v (⚠️ 会删除所有数据)"
echo ""
