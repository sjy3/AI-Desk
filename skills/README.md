# AI-Desk Skills 常用技能库

本目录用于存放和管理常用的 Codex/AgentKit 技能（Skills），方便快速复用各类工作流和工具集成。

---

## 📋 目录结构

```
skills/
├── README.md          # 本文件，技能索引与说明
└── <skill-name>/      # 各技能独立目录
    └── SKILL.md       # 技能定义文件
```

---

## 🚀 常用 Skills 列表

### 🔧 系统内置技能
| 技能名称 | 描述 | 路径 |
|---------|------|------|
| imagegen | AI 图片生成与编辑，支持生成照片、插画、纹理、Sprite 等位图资源 | `~/.codex/skills/.system/imagegen/` |
| openai-docs | OpenAI 官方文档查询，API 使用指南与模型升级建议 | `~/.codex/skills/.system/openai-docs/` |
| plugin-creator | Codex 插件脚手架创建与管理工具 | `~/.codex/skills/.system/plugin-creator/` |
| skill-creator | 新技能开发指南与模板 | `~/.codex/skills/.system/skill-creator/` |
| skill-installer | 从 GitHub 或精选列表安装技能 | `~/.codex/skills/.system/skill-installer/` |

### 🌐 联网与搜索
| 技能名称 | 描述 | 状态 |
|---------|------|------|
| byted-web-search | 火山引擎联网搜索 API，支持网页/图片搜索，时效性信息查询 | ✅ 已安装 |

### 💻 开发与工程
| 技能名称 | 描述 | 状态 |
|---------|------|------|
| code-review | 系统化代码审查工作流，支持 PR/Diff 分析与质量评估 | ✅ 已安装 |
| github | GitHub CLI 集成，Issue/PR/CI 管理 | ✅ 已安装 |
| issue-fix | Bug 排查与修复工作流，问题复现、定位、修复与验证 | ✅ 已安装 |

### 📦 技能管理
| 技能名称 | 描述 | 状态 |
|---------|------|------|
| skills-management | AgentKit 技能中心管理，支持上传/下载/发布/同步技能 | ✅ 已安装 |

---

## ➕ 添加自定义 Skill

### 方式一：手动创建
1. 在本目录下创建新文件夹：`mkdir <your-skill-name>`
2. 在文件夹内创建 `SKILL.md` 文件，按照技能规范编写
3. 在本 README 的对应分类下添加技能条目

### 方式二：使用 skill-creator
使用内置的 `skill-creator` 技能引导创建新技能，自动生成模板结构：
```
使用 skill-creator 创建新技能
```

### 方式三：从外部安装
使用 `skill-installer` 从 GitHub 或技能仓库安装：
```
使用 skill-installer 安装 <repo-path>
```

---

## 📝 Skill 编写规范

每个 Skill 的 `SKILL.md` 应包含以下部分：
1. **技能名称与描述**：清晰说明技能用途与触发场景
2. **使用说明**：调用方式、参数说明、示例
3. **工作流程**：技能执行的步骤指引
4. **依赖与配置**：所需 API Key、环境变量、外部工具
5. **参考资源**：相关文档、脚本、模板链接

---

## 🗂️ 分类建议

- **开发效率类**：代码生成、调试、测试、重构相关
- **内容创作类**：写作、翻译、图片生成、多媒体处理
- **数据处理类**：数据分析、格式转换、爬虫、数据库操作
- **运维部署类**：服务器管理、CI/CD、容器、云服务
- **日常生活类**：日程管理、信息查询、实用工具

---

## 💡 使用提示

1. 技能命名使用小写字母+连字符，例如 `my-awesome-skill`
2. 每个技能保持单一职责，功能复杂时拆分为多个技能
3. 为常用技能添加触发关键词，方便自动识别调用
4. 定期更新技能文档，保持与实际功能同步
