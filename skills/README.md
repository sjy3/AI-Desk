# AI-Desk Skills 常用技能库

本目录用于存放和管理常用的 Codex/AgentKit 技能（Skills），方便快速复用各类工作流和工具集成。

> 本次共收录 **21 个** 全网高频 Codex Skills，均来自官方仓库（OpenAI / Anthropic）与社区精选合集（ComposioHQ/awesome-codex-skills），每个技能均含独立的 `SKILL.md`。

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

### 📝 开发规划与工作流
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [create-plan](create-plan/) | 编码任务前生成简洁、可执行的任务计划，只读模式拆解需求 | ComposioHQ |
| [cli-creator](cli-creator/) | 构建可在任意仓库运行的高质量、可组合 CLI 工具 | openai/skills |
| [migrate-to-codex](migrate-to-codex/) | 将 Claude Code 的 skills/agents/config 迁移到 Codex | openai/skills |
| [yeet](yeet/) | 一句话完成 stage、commit、push 并开启 GitHub PR | openai/skills |

### 🧪 测试与质量
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [webapp-testing](webapp-testing/) | 基于 Playwright 对 Web 应用执行自动化测试并汇总报告 | anthropics/skills |
| [security-best-practices](security-best-practices/) | 代码安全最佳实践检查，识别常见安全风险 | openai/skills |
| [security-threat-model](security-threat-model/) | 自动分析代码/系统安全威胁模型 | openai/skills |
| [changelog-generator](changelog-generator/) | 从 git 提交历史生成用户友好的更新日志 | ComposioHQ |

### 🔧 GitHub / CI 集成
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [gh-fix-ci](gh-fix-ci/) | 读取失败的 GitHub Actions 检查，诊断根因并给出修复 | openai/skills |
| [gh-address-comments](gh-address-comments/) | 读取 PR 审查评论并自动生成对应代码修复 | openai/skills |

### 🎨 前端与设计
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [frontend-design](frontend-design/) | 编码设计规范与组件风格，生成高质量前端页面 | anthropics/skills |

### 🛠 MCP / 工具集成
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [mcp-builder](mcp-builder/) | 四阶段引导构建高质量 MCP Server（Python/Node） | anthropics/skills |
| [connect](connect/) | 通过 Composio 连接 1000+ 外部应用（GitHub/Notion/Slack 等） | ComposioHQ |

### 📄 办公文档处理
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [docx](docx/) | 生成、编辑 Word 文档 | anthropics/skills |
| [pdf](pdf/) | 生成、处理 PDF 文档 | anthropics/skills |
| [xlsx](xlsx/) | 生成、处理 Excel 表格 | anthropics/skills |
| [pptx](pptx/) | 生成、处理 PowerPoint 演示文稿 | anthropics/skills |

### 📁 文件与内容
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [file-organizer](file-organizer/) | 智能整理、重命名、清理本地文件系统 | ComposioHQ |
| [content-research-writer](content-research-writer/) | 研究驱动写作，自动调研、引用、生成高质量文章 | ComposioHQ |

### 🧩 技能管理（元技能）
| 技能名称 | 描述 | 来源 |
|---------|------|------|
| [skill-creator](skill-creator/) | 引导创建新 Skill，自动生成规范化的 SKILL.md | anthropics/skills |
| [skill-installer](skill-installer/) | 从 GitHub 或精选列表安装 Skill 到本地目录 | ComposioHQ |

---

## 📦 已安装的其它系统技能（~/.agents/skills）
| 技能名称 | 描述 | 状态 |
|---------|------|------|
| byted-web-search | 火山引擎联网搜索 API，支持网页/图片搜索 | ✅ 已安装 |
| code-review | 系统化代码审查工作流，支持 PR/Diff 分析 | ✅ 已安装 |
| github | GitHub CLI 集成，Issue/PR/CI 管理 | ✅ 已安装 |
| issue-fix | Bug 排查与修复工作流 | ✅ 已安装 |
| skills-management | AgentKit 技能中心管理，上传/下载/发布/同步 | ✅ 已安装 |

---

## 📝 Skill 编写规范

每个 Skill 的 `SKILL.md` 应包含以下部分：
1. **技能名称与描述**：YAML frontmatter 中声明 `name` 与 `description`（触发匹配依据）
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

---

## 🔗 技能来源仓库

- **openai/skills** — OpenAI 官方精选技能：https://github.com/openai/skills
- **anthropics/skills** — Anthropic 官方技能：https://github.com/anthropics/skills
- **ComposioHQ/awesome-codex-skills** — 社区精选 Codex 技能：https://github.com/ComposioHQ/awesome-codex-skills
