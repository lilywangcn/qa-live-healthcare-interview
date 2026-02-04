#!/bin/bash

# ========================================
# 医生 API 测试脚本
# ========================================
# 用途：测试医生相关的所有 RESTful API 接口
# 使用：chmod +x test-doctors-api.sh && ./test-doctors-api.sh
# ========================================

# 颜色定义
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# API 基础地址
BASE_URL="http://localhost:8080"
API_PREFIX="/api/doctors"

# 测试计数器
TOTAL_TESTS=0
PASSED_TESTS=0
FAILED_TESTS=0

# 打印分隔线
print_separator() {
    echo -e "${BLUE}========================================${NC}"
}

# 打印测试标题
print_title() {
    echo -e "\n${YELLOW}📋 测试: $1${NC}"
    print_separator
}

# 打印成功信息
print_success() {
    echo -e "${GREEN}✅ 成功: $1${NC}"
    ((PASSED_TESTS++))
}

# 打印失败信息
print_failure() {
    echo -e "${RED}❌ 失败: $1${NC}"
    ((FAILED_TESTS++))
}

# 打印信息
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# 检查 HTTP 状态码
check_status() {
    local status=$1
    local expected=$2
    local test_name=$3
    
    ((TOTAL_TESTS++))
    
    if [ "$status" -eq "$expected" ]; then
        print_success "$test_name - HTTP 状态码: $status"
        return 0
    else
        print_failure "$test_name - 期望状态码: $expected, 实际: $status"
        return 1
    fi
}

# 检查服务是否运行
check_service() {
    print_title "检查后端服务状态"
    
    response=$(curl -s -o /dev/null -w "%{http_code}" "$BASE_URL/api/doctors" 2>/dev/null)
    
    if [ -z "$response" ]; then
        echo -e "${RED}❌ 错误: 无法连接到后端服务 ($BASE_URL)${NC}"
        echo -e "${YELLOW}请确保后端服务已启动！${NC}"
        exit 1
    else
        echo -e "${GREEN}✅ 后端服务运行正常${NC}"
    fi
}

# ========================================
# 测试用例
# ========================================

# 测试 1: 获取所有医生列表
test_get_all_doctors() {
    print_title "测试 1: 获取所有医生列表"
    print_info "请求: GET ${BASE_URL}${API_PREFIX}"
    
    response=$(curl -s -w "\n%{http_code}" "${BASE_URL}${API_PREFIX}")
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    check_status "$http_code" 200 "获取所有医生列表"
    
    if [ $? -eq 0 ]; then
        echo -e "\n${BLUE}响应内容:${NC}"
        echo "$body" | python3 -m json.tool 2>/dev/null || echo "$body"
        
        # 检查响应结构
        if echo "$body" | grep -q '"success".*true'; then
            print_success "响应包含 success: true"
        else
            print_failure "响应缺少 success 字段或值不为 true"
        fi
        
        if echo "$body" | grep -q '"data"'; then
            print_success "响应包含 data 字段"
        else
            print_failure "响应缺少 data 字段"
        fi
        
        if echo "$body" | grep -q '"total"'; then
            print_success "响应包含 total 字段"
        else
            print_failure "响应缺少 total 字段"
        fi
    fi
}

# 测试 2: 获取在线医生列表
test_get_active_doctors() {
    print_title "测试 2: 获取在线医生列表"
    print_info "请求: GET ${BASE_URL}${API_PREFIX}/active"
    
    response=$(curl -s -w "\n%{http_code}" "${BASE_URL}${API_PREFIX}/active")
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    check_status "$http_code" 200 "获取在线医生列表"
    
    if [ $? -eq 0 ]; then
        echo -e "\n${BLUE}响应内容:${NC}"
        echo "$body" | python3 -m json.tool 2>/dev/null || echo "$body"
    fi
}

# 测试 3: 根据 ID 获取医生详情
test_get_doctor_by_id() {
    print_title "测试 3: 根据 ID 获取医生详情"
    
    # 首先获取一个医生 ID
    print_info "步骤 1: 获取医生列表以获得有效的医生 ID"
    doctors=$(curl -s "${BASE_URL}${API_PREFIX}")
    doctor_id=$(echo "$doctors" | grep -o '"id":"[^"]*"' | head -1 | cut -d'"' -f4)
    
    if [ -z "$doctor_id" ]; then
        print_failure "无法获取医生 ID，跳过此测试"
        return
    fi
    
    print_info "步骤 2: 使用医生 ID ($doctor_id) 查询详情"
    print_info "请求: GET ${BASE_URL}${API_PREFIX}/${doctor_id}"
    
    response=$(curl -s -w "\n%{http_code}" "${BASE_URL}${API_PREFIX}/${doctor_id}")
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    check_status "$http_code" 200 "根据 ID 获取医生详情"
    
    if [ $? -eq 0 ]; then
        echo -e "\n${BLUE}响应内容:${NC}"
        echo "$body" | python3 -m json.tool 2>/dev/null || echo "$body"
    fi
}

# 测试 4: 根据用户名获取医生信息
test_get_doctor_by_username() {
    print_title "测试 4: 根据用户名获取医生信息"
    
    # 首先获取一个用户名
    print_info "步骤 1: 获取医生列表以获得有效的用户名"
    doctors=$(curl -s "${BASE_URL}${API_PREFIX}")
    username=$(echo "$doctors" | grep -o '"username":"[^"]*"' | head -1 | cut -d'"' -f4)
    
    if [ -z "$username" ]; then
        print_failure "无法获取用户名，跳过此测试"
        return
    fi
    
    print_info "步骤 2: 使用用户名 ($username) 查询详情"
    print_info "请求: GET ${BASE_URL}${API_PREFIX}/username/${username}"
    
    response=$(curl -s -w "\n%{http_code}" "${BASE_URL}${API_PREFIX}/username/${username}")
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    check_status "$http_code" 200 "根据用户名获取医生信息"
    
    if [ $? -eq 0 ]; then
        echo -e "\n${BLUE}响应内容:${NC}"
        echo "$body" | python3 -m json.tool 2>/dev/null || echo "$body"
    fi
}

# 测试 5: 根据科室查询医生
test_get_doctors_by_department() {
    print_title "测试 5: 根据科室查询医生"
    
    # 首先获取一个科室名称
    print_info "步骤 1: 获取医生列表以获得有效的科室名称"
    doctors=$(curl -s "${BASE_URL}${API_PREFIX}")
    department=$(echo "$doctors" | grep -o '"department":"[^"]*"' | head -1 | cut -d'"' -f4)
    
    if [ -z "$department" ]; then
        print_failure "无法获取科室名称，跳过此测试"
        return
    fi
    
    print_info "步骤 2: 查询科室 ($department) 的医生"
    print_info "请求: GET ${BASE_URL}${API_PREFIX}/department/${department}"
    
    # URL 编码科室名称
    encoded_dept=$(echo "$department" | sed 's/ /%20/g')
    
    response=$(curl -s -w "\n%{http_code}" "${BASE_URL}${API_PREFIX}/department/${encoded_dept}")
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    check_status "$http_code" 200 "根据科室查询医生"
    
    if [ $? -eq 0 ]; then
        echo -e "\n${BLUE}响应内容:${NC}"
        echo "$body" | python3 -m json.tool 2>/dev/null || echo "$body"
    fi
}

# 测试 6: 医生登录（POST 请求）
test_doctor_login() {
    print_title "测试 6: 医生登录"
    print_info "请求: POST ${BASE_URL}${API_PREFIX}/login"
    
    # 测试 6.1: 缺少参数
    print_info "测试 6.1: 缺少用户名和密码"
    response=$(curl -s -w "\n%{http_code}" -X POST \
        -H "Content-Type: application/json" \
        -d '{}' \
        "${BASE_URL}${API_PREFIX}/login")
    http_code=$(echo "$response" | tail -n1)
    
    check_status "$http_code" 400 "缺少参数应返回 400"
    
    # 测试 6.2: 错误的凭证
    print_info "测试 6.2: 使用错误的用户名和密码"
    response=$(curl -s -w "\n%{http_code}" -X POST \
        -H "Content-Type: application/json" \
        -d '{"username":"wronguser","password":"wrongpass"}' \
        "${BASE_URL}${API_PREFIX}/login")
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    check_status "$http_code" 401 "错误凭证应返回 401"
    
    # 测试 6.3: 正确的凭证（需要有真实的用户名和密码）
    print_info "测试 6.3: 使用正确的凭证（需要根据实际数据调整）"
    print_info "跳过此测试 - 需要实际的用户名和密码"
    echo -e "${YELLOW}提示: 请手动测试正确的登录凭证${NC}"
}

# 测试 7: 不存在的资源
test_not_found() {
    print_title "测试 7: 访问不存在的医生"
    print_info "请求: GET ${BASE_URL}${API_PREFIX}/nonexistent-id-12345"
    
    response=$(curl -s -w "\n%{http_code}" "${BASE_URL}${API_PREFIX}/nonexistent-id-12345")
    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')
    
    check_status "$http_code" 404 "不存在的资源应返回 404"
    
    if [ $? -eq 0 ]; then
        echo -e "\n${BLUE}响应内容:${NC}"
        echo "$body" | python3 -m json.tool 2>/dev/null || echo "$body"
    fi
}

# 测试 8: CORS 检查
test_cors_headers() {
    print_title "测试 8: CORS 跨域头检查"
    print_info "请求: OPTIONS ${BASE_URL}${API_PREFIX}"
    
    response=$(curl -s -I -X OPTIONS \
        -H "Origin: http://localhost:3000" \
        -H "Access-Control-Request-Method: GET" \
        "${BASE_URL}${API_PREFIX}")
    
    echo -e "\n${BLUE}响应头:${NC}"
    echo "$response"
    
    if echo "$response" | grep -qi "Access-Control-Allow-Origin"; then
        print_success "存在 CORS 头: Access-Control-Allow-Origin"
    else
        print_failure "缺少 CORS 头: Access-Control-Allow-Origin"
    fi
    
    if echo "$response" | grep -qi "Access-Control-Allow-Methods"; then
        print_success "存在 CORS 头: Access-Control-Allow-Methods"
    else
        print_failure "缺少 CORS 头: Access-Control-Allow-Methods"
    fi
}

# 测试 9: 响应时间测试
test_response_time() {
    print_title "测试 9: API 响应时间"
    print_info "请求: GET ${BASE_URL}${API_PREFIX}"
    
    time_total=$(curl -s -o /dev/null -w "%{time_total}" "${BASE_URL}${API_PREFIX}")
    
    echo -e "${BLUE}总响应时间: ${time_total}s${NC}"
    
    # 检查响应时间是否小于 1 秒
    if (( $(echo "$time_total < 1.0" | bc -l) )); then
        print_success "响应时间良好 (< 1s)"
    else
        print_failure "响应时间较慢 (>= 1s)"
    fi
}

# ========================================
# 执行所有测试
# ========================================

main() {
    echo -e "${GREEN}"
    echo "╔════════════════════════════════════════╗"
    echo "║     医生 API 测试套件                  ║"
    echo "║     Doctor API Test Suite             ║"
    echo "╚════════════════════════════════════════╝"
    echo -e "${NC}"
    
    # 检查服务
    check_service
    
    # 执行所有测试
    test_get_all_doctors
    test_get_active_doctors
    test_get_doctor_by_id
    test_get_doctor_by_username
    test_get_doctors_by_department
    test_doctor_login
    test_not_found
    test_cors_headers
    test_response_time
    
    # 打印测试总结
    print_separator
    echo -e "\n${YELLOW}📊 测试总结${NC}"
    print_separator
    echo -e "${BLUE}总测试数: $TOTAL_TESTS${NC}"
    echo -e "${GREEN}通过: $PASSED_TESTS${NC}"
    echo -e "${RED}失败: $FAILED_TESTS${NC}"
    
    if [ $FAILED_TESTS -eq 0 ]; then
        echo -e "\n${GREEN}🎉 所有测试通过！${NC}\n"
        exit 0
    else
        echo -e "\n${RED}⚠️  有测试失败，请检查！${NC}\n"
        exit 1
    fi
}

# 运行主函数
main
