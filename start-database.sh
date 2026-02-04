#!/bin/bash

echo "======================================"
echo "  启动 QA Healthcare 数据库服务"
echo "======================================"
echo ""

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ 错误: Docker 未运行，请先启动 Docker"
    exit 1
fi

# 检查 .env 文件是否存在
if [ ! -f .env ]; then
    echo "⚠️  警告: .env 文件不存在，从 .env.example 创建"
    cp .env.example .env
fi

echo "🚀 启动 Docker Compose 服务..."
docker-compose up -d

echo ""
echo "⏳ 等待服务启动..."
sleep 5

# 检查服务状态
echo ""
echo "📊 服务状态:"
docker-compose ps

echo ""
echo "✅ 数据库服务已启动！"
echo ""
echo "📍 访问信息:"
echo "  MySQL 数据库:"
echo "    - 主机: localhost:3306"
echo "    - 数据库: qa_healthcare"
echo "    - 用户名: qauser"
echo "    - 密码: qapass123"
echo ""
echo "  phpMyAdmin 管理界面:"
echo "    - 地址: http://localhost:8081"
echo "    - 用户名: root"
echo "    - 密码: root123456"
echo ""
echo "📝 查看日志: docker-compose logs -f"
echo "🛑 停止服务: docker-compose down"
echo ""
