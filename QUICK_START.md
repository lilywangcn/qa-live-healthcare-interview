# 🚀 快速启动指南

## 启动数据库服务

### 方式一：使用启动脚本（推荐）

```bash
./start-database.sh
```

### 方式二：手动启动

```bash
docker-compose up -d
```

## 验证服务

### 1. 查看服务状态

```bash
docker-compose ps
```

预期输出：
```
NAME                       COMMAND                  SERVICE       STATUS        PORTS
qa-healthcare-mysql        "docker-entrypoint.s…"   mysql         running       0.0.0.0:3306->3306/tcp
qa-healthcare-phpmyadmin   "/docker-entrypoint.…"   phpmyadmin    running       0.0.0.0:8081->80/tcp
```

### 2. 访问 phpMyAdmin

打开浏览器访问: **http://localhost:8081**

登录信息：
- 用户名: `root`
- 密码: `root123456`

### 3. 验证数据

在 phpMyAdmin 中：
1. 选择左侧的 `qa_healthcare` 数据库
2. 点击 `doctors` 表
3. 点击 "浏览" 查看数据

或使用命令行：

```bash
docker-compose exec mysql mysql -u root -proot123456 qa_healthcare -e "SELECT id, name, title, department, is_active FROM doctors;"
```

## 停止服务

### 方式一：使用停止脚本（推荐）

```bash
./stop-database.sh
```

### 方式二：手动停止

```bash
docker-compose down
```

## 常用操作

### 查看日志

```bash
# 查看所有日志
docker-compose logs

# 实时查看日志
docker-compose logs -f

# 查看 MySQL 日志
docker-compose logs mysql
```

### 重启服务

```bash
docker-compose restart
```

### 进入 MySQL 容器

```bash
docker-compose exec mysql bash
```

### 直接连接 MySQL

```bash
# 方法 1: 使用容器内的 mysql 客户端
docker-compose exec mysql mysql -u qauser -pqapass123 qa_healthcare

# 方法 2: 使用本地 mysql 客户端（需要本地安装 MySQL 客户端）
mysql -h localhost -P 3306 -u qauser -pqapass123 qa_healthcare
```

## 数据库连接信息

**应用连接配置** (已配置在 `server/qa-service-user/src/main/resources/application.properties`):
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/qa_healthcare
spring.datasource.username=qauser
spring.datasource.password=qapass123
```

**管理员连接**:
- Host: `localhost`
- Port: `3306`
- Database: `qa_healthcare`
- Username: `root`
- Password: `root123456`

## 故障排查

### 问题：端口被占用

**错误信息**: `port is already allocated`

**解决方案**: 修改 `docker-compose.yml` 中的端口映射
```yaml
ports:
  - "3307:3306"  # MySQL 使用 3307
  - "8082:80"    # phpMyAdmin 使用 8082
```

### 问题：服务启动失败

**解决方案**:
```bash
# 1. 查看日志
docker-compose logs

# 2. 完全重建
docker-compose down -v
docker-compose up -d
```

### 问题：数据库连接超时

**解决方案**: 等待 MySQL 健康检查完成（约 30-60 秒）
```bash
# 查看健康状态
docker-compose ps
```

## 下一步

查看详细文档：
- [DATABASE_SETUP.md](./DATABASE_SETUP.md) - 完整的数据库设置指南
- [DOCKER_SETUP_SUMMARY.md](./DOCKER_SETUP_SUMMARY.md) - 配置总结
