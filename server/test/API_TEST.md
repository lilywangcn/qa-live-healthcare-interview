# API 测试文档

## 📋 目录

- [概述](#概述)
- [前置条件](#前置条件)
- [快速开始](#快速开始)
- [测试用例](#测试用例)
- [手动测试命令](#手动测试命令)
- [响应格式说明](#响应格式说明)
- [故障排查](#故障排查)

---

## 概述

本文档提供医生 API (`/api/doctors`) 的完整测试指南，包括自动化测试脚本和手动测试命令。

**API 基础地址**: `http://localhost:8080`

**API 前缀**: `/api/doctors`

---

## 前置条件

### 1. 环境要求

- **后端服务**: Spring Boot 应用运行在 `http://localhost:8080`
- **数据库**: MySQL 数据库已启动并包含测试数据
- **工具**: 
  - `curl` (命令行 HTTP 客户端)
  - `python3` (可选，用于格式化 JSON 输出)
  - `bc` (可选，用于响应时间计算)

### 2. 启动后端服务

```bash
# 方式 1: 使用 Maven
cd server/qa-service-user
mvn spring-boot:run

# 方式 2: 使用 IDE
# 在 IntelliJ IDEA 或 Eclipse 中运行 Application 主类
```

### 3. 验证服务状态

```bash
curl http://localhost:8080/api/doctors
```

如果返回 JSON 数据，说明服务运行正常。

---

## 快速开始

### 使用自动化测试脚本

```bash
# 1. 赋予脚本执行权限
chmod +x test-doctors-api.sh

# 2. 运行测试
./test-doctors-api.sh
```

### 输出示例

```
╔════════════════════════════════════════╗
║     医生 API 测试套件                  ║
║     Doctor API Test Suite             ║
╚════════════════════════════════════════╝

✅ 后端服务运行正常

📋 测试 1: 获取所有医生列表
========================================
ℹ️  请求: GET http://localhost:8080/api/doctors
✅ 成功: 获取所有医生列表 - HTTP 状态码: 200
✅ 成功: 响应包含 success: true
✅ 成功: 响应包含 data 字段
✅ 成功: 响应包含 total 字段

...

📊 测试总结
========================================
总测试数: 15
通过: 15
失败: 0

🎉 所有测试通过！
```

---

## 测试用例

### 测试 1: 获取所有医生列表

**描述**: 获取系统中所有医生的列表

**请求**:
```bash
curl -X GET http://localhost:8080/api/doctors
```

**预期结果**:
- HTTP 状态码: `200 OK`
- 响应包含 `success: true`
- 响应包含 `data` 数组
- 响应包含 `total` 字段（医生总数）
- 响应包含 `message` 字段

**成功响应示例**:
```json
{
  "success": true,
  "data": [
    {
      "id": "doctor1",
      "username": "dr_zhang",
      "name": "张伟",
      "title": "主任医师",
      "department": "心内科",
      "avatar": "https://example.com/avatar1.jpg",
      "experience": "20年临床经验",
      "specialties": ["心脏病", "高血压"],
      "isActive": true,
      "createdAt": "2024-01-01T10:00:00",
      "updatedAt": "2024-01-01T10:00:00"
    }
  ],
  "total": 1,
  "message": "获取医生列表成功"
}
```

---

### 测试 2: 获取在线医生列表

**描述**: 仅获取当前在线的医生

**请求**:
```bash
curl -X GET http://localhost:8080/api/doctors/active
```

**预期结果**:
- HTTP 状态码: `200 OK`
- 返回的所有医生 `isActive` 字段为 `true`

---

### 测试 3: 根据 ID 获取医生详情

**描述**: 通过医生 ID 获取单个医生的详细信息

**请求**:
```bash
# 替换 {id} 为实际的医生 ID
curl -X GET http://localhost:8080/api/doctors/{id}
```

**示例**:
```bash
curl -X GET http://localhost:8080/api/doctors/doctor1
```

**预期结果**:
- HTTP 状态码: `200 OK` (医生存在)
- HTTP 状态码: `404 Not Found` (医生不存在)

**成功响应示例**:
```json
{
  "success": true,
  "data": {
    "id": "doctor1",
    "username": "dr_zhang",
    "name": "张伟",
    "title": "主任医师",
    "department": "心内科",
    "avatar": "https://example.com/avatar1.jpg",
    "experience": "20年临床经验",
    "specialties": ["心脏病", "高血压"],
    "isActive": true
  },
  "message": "获取医生信息成功"
}
```

**失败响应示例**:
```json
{
  "success": false,
  "message": "医生不存在"
}
```

---

### 测试 4: 根据用户名获取医生信息

**描述**: 通过医生用户名获取医生信息

**请求**:
```bash
# 替换 {username} 为实际的用户名
curl -X GET http://localhost:8080/api/doctors/username/{username}
```

**示例**:
```bash
curl -X GET http://localhost:8080/api/doctors/username/dr_zhang
```

**预期结果**:
- HTTP 状态码: `200 OK` (用户存在)
- HTTP 状态码: `404 Not Found` (用户不存在)

---

### 测试 5: 根据科室查询医生

**描述**: 获取指定科室的所有医生

**请求**:
```bash
# 替换 {department} 为实际的科室名称
curl -X GET http://localhost:8080/api/doctors/department/{department}
```

**示例**:
```bash
curl -X GET http://localhost:8080/api/doctors/department/心内科

# 如果科室名称包含空格或特殊字符，需要 URL 编码
curl -X GET "http://localhost:8080/api/doctors/department/%E5%BF%83%E5%86%85%E7%A7%91"
```

**预期结果**:
- HTTP 状态码: `200 OK`
- 返回的医生都属于指定科室

---

### 测试 6: 医生登录

**描述**: 医生使用用户名和密码登录

**请求**:
```bash
curl -X POST http://localhost:8080/api/doctors/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "dr_zhang",
    "password": "password123"
  }'
```

**预期结果**:
- HTTP 状态码: `200 OK` (登录成功)
- HTTP 状态码: `400 Bad Request` (缺少参数)
- HTTP 状态码: `401 Unauthorized` (用户名或密码错误)

**成功响应示例**:
```json
{
  "success": true,
  "data": {
    "id": "doctor1",
    "username": "dr_zhang",
    "name": "张伟",
    "title": "主任医师",
    "department": "心内科",
    "isActive": true
  },
  "message": "登录成功"
}
```

**失败响应示例**:
```json
{
  "success": false,
  "message": "用户名或密码错误"
}
```

---

### 测试 7: CORS 跨域测试

**描述**: 验证 API 的跨域配置

**请求**:
```bash
curl -I -X OPTIONS http://localhost:8080/api/doctors \
  -H "Origin: http://localhost:3000" \
  -H "Access-Control-Request-Method: GET"
```

**预期响应头**:
```
Access-Control-Allow-Origin: http://localhost:3000
Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS, PATCH
Access-Control-Allow-Headers: *
Access-Control-Allow-Credentials: true
Access-Control-Max-Age: 3600
```

---

### 测试 8: 响应时间测试

**描述**: 测量 API 的响应速度

**请求**:
```bash
curl -o /dev/null -s -w "响应时间: %{time_total}s\n" \
  http://localhost:8080/api/doctors
```

**预期结果**:
- 响应时间应小于 1 秒

---

## 手动测试命令

### 使用 curl 进行测试

#### 1. 基本 GET 请求

```bash
# 获取所有医生
curl http://localhost:8080/api/doctors

# 格式化输出（需要 jq）
curl http://localhost:8080/api/doctors | jq

# 格式化输出（使用 Python）
curl http://localhost:8080/api/doctors | python3 -m json.tool
```

#### 2. 查看响应头

```bash
curl -i http://localhost:8080/api/doctors
```

#### 3. 查看详细请求信息

```bash
curl -v http://localhost:8080/api/doctors
```

#### 4. 保存响应到文件

```bash
curl http://localhost:8080/api/doctors -o doctors.json
```

#### 5. POST 请求示例

```bash
# 医生登录
curl -X POST http://localhost:8080/api/doctors/login \
  -H "Content-Type: application/json" \
  -d '{"username":"dr_zhang","password":"password123"}' \
  | python3 -m json.tool
```

#### 6. 测试错误情况

```bash
# 测试不存在的医生
curl http://localhost:8080/api/doctors/nonexistent-id

# 测试空用户名登录
curl -X POST http://localhost:8080/api/doctors/login \
  -H "Content-Type: application/json" \
  -d '{"username":"","password":""}'
```

---

## 响应格式说明

### 成功响应格式

所有成功的 API 响应都遵循以下格式：

```json
{
  "success": true,
  "data": <数据对象或数组>,
  "message": "操作成功的描述信息",
  "total": <可选，列表总数>
}
```

### 失败响应格式

所有失败的 API 响应都遵循以下格式：

```json
{
  "success": false,
  "message": "错误描述信息"
}
```

### HTTP 状态码

| 状态码 | 说明 | 示例场景 |
|--------|------|----------|
| `200 OK` | 请求成功 | 成功获取医生列表 |
| `400 Bad Request` | 请求参数错误 | 缺少必需参数 |
| `401 Unauthorized` | 未授权 | 用户名或密码错误 |
| `404 Not Found` | 资源不存在 | 医生 ID 不存在 |
| `500 Internal Server Error` | 服务器内部错误 | 数据库连接失败 |

---

## 故障排查

### 问题 1: 连接被拒绝

**错误信息**:
```
curl: (7) Failed to connect to localhost port 8080: Connection refused
```

**解决方案**:
1. 确认后端服务是否启动
2. 检查端口是否被占用
3. 验证防火墙设置

```bash
# 检查 8080 端口是否被占用
lsof -i :8080

# 或
netstat -an | grep 8080
```

---

### 问题 2: 404 Not Found

**错误信息**:
```json
{
  "timestamp": "2024-02-04T10:00:00.000+00:00",
  "status": 404,
  "error": "Not Found",
  "path": "/api/doctors"
}
```

**解决方案**:
1. 检查 API 路径是否正确
2. 确认 Controller 的 `@RequestMapping` 配置
3. 查看后端日志

---

### 问题 3: 跨域错误

**错误信息** (浏览器控制台):
```
Access to fetch at 'http://localhost:8080/api/doctors' from origin 
'http://localhost:3000' has been blocked by CORS policy
```

**解决方案**:
1. 检查 `CorsConfig.java` 配置
2. 确认前端地址在允许列表中
3. 验证 CORS 响应头

```bash
# 测试 CORS 头
curl -I -X OPTIONS http://localhost:8080/api/doctors \
  -H "Origin: http://localhost:3000"
```

---

### 问题 4: 数据库连接失败

**错误信息**:
```json
{
  "success": false,
  "message": "获取医生列表失败: Connection refused"
}
```

**解决方案**:
1. 确认 MySQL 服务是否启动
2. 检查数据库配置 (`application.properties`)
3. 验证数据库凭证

```bash
# 启动数据库
./start-database.sh

# 测试数据库连接
mysql -h localhost -u root -p
```

---

### 问题 5: 返回空列表

**响应**:
```json
{
  "success": true,
  "data": [],
  "total": 0,
  "message": "获取医生列表成功"
}
```

**解决方案**:
1. 检查数据库是否有数据
2. 执行数据库初始化脚本

```bash
# 查看数据库数据
mysql -u root -p -e "USE qa_healthcare; SELECT * FROM doctors;"

# 如果没有数据，执行初始化脚本
mysql -u root -p < db/init.sql
```

---

## 高级测试

### 性能测试

使用 Apache Bench (ab) 进行性能测试：

```bash
# 安装 ab (Mac)
brew install httpd

# 并发测试 100 个请求，10 个并发
ab -n 100 -c 10 http://localhost:8080/api/doctors
```

### 压力测试

使用 wrk 进行压力测试：

```bash
# 安装 wrk (Mac)
brew install wrk

# 测试 30 秒，10 个线程，100 个连接
wrk -t10 -c100 -d30s http://localhost:8080/api/doctors
```

---

## 附录

### 完整 API 端点列表

| 方法 | 端点 | 描述 |
|------|------|------|
| GET | `/api/doctors` | 获取所有医生列表 |
| GET | `/api/doctors/active` | 获取在线医生列表 |
| GET | `/api/doctors/{id}` | 根据 ID 获取医生详情 |
| GET | `/api/doctors/username/{username}` | 根据用户名获取医生信息 |
| GET | `/api/doctors/department/{department}` | 根据科室查询医生 |
| POST | `/api/doctors/login` | 医生登录 |

### 医生实体字段说明

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | String | 医生唯一标识 |
| `username` | String | 登录用户名 |
| `password` | String | 密码（返回时为 null） |
| `name` | String | 医生姓名 |
| `title` | String | 职称 |
| `department` | String | 科室 |
| `avatar` | String | 头像 URL |
| `experience` | String | 临床经验描述 |
| `specialties` | Array | 专业领域列表 |
| `isActive` | Boolean | 是否在线 |
| `createdAt` | DateTime | 创建时间 |
| `updatedAt` | DateTime | 更新时间 |

---

## 联系与支持

如有问题或建议，请联系开发团队或提交 Issue。

**测试脚本版本**: 1.0.0  
**最后更新**: 2024-02-04
