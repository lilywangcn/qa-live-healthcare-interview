# 医生列表API测试说明

## 1. API概述

- **API地址**: http://localhost:8080/api/doctors
- **请求方法**: GET
- **响应格式**: JSON
- **功能描述**: 获取所有活跃医生的列表

## 2. 测试用例脚本

### 脚本名称
`test_doctors_api.sh`

### 脚本内容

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

## 3. 测试执行方法

### 3.1 前提条件

- 确保服务已经启动
- 确保MySQL数据库已经初始化并包含医生数据

### 3.2 执行步骤

1. **保存脚本文件**
   将上述脚本内容保存为 `test_doctors_api.sh` 文件

2. **赋予执行权限**
   ```bash
   chmod +x test_doctors_api.sh
   ```

3. **执行测试脚本**
   ```bash
   ./test_doctors_api.sh
   ```

## 4. 测试用例说明

### 4.1 基本请求测试
- **测试目的**: 验证API是否能正常返回数据
- **预期结果**: 返回JSON格式的医生列表数据

### 4.2 响应状态码测试
- **测试目的**: 验证API是否返回正确的HTTP状态码
- **预期结果**: 返回 200 OK

### 4.3 响应时间测试
- **测试目的**: 验证API的响应性能
- **预期结果**: 响应时间应在合理范围内（通常<1秒）

### 4.4 响应头测试
- **测试目的**: 验证API返回的响应头是否正确
- **预期结果**: 包含 Content-Type: application/json 等必要响应头

### 4.5 JSON格式验证
- **测试目的**: 验证API返回的JSON数据格式是否正确
- **预期结果**: JSON数据格式正确，无语法错误

## 5. 预期响应数据

API应返回以下格式的JSON数据（示例）：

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
        "specialties": [
            "高血压",
            "冠心病",
            "心律失常"
        ],
        "isActive": true
    },
    // 其他医生数据...
]
```

## 6. 注意事项

1. 确保服务运行在正确的端口（默认8080）
2. 确保数据库已正确初始化并包含医生数据
3. 如果使用不同的端口或地址，请修改脚本中的URL