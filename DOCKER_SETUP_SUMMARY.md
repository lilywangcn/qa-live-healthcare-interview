# Docker 数据库部署完成总结

## ✅ 已完成的工作

### 1. 创建 Docker Compose 配置

**文件**: `docker-compose.yml`

配置了两个服务：
- **MySQL 8.0** - 主数据库服务
  - 端口: 3306
  - 数据库名: qa_healthcare
  - 用户名/密码: qauser/qapass123
  - Root密码: root123456
  - 字符集: utf8mb4
  - 时区: Asia/Shanghai
  - 健康检查: 已启用
  
- **phpMyAdmin** - 数据库管理界面
  - 端口: 8081
  - 访问地址: http://localhost:8081
  - 依赖 MySQL 健康检查通过后启动

### 2. 创建数据库初始化脚本

**目录**: `db/init/`

- **01-create-tables.sql** - 创建医生用户表
  - 表名: doctors
  - 字段: id, username, password, name, title, department, avatar, experience, specialties, is_active, created_at, updated_at
  - 索引: username, department, is_active
  - JSON 字段: specialties (存储专业领域数组)

- **02-insert-data.sql** - 插入初始数据
  - 从 `web/qa-web/src/data/doctor-user-list.json` 迁移的 5 位医生数据
  - 包含完整的医生信息和专业领域

### 3. 环境变量配置

**文件**: `.env` 和 `.env.example`

```env
MYSQL_ROOT_PASSWORD=root123456
MYSQL_DATABASE=qa_healthcare
MYSQL_USER=qauser
MYSQL_PASSWORD=qapass123
```

### 4. 更新后端配置

**文件**: `server/qa-service-user/src/main/resources/application.properties`

添加了：
- MySQL 数据库连接配置
- JPA/Hibernate 配置
- 显示 SQL 日志

**文件**: `server/qa-service-user/pom.xml`

添加了依赖：
- `spring-boot-starter-data-jpa` - JPA 支持
- `mysql-connector-j` - MySQL 驱动
- `lombok` - 简化实体类代码

### 5. 辅助脚本

- **start-database.sh** - 一键启动数据库服务
- **stop-database.sh** - 一键停止数据库服务
- 已添加可执行权限

### 6. 文档

- **DATABASE_SETUP.md** - 详细的数据库设置指南
- **DOCKER_SETUP_SUMMARY.md** - 本文档

### 7. Git 配置

**文件**: `.gitignore`

添加了：
- .env (环境变量文件)
- docker-compose.override.yml
- 数据库备份文件
- 其他临时文件

## 🚀 如何使用

### 快速启动（推荐）

```bash
# 使用启动脚本
./start-database.sh
```

### 手动启动

```bash
# 启动所有服务
docker-compose up -d

# 查看状态
docker-compose ps

# 查看日志
docker-compose logs -f
```

### 访问服务

1. **phpMyAdmin**: http://localhost:8081
   - 用户名: root
   - 密码: root123456

2. **MySQL 数据库**:
   ```bash
   mysql -h localhost -P 3306 -u qauser -p
   # 密码: qapass123
   ```

### 验证数据

```bash
# 查看医生数据
docker-compose exec mysql mysql -u root -proot123456 qa_healthcare -e "SELECT id, name, title, department FROM doctors;"
```

### 停止服务

```bash
# 使用停止脚本
./stop-database.sh

# 或手动停止
docker-compose down
```

## 📊 数据库结构

### doctors 表

```sql
CREATE TABLE doctors (
  id VARCHAR(50) PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  name VARCHAR(100) NOT NULL,
  title VARCHAR(50) NOT NULL,
  department VARCHAR(100) NOT NULL,
  avatar VARCHAR(500),
  experience VARCHAR(100),
  specialties JSON,
  is_active TINYINT(1) DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### 初始数据

| ID | 姓名 | 职称 | 科室 | 状态 |
|----|------|------|------|------|
| doc001 | 张伟医生 | 主任医师 | 心内科 | 在线 |
| doc002 | 李娜医生 | 副主任医师 | 儿科 | 在线 |
| doc003 | 王强医生 | 主治医师 | 骨科 | 在线 |
| doc004 | 刘敏医生 | 主任医师 | 妇产科 | 离线 |
| doc005 | 陈杰医生 | 副主任医师 | 消化内科 | 在线 |

## 📁 新增文件清单

```
qa-live-healthcare-interview/
├── docker-compose.yml               # Docker Compose 配置
├── .env                             # 环境变量（不提交到 Git）
├── .env.example                     # 环境变量示例
├── .gitignore                       # Git 忽略配置
├── start-database.sh                # 启动脚本
├── stop-database.sh                 # 停止脚本
├── DATABASE_SETUP.md                # 数据库设置指南
├── DOCKER_SETUP_SUMMARY.md          # 本文档
├── db/
│   └── init/
│       ├── 01-create-tables.sql     # 建表脚本
│       └── 02-insert-data.sql       # 初始数据脚本
└── server/
    └── qa-service-user/
        ├── pom.xml                  # 更新：添加数据库依赖
        └── src/main/resources/
            └── application.properties  # 更新：添加数据库配置
```

## 🔄 下一步工作

根据面试要求，接下来需要：

1. ✅ **已完成**: 创建 docker-compose.yml 和数据库
2. 🔜 **待完成**: 在 qa-service-user 中创建医生列表 API
   - 创建 Doctor Entity
   - 创建 DoctorRepository
   - 创建 DoctorService
   - 创建 DoctorController
3. 🔜 **待完成**: 前后端联调
4. 🔜 **待完成**: 编写 API 测试用例（curl）
5. 🔜 **待完成**: 编写 API 文档

## 📝 注意事项

1. **首次启动**: 初始化脚本只在数据库首次创建时执行
2. **数据持久化**: 数据存储在 Docker volume `mysql_data` 中
3. **密码安全**: 生产环境请修改默认密码
4. **端口冲突**: 如有端口冲突，请修改 docker-compose.yml 中的端口映射
5. **健康检查**: MySQL 启动后需要等待健康检查通过（约 30-60 秒）

## 🐛 故障排查

### 问题 1: 端口被占用
```bash
# 修改 docker-compose.yml 中的端口
ports:
  - "3307:3306"  # MySQL
  - "8082:80"    # phpMyAdmin
```

### 问题 2: 数据库未初始化
```bash
# 删除并重建
docker-compose down -v
docker-compose up -d
```

### 问题 3: 连接失败
```bash
# 查看日志
docker-compose logs mysql

# 等待健康检查
docker-compose ps
```

## 📚 参考文档

- 详细设置: [DATABASE_SETUP.md](./DATABASE_SETUP.md)
- Docker Compose: https://docs.docker.com/compose/
- MySQL 8.0: https://dev.mysql.com/doc/
- phpMyAdmin: https://docs.phpmyadmin.net/
