# API 快速参考

## 🚀 快速开始

```bash
# 1. 启动后端服务
cd server/qa-service-user
mvn spring-boot:run

# 2. 运行自动化测试
./test-doctors-api.sh
```

---

## 📌 常用测试命令

### 1. 获取所有医生
```bash
curl http://localhost:8080/api/doctors | python3 -m json.tool
```

### 2. 获取在线医生
```bash
curl http://localhost:8080/api/doctors/active | python3 -m json.tool
```

### 3. 根据 ID 获取医生
```bash
curl http://localhost:8080/api/doctors/doctor1 | python3 -m json.tool
```

### 4. 根据用户名获取医生
```bash
curl http://localhost:8080/api/doctors/username/dr_zhang | python3 -m json.tool
```

### 5. 根据科室查询
```bash
curl http://localhost:8080/api/doctors/department/心内科 | python3 -m json.tool
```

### 6. 医生登录
```bash
curl -X POST http://localhost:8080/api/doctors/login \
  -H "Content-Type: application/json" \
  -d '{"username":"dr_zhang","password":"password123"}' \
  | python3 -m json.tool
```

### 7. 测试 CORS
```bash
curl -I -X OPTIONS http://localhost:8080/api/doctors \
  -H "Origin: http://localhost:3000"
```

### 8. 检查响应时间
```bash
curl -o /dev/null -s -w "响应时间: %{time_total}s\n" \
  http://localhost:8080/api/doctors
```

---

## 📊 响应格式

### 成功响应
```json
{
  "success": true,
  "data": [...],
  "total": 5,
  "message": "获取医生列表成功"
}
```

### 失败响应
```json
{
  "success": false,
  "message": "错误描述"
}
```

---

## 🔍 故障排查

### 连接被拒绝
```bash
# 检查服务是否运行
lsof -i :8080
```

### 查看后端日志
```bash
# 在后端项目目录查看日志
tail -f logs/spring-boot-logger.log
```

### 测试数据库连接
```bash
mysql -h localhost -u root -p
```

---

## 📖 完整文档

详细文档请查看: [API_TEST.md](./API_TEST.md)
