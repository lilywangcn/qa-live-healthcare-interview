# 📚 文档中心

欢迎来到 QA Service User 项目文档中心。

## 📖 文档列表

### [api.md](./api.md) - 完整 API 文档
**最重要的文档** - 包含 qa-service-user 服务的所有 API 接口详细说明。

**内容包括**:
- ✅ 所有 API 端点的详细说明
- ✅ 请求/响应示例
- ✅ 数据模型定义
- ✅ 测试指南（自动化和手动）
- ✅ 常见问题解答
- ✅ 故障排查指南

**适合人群**:
- 后端开发人员
- 前端开发人员
- QA 测试人员
- API 使用者

---

## 🚀 快速开始

### 1. 查看 API 文档
```bash
# 使用 Markdown 阅读器打开
open docs/api.md

# 或在浏览器中查看（推荐）
# 将文件拖入 Chrome/Firefox 或使用 Markdown 预览插件
```

### 2. 测试 API
```bash
# 运行自动化测试脚本
./test-doctors-api.sh

# 或查看详细测试文档
open API_TEST.md
```

### 3. 快速参考
```bash
# 查看常用命令
open API_QUICK_REFERENCE.md
```

---

## 📂 项目文档结构

```
qa-live-healthcare-interview/
├── docs/
│   ├── README.md                # 文档导航（本文件）
│   └── api.md                   # 完整 API 文档 ⭐
├── API_TEST.md                  # 测试用例详细说明
├── API_QUICK_REFERENCE.md       # API 快速参考
├── DATABASE_SETUP.md            # 数据库设置指南
├── QUICK_START.md               # 快速启动指南
├── README.md                    # 项目主说明
└── test-doctors-api.sh          # 自动化测试脚本
```

---

## 🎯 文档特点

### api.md 特点
- 📖 **全面详尽**: 涵盖所有 API 接口
- 💡 **示例丰富**: 每个接口都有完整的请求/响应示例
- 🧪 **测试友好**: 包含多种测试方法（curl、Postman、前端代码）
- 🔍 **易于搜索**: 清晰的目录结构和章节划分
- 🛠️ **实用性强**: 包含常见问题和故障排查
- 📊 **数据模型**: 完整的 TypeScript 和 Java 类型定义

---

## 🔗 相关链接

- [API 完整文档](./api.md) - **推荐优先阅读**
- [API 测试文档](../API_TEST.md)
- [API 快速参考](../API_QUICK_REFERENCE.md)
- [数据库设置](../DATABASE_SETUP.md)
- [快速启动](../QUICK_START.md)

---

## 💡 使用建议

### 对于开发人员
1. 先阅读 [api.md](./api.md) 了解所有 API 接口
2. 使用 [test-doctors-api.sh](../test-doctors-api.sh) 验证接口
3. 参考 [API_QUICK_REFERENCE.md](../API_QUICK_REFERENCE.md) 快速查找命令

### 对于测试人员
1. 阅读 [api.md](./api.md) 中的"测试指南"章节
2. 运行自动化测试脚本验证功能
3. 参考 [API_TEST.md](../API_TEST.md) 进行详细测试

### 对于前端开发
1. 查看 [api.md](./api.md) 中的"数据模型"和"API 端点详解"
2. 参考"前端集成测试"章节的代码示例
3. 使用 Vite 代理配置解决跨域问题

---

## 📝 文档维护

- **版本**: 1.0.0
- **最后更新**: 2024-02-04
- **维护团队**: QA Healthcare Team

---

## 🆘 获取帮助

如果您在使用过程中遇到问题：

1. 查看 [api.md](./api.md) 中的"常见问题"章节
2. 运行自动化测试脚本诊断问题
3. 联系开发团队

---

**开始探索 API 文档**: [api.md](./api.md) 🚀
