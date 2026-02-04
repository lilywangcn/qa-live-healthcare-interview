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