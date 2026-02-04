# QA Service User API 完整文档

## 📋 目录

- [1. 概述](#1-概述)
- [2. 快速开始](#2-快速开始)
- [3. 通用说明](#3-通用说明)
- [4. API 端点详解](#4-api-端点详解)
- [5. 数据模型](#5-数据模型)
- [6. 测试指南](#6-测试指南)
- [7. 常见问题](#7-常见问题)

---

## 1. 概述

### 1.1 服务信息

| 项目 | 内容 |
|------|------|
| **服务名称** | QA Service User |
| **服务版本** | 0.0.1-SNAPSHOT |
| **基础URL** | `http://localhost:8080` |
| **数据格式** | JSON |
| **字符编码** | UTF-8 |
| **开发语言** | Java 17 + Spring Boot 3.x |
| **数据库** | MySQL 8.0+ |

### 1.2 功能特性

- ✅ **医生信息管理**: 完整的医生 CRUD 操作
- ✅ **医生认证**: 用户名密码登录
- ✅ **多维度查询**: 支持按 ID、用户名、科室查询
- ✅ **在线状态管理**: 实时医生在线状态
- ✅ **CORS 支持**: 完整的跨域资源共享配置
- ✅ **数据安全**: 密码字段自动脱敏
- ✅ **系统监控**: Spring Boot Actuator 健康检查
- ✅ **生产就绪**: 包含日志、监控、健康检查

### 1.3 技术栈

- **后端框架**: Spring Boot 3.x
- **数据访问**: Spring JDBC
- **数据库**: MySQL 8.0+
- **构建工具**: Maven
- **监控**: Spring Boot Actuator
- **跨域**: Spring CORS Configuration

---

## 2. 快速开始

### 2.1 环境要求

```
✓ Java 17 或更高版本
✓ Maven 3.6+
✓ MySQL 8.0+
✓ curl（用于 API 测试）
```

### 2.2 启动服务

#### 方式一：使用 Maven

```bash
cd server/qa-service-user
mvn clean install
mvn spring-boot:run
```

#### 方式二：使用 JAR

```bash
cd server/qa-service-user
mvn clean package
java -jar target/qa-service-user-0.0.1-SNAPSHOT.jar
```

#### 方式三：使用 IDE

在 IntelliJ IDEA 或 Eclipse 中直接运行 `Application.java` 主类。

### 2.3 验证服务

```bash
# 健康检查
curl http://localhost:8080/actuator/health

# 测试 API
curl http://localhost:8080/api/doctors

# 查看应用信息
curl http://localhost:8080/actuator/info
```

### 2.4 运行自动化测试

```bash
# 赋予执行权限
chmod +x test-doctors-api.sh

# 运行测试脚本
./test-doctors-api.sh
```

---

## 3. 通用说明

### 3.1 响应格式

#### 成功响应

所有成功的 API 响应遵循统一格式：

```json
{
  "success": true,
  "data": <数据对象或数组>,
  "message": "操作成功的描述信息",
  "total": <可选，列表总数>
}
```

**字段说明**：

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `success` | Boolean | 是 | 操作是否成功，成功为 `true` |
| `data` | Object/Array | 是 | 返回的实际数据 |
| `message` | String | 是 | 操作结果的描述信息 |
| `total` | Integer | 否 | 列表数据的总数量（仅列表接口返回）|

#### 失败响应

所有失败的 API 响应遵循统一格式：

```json
{
  "success": false,
  "message": "错误描述信息"
}
```

### 3.2 HTTP 状态码

| 状态码 | 说明 | 使用场景 |
|--------|------|----------|
| `200 OK` | 请求成功 | 成功获取数据、操作完成 |
| `400 Bad Request` | 请求参数错误 | 缺少必需参数、参数格式错误、参数值无效 |
| `401 Unauthorized` | 未授权 | 登录失败、认证信息无效 |
| `404 Not Found` | 资源不存在 | 请求的医生 ID 不存在、路径错误 |
| `500 Internal Server Error` | 服务器内部错误 | 数据库连接失败、未处理的异常 |

### 3.3 认证机制

**当前版本**: 
- 医生登录接口返回医生信息
- 前端需自行管理会话状态（如使用 localStorage 或 Vuex）
- API 调用暂不需要携带认证 Token

**未来规划**:
- JWT Token 认证
- OAuth 2.0 集成
- 基于角色的权限控制（RBAC）

### 3.4 跨域配置

服务已配置 CORS，支持以下来源：
- `http://localhost:*`
- `http://127.0.0.1:*`

支持的 HTTP 方法：
- GET, POST, PUT, DELETE, OPTIONS, PATCH

---

## 4. API 端点详解

### 4.1 医生管理 API

#### 4.1.1 获取所有医生列表

获取系统中所有医生的信息列表。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /api/doctors` |
| **认证要求** | 无 |
| **请求参数** | 无 |

**请求示例**

```bash
curl -X GET http://localhost:8080/api/doctors
```

**成功响应** (200 OK)

```json
{
  "success": true,
  "data": [
    {
      "id": "doctor1",
      "username": "dr_zhang",
      "password": null,
      "name": "张伟",
      "title": "主任医师",
      "department": "心内科",
      "avatar": "https://example.com/avatar1.jpg",
      "experience": "20年临床经验",
      "specialties": ["心脏病", "高血压", "冠心病"],
      "isActive": true,
      "createdAt": "2024-01-01T10:00:00",
      "updatedAt": "2024-01-01T10:00:00"
    },
    {
      "id": "doctor2",
      "username": "dr_li",
      "password": null,
      "name": "李娜",
      "title": "副主任医师",
      "department": "儿科",
      "avatar": "https://example.com/avatar2.jpg",
      "experience": "15年临床经验",
      "specialties": ["儿童常见病", "儿童保健", "新生儿护理"],
      "isActive": true,
      "createdAt": "2024-01-02T10:00:00",
      "updatedAt": "2024-01-02T10:00:00"
    }
  ],
  "total": 2,
  "message": "获取医生列表成功"
}
```

**注意事项**
- ⚠️ 返回的医生对象中 `password` 字段已被设置为 `null`（安全保护）
- 📋 列表包含所有状态的医生（在线和离线）
- 🔄 数据按创建时间排序

**使用场景**
- 医生列表页面展示
- 系统管理后台
- 数据统计分析

---

#### 4.1.2 获取在线医生列表

仅获取当前在线（`isActive = true`）的医生列表。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /api/doctors/active` |
| **认证要求** | 无 |
| **请求参数** | 无 |

**请求示例**

```bash
curl -X GET http://localhost:8080/api/doctors/active
```

**成功响应** (200 OK)

```json
{
  "success": true,
  "data": [
    {
      "id": "doctor1",
      "username": "dr_zhang",
      "password": null,
      "name": "张伟",
      "title": "主任医师",
      "department": "心内科",
      "avatar": "https://example.com/avatar1.jpg",
      "experience": "20年临床经验",
      "specialties": ["心脏病", "高血压", "冠心病"],
      "isActive": true,
      "createdAt": "2024-01-01T10:00:00",
      "updatedAt": "2024-01-01T10:00:00"
    }
  ],
  "total": 1,
  "message": "获取在线医生列表成功"
}
```

**使用场景**
- 在线咨询页面
- 显示可咨询的医生
- 实时医生状态展示

**业务说明**
- 只返回 `isActive = true` 的医生
- 适用于需要立即咨询的场景
- 数据实时更新

---

#### 4.1.3 根据 ID 获取医生详情

通过医生的唯一标识符获取单个医生的详细信息。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /api/doctors/{id}` |
| **认证要求** | 无 |
| **请求参数** | 路径参数 |

**路径参数**

| 参数 | 类型 | 必填 | 说明 | 示例 |
|------|------|------|------|------|
| `id` | String | 是 | 医生唯一标识符 | doctor1 |

**请求示例**

```bash
# 成功案例
curl -X GET http://localhost:8080/api/doctors/doctor1

# 失败案例（医生不存在）
curl -X GET http://localhost:8080/api/doctors/nonexistent-id
```

**成功响应** (200 OK)

```json
{
  "success": true,
  "data": {
    "id": "doctor1",
    "username": "dr_zhang",
    "password": null,
    "name": "张伟",
    "title": "主任医师",
    "department": "心内科",
    "avatar": "https://example.com/avatar1.jpg",
    "experience": "20年临床经验",
    "specialties": ["心脏病", "高血压", "冠心病"],
    "isActive": true,
    "createdAt": "2024-01-01T10:00:00",
    "updatedAt": "2024-01-01T10:00:00"
  },
  "message": "获取医生信息成功"
}
```

**失败响应** (404 Not Found)

```json
{
  "success": false,
  "message": "医生不存在"
}
```

**使用场景**
- 医生详情页面
- 预约挂号前查看医生信息
- 咨询界面显示医生资料

---

#### 4.1.4 根据用户名获取医生信息

通过医生的登录用户名获取医生信息。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /api/doctors/username/{username}` |
| **认证要求** | 无 |
| **请求参数** | 路径参数 |

**路径参数**

| 参数 | 类型 | 必填 | 说明 | 示例 |
|------|------|------|------|------|
| `username` | String | 是 | 医生登录用户名 | dr_zhang |

**请求示例**

```bash
# 成功案例
curl -X GET http://localhost:8080/api/doctors/username/dr_zhang

# 失败案例
curl -X GET http://localhost:8080/api/doctors/username/nonexistent
```

**成功响应** (200 OK)

```json
{
  "success": true,
  "data": {
    "id": "doctor1",
    "username": "dr_zhang",
    "password": null,
    "name": "张伟",
    "title": "主任医师",
    "department": "心内科",
    "avatar": "https://example.com/avatar1.jpg",
    "experience": "20年临床经验",
    "specialties": ["心脏病", "高血压", "冠心病"],
    "isActive": true,
    "createdAt": "2024-01-01T10:00:00",
    "updatedAt": "2024-01-01T10:00:00"
  },
  "message": "获取医生信息成功"
}
```

**失败响应** (404 Not Found)

```json
{
  "success": false,
  "message": "医生不存在"
}
```

**使用场景**
- 根据 URL 中的用户名展示医生主页
- 咨询页面路由（如 `/consultation/dr_zhang`）
- 用户搜索功能

---

#### 4.1.5 根据科室查询医生

获取指定科室的所有医生列表。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /api/doctors/department/{department}` |
| **认证要求** | 无 |
| **请求参数** | 路径参数 |

**路径参数**

| 参数 | 类型 | 必填 | 说明 | 示例 |
|------|------|------|------|------|
| `department` | String | 是 | 科室名称 | 心内科 |

**请求示例**

```bash
# 普通查询
curl -X GET http://localhost:8080/api/doctors/department/心内科

# URL 编码（推荐）
curl -X GET "http://localhost:8080/api/doctors/department/%E5%BF%83%E5%86%85%E7%A7%91"

# 使用 curl 自动编码
curl -X GET --data-urlencode "http://localhost:8080/api/doctors/department/心内科"
```

**成功响应** (200 OK)

```json
{
  "success": true,
  "data": [
    {
      "id": "doctor1",
      "username": "dr_zhang",
      "password": null,
      "name": "张伟",
      "title": "主任医师",
      "department": "心内科",
      "avatar": "https://example.com/avatar1.jpg",
      "experience": "20年临床经验",
      "specialties": ["心脏病", "高血压", "冠心病"],
      "isActive": true,
      "createdAt": "2024-01-01T10:00:00",
      "updatedAt": "2024-01-01T10:00:00"
    },
    {
      "id": "doctor3",
      "username": "dr_wang",
      "password": null,
      "name": "王芳",
      "title": "主治医师",
      "department": "心内科",
      "avatar": "https://example.com/avatar3.jpg",
      "experience": "10年临床经验",
      "specialties": ["心律失常", "心脏病"],
      "isActive": false,
      "createdAt": "2024-01-03T10:00:00",
      "updatedAt": "2024-01-03T10:00:00"
    }
  ],
  "total": 2,
  "message": "获取科室医生列表成功"
}
```

**使用场景**
- 按科室筛选医生
- 科室医生列表页面
- 专科咨询入口

**注意事项**
- 中文科室名需要 URL 编码
- 返回该科室的所有医生（包括离线）
- 大小写敏感

---

#### 4.1.6 医生登录

医生使用用户名和密码进行登录认证。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `POST /api/doctors/login` |
| **认证要求** | 无 |
| **Content-Type** | application/json |

**请求参数**

| 参数 | 类型 | 必填 | 说明 | 示例 |
|------|------|------|------|------|
| `username` | String | 是 | 登录用户名 | dr_zhang |
| `password` | String | 是 | 登录密码 | password123 |

**请求示例**

```bash
curl -X POST http://localhost:8080/api/doctors/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "dr_zhang",
    "password": "password123"
  }'
```

**成功响应** (200 OK)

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
    "specialties": ["心脏病", "高血压", "冠心病"],
    "isActive": true
  },
  "message": "登录成功"
}
```

**失败响应** (400 Bad Request - 参数缺失)

```json
{
  "success": false,
  "message": "用户名和密码不能为空"
}
```

**失败响应** (401 Unauthorized - 认证失败)

```json
{
  "success": false,
  "message": "用户名或密码错误"
}
```

**使用场景**
- 医生登录页面
- 医生工作台认证
- 移动端医生端登录

**安全建议**
- ⚠️ 生产环境必须使用 HTTPS
- 🔒 建议实施密码加密传输
- 🔑 未来将实施 JWT Token 机制
- 📝 建议记录登录日志

---

### 4.2 测试相关 API

#### 4.2.1 测试 CORS (GET)

测试跨域资源共享（CORS）配置是否正常工作。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /api/test/cors` |
| **认证要求** | 无 |
| **请求参数** | 无 |

**请求示例**

```bash
curl -X GET http://localhost:8080/api/test/cors
```

**响应示例** (200 OK)

```json
{
  "message": "CORS configuration is working!",
  "timestamp": 1707024000000,
  "service": "qa-service-user"
}
```

**使用场景**
- 验证 CORS 配置
- 前端跨域调试
- 开发环境测试

---

#### 4.2.2 测试 CORS (POST)

测试 POST 请求的跨域功能。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `POST /api/test/cors` |
| **认证要求** | 无 |
| **Content-Type** | application/json |

**请求参数**

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `data` | Object | 否 | 任意测试数据 |

**请求示例**

```bash
curl -X POST http://localhost:8080/api/test/cors \
  -H "Content-Type: application/json" \
  -d '{
    "test": "data",
    "value": 123
  }'
```

**响应示例** (200 OK)

```json
{
  "message": "POST request with CORS is working!",
  "receivedData": {
    "test": "data",
    "value": 123
  },
  "timestamp": 1707024000000,
  "service": "qa-service-user"
}
```

---

#### 4.2.3 CORS 预检请求 (OPTIONS)

处理跨域预检请求。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `OPTIONS /api/test/cors` |
| **认证要求** | 无 |

**请求示例**

```bash
curl -X OPTIONS http://localhost:8080/api/test/cors \
  -H "Origin: http://localhost:3000" \
  -H "Access-Control-Request-Method: POST" \
  -H "Access-Control-Request-Headers: Content-Type" \
  -I
```

**响应头示例**

```
HTTP/1.1 200
Access-Control-Allow-Origin: http://localhost:3000
Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS, PATCH
Access-Control-Allow-Headers: *
Access-Control-Allow-Credentials: true
Access-Control-Max-Age: 3600
Content-Length: 0
```

---

### 4.3 系统监控 API

系统提供 Spring Boot Actuator 监控端点，用于健康检查和系统监控。

#### 4.3.1 健康检查

检查服务及其依赖组件的健康状态。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /actuator/health` |
| **认证要求** | 无 |

**请求示例**

```bash
curl http://localhost:8080/actuator/health
```

**响应示例** (200 OK)

```json
{
  "status": "UP",
  "components": {
    "db": {
      "status": "UP",
      "details": {
        "database": "MySQL",
        "validationQuery": "isValid()"
      }
    },
    "diskSpace": {
      "status": "UP",
      "details": {
        "total": 250685575168,
        "free": 100000000000,
        "threshold": 10485760,
        "exists": true
      }
    },
    "ping": {
      "status": "UP"
    }
  }
}
```

**状态说明**

| 状态 | 说明 |
|------|------|
| `UP` | 组件运行正常 |
| `DOWN` | 组件故障 |
| `OUT_OF_SERVICE` | 组件暂停服务 |
| `UNKNOWN` | 状态未知 |

---

#### 4.3.2 应用信息

获取应用的基本信息和配置。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /actuator/info` |
| **认证要求** | 无 |

**请求示例**

```bash
curl http://localhost:8080/actuator/info
```

**响应示例** (200 OK)

```json
{
  "app": {
    "name": "qa-service-user",
    "description": "QA Service User - Healthcare QA System User Management Service",
    "version": "0.0.1-SNAPSHOT",
    "encoding": "UTF-8",
    "java": {
      "version": "17"
    }
  },
  "team": "QA Healthcare Team",
  "environment": "development",
  "build": {
    "timestamp": "2025-11-03"
  },
  "features": "CORS,Actuator,Health Checks,User Management,MySQL Database"
}
```

---

#### 4.3.3 系统指标

获取系统性能指标和统计信息。

**基本信息**

| 项目 | 内容 |
|------|------|
| **接口地址** | `GET /actuator/metrics` |
| **认证要求** | 无 |

**请求示例**

```bash
# 获取所有可用指标列表
curl http://localhost:8080/actuator/metrics

# 获取特定指标（JVM 内存使用）
curl http://localhost:8080/actuator/metrics/jvm.memory.used

# 获取 HTTP 请求统计
curl http://localhost:8080/actuator/metrics/http.server.requests
```

**可用指标示例**

- `jvm.memory.used` - JVM 内存使用
- `jvm.memory.max` - JVM 最大内存
- `jvm.threads.live` - 活动线程数
- `http.server.requests` - HTTP 请求统计
- `jdbc.connections.active` - 活动数据库连接数

---

## 5. 数据模型

### 5.1 Doctor（医生实体）

医生实体的完整数据结构。

#### TypeScript 定义

```typescript
interface Doctor {
  id: string;              // 医生唯一标识
  username: string;        // 登录用户名
  password: string | null; // 密码（API 返回时为 null）
  name: string;            // 医生姓名
  title: string;           // 职称
  department: string;      // 科室
  avatar: string;          // 头像 URL
  experience: string;      // 临床经验描述
  specialties: string[];   // 专业领域列表
  isActive: boolean;       // 是否在线
  createdAt: string;       // 创建时间（ISO 8601）
  updatedAt: string;       // 更新时间（ISO 8601）
}
```

#### Java 定义

```java
public class Doctor {
    private String id;
    private String username;
    private String password;
    private String name;
    private String title;
    private String department;
    private String avatar;
    private String experience;
    private List<String> specialties;
    private Boolean isActive;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
```

#### 字段详细说明

| 字段 | 类型 | 可空 | 说明 | 示例值 |
|------|------|------|------|--------|
| `id` | String | 否 | 医生唯一标识符 | "doctor1" |
| `username` | String | 否 | 登录用户名，系统唯一 | "dr_zhang" |
| `password` | String | 是 | 密码，API 返回时始终为 null | null |
| `name` | String | 否 | 医生真实姓名 | "张伟" |
| `title` | String | 否 | 职称 | "主任医师" |
| `department` | String | 否 | 所属科室 | "心内科" |
| `avatar` | String | 否 | 头像图片 URL | "https://..." |
| `experience` | String | 否 | 临床经验描述 | "20年临床经验" |
| `specialties` | Array | 否 | 专业领域列表 | ["心脏病", "高血压"] |
| `isActive` | Boolean | 否 | 在线状态 | true |
| `createdAt` | String | 否 | 创建时间，ISO 8601 格式 | "2024-01-01T10:00:00" |
| `updatedAt` | String | 否 | 最后更新时间 | "2024-01-01T10:00:00" |

#### 数据示例

```json
{
  "id": "doctor1",
  "username": "dr_zhang",
  "password": null,
  "name": "张伟",
  "title": "主任医师",
  "department": "心内科",
  "avatar": "https://randomuser.me/api/portraits/men/1.jpg",
  "experience": "20年临床经验，擅长心血管疾病的诊断和治疗",
  "specialties": [
    "心脏病",
    "高血压",
    "冠心病",
    "心律失常"
  ],
  "isActive": true,
  "createdAt": "2024-01-01T10:00:00",
  "updatedAt": "2024-01-15T14:30:00"
}
```

---

## 6. 测试指南

### 6.1 自动化测试

项目提供完整的自动化测试脚本。

#### 运行测试脚本

```bash
# 1. 赋予执行权限（首次运行）
chmod +x test-doctors-api.sh

# 2. 运行测试
./test-doctors-api.sh
```

#### 测试覆盖范围

自动化测试脚本包含以下测试用例：

1. ✅ **服务可用性测试** - 检查后端服务是否运行
2. ✅ **获取所有医生列表** - 测试 GET /api/doctors
3. ✅ **获取在线医生列表** - 测试 GET /api/doctors/active
4. ✅ **根据 ID 获取医生** - 测试 GET /api/doctors/{id}
5. ✅ **根据用户名获取医生** - 测试 GET /api/doctors/username/{username}
6. ✅ **根据科室查询医生** - 测试 GET /api/doctors/department/{department}
7. ✅ **医生登录测试** - 测试 POST /api/doctors/login（多场景）
8. ✅ **404 错误测试** - 测试不存在的资源
9. ✅ **CORS 测试** - 测试跨域配置
10. ✅ **响应时间测试** - 测试 API 性能

#### 测试输出示例

```
╔════════════════════════════════════════╗
║     医生 API 测试套件                  ║
║     Doctor API Test Suite             ║
╚════════════════════════════════════════╝

✅ 后端服务运行正常

📋 测试 1: 获取所有医生列表
========================================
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

### 6.2 手动测试

#### 使用 curl 测试

```bash
# 测试 1: 获取所有医生
curl http://localhost:8080/api/doctors | python3 -m json.tool

# 测试 2: 获取在线医生
curl http://localhost:8080/api/doctors/active | python3 -m json.tool

# 测试 3: 根据 ID 获取医生
curl http://localhost:8080/api/doctors/doctor1 | python3 -m json.tool

# 测试 4: 根据用户名获取医生
curl http://localhost:8080/api/doctors/username/dr_zhang | python3 -m json.tool

# 测试 5: 根据科室查询
curl "http://localhost:8080/api/doctors/department/心内科" | python3 -m json.tool

# 测试 6: 医生登录
curl -X POST http://localhost:8080/api/doctors/login \
  -H "Content-Type: application/json" \
  -d '{"username":"dr_zhang","password":"password123"}' \
  | python3 -m json.tool

# 测试 7: 测试 CORS
curl http://localhost:8080/api/test/cors | python3 -m json.tool

# 测试 8: 健康检查
curl http://localhost:8080/actuator/health | python3 -m json.tool

# 测试 9: 应用信息
curl http://localhost:8080/actuator/info | python3 -m json.tool

# 测试 10: 查看响应时间
curl -o /dev/null -s -w "响应时间: %{time_total}s\n" \
  http://localhost:8080/api/doctors
```

### 6.3 使用 Postman 测试

#### 导入 Postman Collection

1. 打开 Postman
2. 点击 "Import" 按钮
3. 选择 "Raw text" 标签
4. 将以下 JSON 粘贴并导入

```json
{
  "info": {
    "name": "QA Service User API",
    "description": "医疗问答系统用户服务 API 测试集合",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "variable": [
    {
      "key": "baseUrl",
      "value": "http://localhost:8080",
      "type": "string"
    }
  ],
  "item": [
    {
      "name": "医生管理",
      "item": [
        {
          "name": "获取所有医生",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/api/doctors"
          }
        },
        {
          "name": "获取在线医生",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/api/doctors/active"
          }
        },
        {
          "name": "根据ID获取医生",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/api/doctors/doctor1"
          }
        },
        {
          "name": "根据用户名获取医生",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/api/doctors/username/dr_zhang"
          }
        },
        {
          "name": "根据科室查询医生",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/api/doctors/department/心内科"
          }
        },
        {
          "name": "医生登录",
          "request": {
            "method": "POST",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"username\": \"dr_zhang\",\n  \"password\": \"password123\"\n}"
            },
            "url": "{{baseUrl}}/api/doctors/login"
          }
        }
      ]
    },
    {
      "name": "测试接口",
      "item": [
        {
          "name": "测试CORS-GET",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/api/test/cors"
          }
        },
        {
          "name": "测试CORS-POST",
          "request": {
            "method": "POST",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"test\": \"data\"\n}"
            },
            "url": "{{baseUrl}}/api/test/cors"
          }
        }
      ]
    },
    {
      "name": "系统监控",
      "item": [
        {
          "name": "健康检查",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/actuator/health"
          }
        },
        {
          "name": "应用信息",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/actuator/info"
          }
        },
        {
          "name": "系统指标列表",
          "request": {
            "method": "GET",
            "header": [],
            "url": "{{baseUrl}}/actuator/metrics"
          }
        }
      ]
    }
  ]
}
```

### 6.4 前端集成测试

#### Vue 3 + Fetch

```vue
<script setup>
import { ref, onMounted } from 'vue';

const doctors = ref([]);
const loading = ref(false);
const error = ref(null);

// 获取医生列表
const fetchDoctors = async () => {
  loading.value = true;
  error.value = null;
  
  try {
    const response = await fetch('/api/doctors');
    
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    
    const result = await response.json();
    
    if (result.success) {
      doctors.value = result.data;
    } else {
      throw new Error(result.message);
    }
  } catch (err) {
    error.value = err.message;
    console.error('获取医生列表失败:', err);
  } finally {
    loading.value = false;
  }
};

// 医生登录
const login = async (username, password) => {
  try {
    const response = await fetch('/api/doctors/login', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ username, password }),
    });
    
    const result = await response.json();
    
    if (result.success) {
      // 保存登录信息
      localStorage.setItem('currentDoctor', JSON.stringify(result.data));
      return result.data;
    } else {
      throw new Error(result.message);
    }
  } catch (err) {
    console.error('登录失败:', err);
    throw err;
  }
};

onMounted(() => {
  fetchDoctors();
});
</script>

<template>
  <div>
    <div v-if="loading">加载中...</div>
    <div v-else-if="error">错误: {{ error }}</div>
    <div v-else>
      <div v-for="doctor in doctors" :key="doctor.id">
        <h3>{{ doctor.name }}</h3>
        <p>{{ doctor.title }} - {{ doctor.department }}</p>
      </div>
    </div>
  </div>
</template>
```

#### JavaScript + Axios

```javascript
import axios from 'axios';

const BASE_URL = 'http://localhost:8080';

// 配置 axios 实例
const api = axios.create({
  baseURL: BASE_URL,
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
});

// 响应拦截器
api.interceptors.response.use(
  (response) => {
    // 检查业务成功标识
    if (response.data.success === false) {
      return Promise.reject(new Error(response.data.message));
    }
    return response.data;
  },
  (error) => {
    console.error('请求失败:', error);
    return Promise.reject(error);
  }
);

// API 方法
export const doctorApi = {
  // 获取所有医生
  getAllDoctors: () => api.get('/api/doctors'),
  
  // 获取在线医生
  getActiveDoctors: () => api.get('/api/doctors/active'),
  
  // 根据 ID 获取医生
  getDoctorById: (id) => api.get(`/api/doctors/${id}`),
  
  // 根据用户名获取医生
  getDoctorByUsername: (username) => 
    api.get(`/api/doctors/username/${username}`),
  
  // 根据科室查询医生
  getDoctorsByDepartment: (department) => 
    api.get(`/api/doctors/department/${encodeURIComponent(department)}`),
  
  // 医生登录
  login: (username, password) => 
    api.post('/api/doctors/login', { username, password }),
};

// 使用示例
async function example() {
  try {
    // 获取所有医生
    const allDoctors = await doctorApi.getAllDoctors();
    console.log('所有医生:', allDoctors.data);
    
    // 医生登录
    const loginResult = await doctorApi.login('dr_zhang', 'password123');
    console.log('登录成功:', loginResult.data);
    
  } catch (error) {
    console.error('操作失败:', error.message);
  }
}
```

---

## 7. 常见问题

### 7.1 连接问题

#### Q: 无法连接到服务（Connection refused）

**错误信息**:
```
curl: (7) Failed to connect to localhost port 8080: Connection refused
```

**解决方案**:
1. 确认后端服务是否启动
   ```bash
   # 检查 8080 端口
   lsof -i :8080
   # 或
   netstat -an | grep 8080
   ```

2. 检查服务启动日志
   ```bash
   # 查看 Spring Boot 启动日志
   cd server/qa-service-user
   mvn spring-boot:run
   ```

3. 验证端口配置
   - 检查 `application.properties` 中的 `server.port` 配置
   - 确认没有其他进程占用 8080 端口

---

### 7.2 跨域问题

#### Q: 前端请求被 CORS 策略阻止

**错误信息** (浏览器控制台):
```
Access to fetch at 'http://localhost:8080/api/doctors' from origin 
'http://localhost:3000' has been blocked by CORS policy
```

**解决方案**:

1. **确认 CORS 配置**
   - 检查 `CorsConfig.java` 是否正确配置
   - 确认前端地址在允许列表中

2. **测试 CORS 响应头**
   ```bash
   curl -I -X OPTIONS http://localhost:8080/api/doctors \
     -H "Origin: http://localhost:3000" \
     -H "Access-Control-Request-Method: GET"
   ```

3. **开发环境解决方案**
   - 使用 Vite/Webpack 代理配置（已在前端配置）
   - 前端请求使用相对路径 `/api/doctors`

4. **生产环境解决方案**
   - 配置 Nginx 反向代理
   - 确保后端 CORS 配置包含生产域名

---

### 7.3 数据问题

#### Q: API 返回空列表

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

1. **检查数据库数据**
   ```bash
   mysql -u root -p
   ```
   ```sql
   USE doctor2;
   SELECT * FROM doctors;
   SELECT COUNT(*) FROM doctors;
   ```

2. **执行数据初始化脚本**
   ```bash
   # 查看初始化脚本
   ls db/
   
   # 执行初始化
   mysql -u root -p < db/init.sql
   ```

3. **检查数据库连接**
   - 验证 `application.properties` 中的数据库配置
   - 确认数据库名、用户名、密码正确

---

#### Q: 医生密码字段返回 null

这是**正常的安全行为**！

**说明**:
- API 在返回医生信息前会自动将 `password` 字段设置为 `null`
- 这是为了防止密码泄露的安全保护机制
- 所有接口返回的医生对象都会执行密码脱敏

**代码位置**:
```java
// DoctorController.java
doctors.forEach(doctor -> doctor.setPassword(null));
```

---

### 7.4 认证问题

#### Q: 登录失败（401 Unauthorized）

**错误响应**:
```json
{
  "success": false,
  "message": "用户名或密码错误"
}
```

**解决方案**:

1. **确认测试数据**
   ```sql
   SELECT username, password FROM doctors;
   ```

2. **检查大小写敏感性**
   - 用户名通常区分大小写
   - 确认输入的用户名与数据库一致

3. **检查密码**
   - 确认密码是否正确
   - 如果数据库中密码已加密，确保输入的是明文密码

4. **查看日志**
   - 检查后端日志中的错误信息
   - 确认是否有数据库查询异常

---

### 7.5 性能问题

#### Q: API 响应时间过长

**解决方案**:

1. **检查数据库连接**
   ```bash
   # 测试数据库响应时间
   time mysql -u root -p -e "SELECT 1"
   ```

2. **查看慢查询**
   ```sql
   SHOW PROCESSLIST;
   SHOW FULL PROCESSLIST;
   ```

3. **添加数据库索引**
   ```sql
   -- 为常用查询字段添加索引
   CREATE INDEX idx_username ON doctors(username);
   CREATE INDEX idx_department ON doctors(department);
   CREATE INDEX idx_isActive ON doctors(isActive);
   ```

4. **监控系统资源**
   ```bash
   # CPU 使用率
   top
   
   # 内存使用
   free -h
   
   # 磁盘 I/O
   iostat
   ```

---

### 7.6 测试脚本问题

#### Q: 测试脚本无法执行

**错误信息**:
```
-bash: ./test-doctors-api.sh: Permission denied
```

**解决方案**:
```bash
# 添加执行权限
chmod +x test-doctors-api.sh

# 再次运行
./test-doctors-api.sh
```

---

#### Q: 测试脚本提示找不到 python3

**解决方案**:

1. **安装 Python 3**
   ```bash
   # macOS
   brew install python3
   
   # Ubuntu/Debian
   sudo apt-get install python3
   
   # CentOS/RHEL
   sudo yum install python3
   ```

2. **或者移除 JSON 格式化**
   - 编辑测试脚本
   - 删除 `| python3 -m json.tool` 部分

---

## 8. 附录

### 8.1 API 端点速查表

| 方法 | 端点 | 描述 | 认证 |
|------|------|------|------|
| GET | `/api/doctors` | 获取所有医生列表 | 否 |
| GET | `/api/doctors/active` | 获取在线医生列表 | 否 |
| GET | `/api/doctors/{id}` | 根据 ID 获取医生详情 | 否 |
| GET | `/api/doctors/username/{username}` | 根据用户名获取医生信息 | 否 |
| GET | `/api/doctors/department/{department}` | 根据科室查询医生 | 否 |
| POST | `/api/doctors/login` | 医生登录 | 否 |
| GET | `/api/test/cors` | 测试 CORS (GET) | 否 |
| POST | `/api/test/cors` | 测试 CORS (POST) | 否 |
| OPTIONS | `/api/test/cors` | CORS 预检请求 | 否 |
| GET | `/actuator/health` | 健康检查 | 否 |
| GET | `/actuator/info` | 应用信息 | 否 |
| GET | `/actuator/metrics` | 系统指标 | 否 |

### 8.2 HTTP 状态码参考

| 状态码 | 名称 | 说明 |
|--------|------|------|
| 200 | OK | 请求成功 |
| 400 | Bad Request | 请求参数错误 |
| 401 | Unauthorized | 未授权 |
| 404 | Not Found | 资源不存在 |
| 500 | Internal Server Error | 服务器内部错误 |

### 8.3 相关文档

- [API_TEST.md](../API_TEST.md) - 详细测试文档
- [API_QUICK_REFERENCE.md](../API_QUICK_REFERENCE.md) - 快速参考指南
- [DATABASE_SETUP.md](../DATABASE_SETUP.md) - 数据库设置指南
- [QUICK_START.md](../QUICK_START.md) - 快速启动指南

### 8.4 联系方式

- **团队**: QA Healthcare Team
- **环境**: Development
- **版本**: 0.0.1-SNAPSHOT

---

**文档版本**: 1.0.0  
**最后更新**: 2024-02-04  
**维护者**: QA Healthcare Team
