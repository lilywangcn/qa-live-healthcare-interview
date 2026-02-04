# qa-service-user API 文档

## 1. 概述

本文档描述了 qa-service-user 服务中的所有 API 接口，包括接口地址、请求方法、请求参数、响应格式以及测试方法。

qa-service-user 服务是一个用于管理医生用户信息的服务，提供了医生列表查询等功能。

## 2. API 列表

| API路径 | 请求方法 | 功能描述 |
|--------|---------|---------|
| /api/doctors | GET | 获取所有活跃医生列表 |
| /api/test/cors | GET | 测试 CORS 配置（GET 请求） |
| /api/test/cors | POST | 测试 CORS 配置（POST 请求） |
| /api/test/cors | OPTIONS | 处理 CORS 预检请求 |

## 3. API 详细说明

### 3.1 获取医生列表

**API路径**: `/api/doctors`  
**请求方法**: `GET`  
**功能描述**: 获取所有活跃医生的列表信息

#### 请求参数

无

#### 响应格式

```json
[
  {
    "id": "doc001",
    "username": "dr-zhang-wei",
    "password": "123456",
    "name": "张伟医生",
    "title": "主任医师",
    "department": "心内科",
    "avatar": "https://images.pexels.com/photos/5215024/pexels-photo-5215024.jpeg?auto=compress&cs=tinysrgb&w=400",
    "experience": "15年临床经验",
    "specialties": ["高血压", "冠心病", "心律失常"],
    "isActive": true
  },
  // 更多医生信息...
]
```

#### 响应字段说明

| 字段名 | 类型 | 描述 |
|-------|------|------|
| id | String | 医生ID |
| username | String | 用户名 |
| password | String | 密码 |
| name | String | 医生姓名 |
| title | String | 职称 |
| department | String | 科室 |
| avatar | String | 头像URL |
| experience | String | 临床经验 |
| specialties | Array<String> | 专长列表 |
| isActive | Boolean | 是否活跃 |

#### 测试方法

使用 curl 测试：

```bash
curl -X GET "http://localhost:8080/api/doctors" -H "Content-Type: application/json"
```

预期结果：返回 JSON 格式的医生列表，包含所有活跃医生的详细信息。

### 3.2 测试 CORS 配置（GET）

**API路径**: `/api/test/cors`  
**请求方法**: `GET`  
**功能描述**: 测试 CORS 配置是否正常工作（GET 请求）

#### 请求参数

无

#### 响应格式

```json
{
  "message": "CORS configuration is working!",
  "timestamp": 1634567890123,
  "service": "qa-service-user"
}
```

#### 响应字段说明

| 字段名 | 类型 | 描述 |
|-------|------|------|
| message | String | 响应消息 |
| timestamp | Long | 时间戳 |
| service | String | 服务名称 |

#### 测试方法

使用 curl 测试：

```bash
curl -X GET "http://localhost:8080/api/test/cors" -H "Content-Type: application/json"
```

预期结果：返回 JSON 格式的响应，包含 CORS 配置正常工作的消息。

### 3.3 测试 CORS 配置（POST）

**API路径**: `/api/test/cors`  
**请求方法**: `POST`  
**功能描述**: 测试 CORS 配置是否正常工作（POST 请求）

#### 请求参数

| 参数名 | 类型 | 位置 | 必选 | 描述 |
|-------|------|------|------|------|
| data | Object | body | 否 | 测试数据 |

#### 请求示例

```json
{
  "testField": "testValue"
}
```

#### 响应格式

```json
{
  "message": "POST request with CORS is working!",
  "receivedData": {
    "testField": "testValue"
  },
  "timestamp": 1634567890123,
  "service": "qa-service-user"
}
```

#### 响应字段说明

| 字段名 | 类型 | 描述 |
|-------|------|------|
| message | String | 响应消息 |
| receivedData | Object | 收到的请求数据 |
| timestamp | Long | 时间戳 |
| service | String | 服务名称 |

#### 测试方法

使用 curl 测试：

```bash
curl -X POST "http://localhost:8080/api/test/cors" -H "Content-Type: application/json" -d '{"testField": "testValue"}'
```

预期结果：返回 JSON 格式的响应，包含 POST 请求与 CORS 配置正常工作的消息，以及收到的测试数据。

### 3.4 处理 CORS 预检请求

**API路径**: `/api/test/cors`  
**请求方法**: `OPTIONS`  
**功能描述**: 处理 CORS 预检请求，Spring Boot 会自动处理

#### 请求参数

无

#### 响应格式

Spring Boot 会自动返回适当的 CORS 响应头。

#### 测试方法

使用 curl 测试：

```bash
curl -X OPTIONS "http://localhost:8080/api/test/cors" -H "Origin: http://localhost:3000" -H "Access-Control-Request-Method: POST"
```

预期结果：返回包含 CORS 响应头的 200 响应。

## 4. 测试脚本

### 4.1 医生列表 API 测试脚本

创建 `test_doctors_api.sh` 脚本：

```bash
#!/bin/bash

# 医生列表API测试脚本
echo "===== 医生列表API测试 ====="

# 测试1: 基本请求
echo "\n1. 基本请求测试:"
curl -X GET "http://localhost:8080/api/doctors" -H "Content-Type: application/json"

# 测试2: 验证响应状态码
echo "\n\n2. 响应状态码测试:"
curl -X GET -w "\nStatus Code: %{http_code}\n" "http://localhost:8080/api/doctors" -H "Content-Type: application/json" -o /dev/null

# 测试3: 响应时间测试
echo "\n\n3. 响应时间测试:"
curl -X GET -w "\nResponse Time: %{time_total} seconds\n" "http://localhost:8080/api/doctors" -H "Content-Type: application/json" -o /dev/null

# 测试4: 响应头测试
echo "\n\n4. 响应头测试:"
curl -X GET -I "http://localhost:8080/api/doctors"

# 测试5: JSON格式验证
echo "\n\n5. JSON格式验证:"
curl -X GET "http://localhost:8080/api/doctors" -H "Content-Type: application/json" | python -m json.tool

echo "\n\n===== 测试完成 ====="
```

执行脚本：

```bash
chmod +x test_doctors_api.sh
./test_doctors_api.sh
```

### 4.2 CORS 测试脚本

创建 `test_cors_api.sh` 脚本：

```bash
#!/bin/bash

# CORS API测试脚本
echo "===== CORS API测试 ====="

# 测试1: GET请求CORS
echo "\n1. GET请求CORS测试:"
curl -X GET -H "Origin: http://localhost:3000" "http://localhost:8080/api/test/cors"

# 测试2: POST请求CORS
echo "\n\n2. POST请求CORS测试:"
curl -X POST -H "Origin: http://localhost:3000" -H "Content-Type: application/json" -d '{"testField": "testValue"}' "http://localhost:8080/api/test/cors"

# 测试3: OPTIONS请求CORS
echo "\n\n3. OPTIONS请求CORS测试:"
curl -X OPTIONS -H "Origin: http://localhost:3000" -H "Access-Control-Request-Method: POST" -I "http://localhost:8080/api/test/cors"

echo "\n\n===== 测试完成 ====="
```

执行脚本：

```bash
chmod +x test_cors_api.sh
./test_cors_api.sh
```

## 5. 环境配置

### 5.1 数据库配置

qa-service-user 服务使用 MySQL 数据库存储医生信息。数据库配置在 `application.properties` 或 `application.yml` 文件中：

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/doctor?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai
spring.datasource.username=root
spring.datasource.password=
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
```

### 5.2 服务端口配置

服务默认运行在 8080 端口，可以在配置文件中修改：

```properties
server.port=8080
```
运行命令

```bash
cd /Users/lilycn/Downloads/qa-live-healthcare-interview/server/qa-service-user
./mvnw spring-boot:run
```

## 6. 常见问题

### 6.1 CORS 错误

如果前端页面出现 CORS 错误，请检查：
1. 后端服务是否正常运行
2. CORS 配置是否正确
3. 请求的 Origin 是否在允许的范围内

### 6.2 数据库连接错误

如果出现数据库连接错误，请检查：
1. MySQL 数据库是否正常运行
2. 数据库连接配置是否正确
3. 数据库用户是否具有相应的权限