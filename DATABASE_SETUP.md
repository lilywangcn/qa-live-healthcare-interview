# 数据库设置指南

本文档说明如何使用 Docker Compose 启动 MySQL 数据库和 phpMyAdmin 管理界面。

## 📋 前置要求

- Docker (版本 20.10 或更高)
- Docker Compose (版本 2.0 或更高)

## 🚀 快速开始

### 1. 启动数据库服务

在项目根目录执行以下命令：

```bash
# 启动所有服务（MySQL + phpMyAdmin）
docker-compose up -d

# 查看服务状态
docker-compose ps

# 查看日志
docker-compose logs -f
```

### 2. 访问服务

启动成功后，可以通过以下方式访问：

- **MySQL 数据库**
  - 主机: `localhost`
  - 端口: `3306`
  - 数据库名: `qa_healthcare`
  - 用户名: `qauser`
  - 密码: `qapass123`
  - Root 密码: `root123456`

- **phpMyAdmin 管理界面**
  - 访问地址: http://localhost:8081
  - 用户名: `root`
  - 密码: `root123456`

### 3. 数据库初始化

数据库会在首次启动时自动执行初始化脚本（位于 `db/init/` 目录）：

1. `01-create-tables.sql` - 创建医生用户表
2. `02-insert-data.sql` - 插入初始医生数据

初始化脚本会自动将 `doctor-user-list.json` 中的数据迁移到 MySQL 数据库。

## 📊 数据库表结构

### doctors 表

| 字段名 | 类型 | 说明 |
|--------|------|------|
| id | VARCHAR(50) | 医生ID (主键) |
| username | VARCHAR(100) | 用户名 (唯一) |
| password | VARCHAR(255) | 密码 |
| name | VARCHAR(100) | 医生姓名 |
| title | VARCHAR(50) | 职称 |
| department | VARCHAR(100) | 科室 |
| avatar | VARCHAR(500) | 头像URL |
| experience | VARCHAR(100) | 临床经验 |
| specialties | JSON | 专业领域 (JSON数组) |
| is_active | TINYINT(1) | 是否在线 (1-在线, 0-离线) |
| created_at | TIMESTAMP | 创建时间 |
| updated_at | TIMESTAMP | 更新时间 |

## 🔧 常用命令

### 查看运行中的容器
```bash
docker-compose ps
```

### 停止服务
```bash
docker-compose stop
```

### 启动已停止的服务
```bash
docker-compose start
```

### 重启服务
```bash
docker-compose restart
```

### 停止并删除容器
```bash
docker-compose down
```

### 停止并删除容器及数据卷（⚠️ 会删除所有数据）
```bash
docker-compose down -v
```

### 查看日志
```bash
# 查看所有服务日志
docker-compose logs

# 查看特定服务日志
docker-compose logs mysql
docker-compose logs phpmyadmin

# 实时查看日志
docker-compose logs -f
```

### 进入 MySQL 容器
```bash
docker-compose exec mysql bash

# 在容器内连接 MySQL
mysql -u root -p
# 输入密码: root123456
```

### 执行 SQL 命令
```bash
# 直接执行 SQL
docker-compose exec mysql mysql -u root -p qa_healthcare -e "SELECT * FROM doctors;"

# 从文件执行 SQL
docker-compose exec -T mysql mysql -u root -p qa_healthcare < your-script.sql
```

## 🔍 验证数据

### 方法 1: 使用 phpMyAdmin

1. 访问 http://localhost:8081
2. 登录 (root/root123456)
3. 选择 `qa_healthcare` 数据库
4. 点击 `doctors` 表查看数据

### 方法 2: 使用命令行

```bash
docker-compose exec mysql mysql -u root -proot123456 qa_healthcare -e "SELECT id, name, title, department, is_active FROM doctors;"
```

预期输出：
```
+--------+----------------+-----------------+-----------------+-----------+
| id     | name           | title           | department      | is_active |
+--------+----------------+-----------------+-----------------+-----------+
| doc001 | 张伟医生       | 主任医师        | 心内科          |         1 |
| doc002 | 李娜医生       | 副主任医师      | 儿科            |         1 |
| doc003 | 王强医生       | 主治医师        | 骨科            |         1 |
| doc004 | 刘敏医生       | 主任医师        | 妇产科          |         0 |
| doc005 | 陈杰医生       | 副主任医师      | 消化内科        |         1 |
+--------+----------------+-----------------+-----------------+-----------+
```

## 🔐 安全建议

在生产环境中，请务必：

1. 修改默认密码（编辑 `.env` 文件）
2. 限制 phpMyAdmin 的访问（使用反向代理或 VPN）
3. 使用强密码策略
4. 定期备份数据库
5. 不要将 `.env` 文件提交到版本控制系统

## 🐛 故障排查

### 端口冲突

如果端口 3306 或 8081 已被占用，可以修改 `docker-compose.yml` 中的端口映射：

```yaml
ports:
  - "3307:3306"  # 将本地端口改为 3307
```

### 数据库连接失败

1. 确认容器正在运行: `docker-compose ps`
2. 查看日志: `docker-compose logs mysql`
3. 等待健康检查通过（可能需要 30-60 秒）

### 初始化脚本未执行

初始化脚本只在**首次创建数据库**时执行。如需重新初始化：

```bash
# 删除数据卷并重新创建
docker-compose down -v
docker-compose up -d
```

## 📚 参考资料

- [Docker Compose 官方文档](https://docs.docker.com/compose/)
- [MySQL Docker 镜像](https://hub.docker.com/_/mysql)
- [phpMyAdmin Docker 镜像](https://hub.docker.com/_/phpmyadmin)
