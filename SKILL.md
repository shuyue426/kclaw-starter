---
name: openclaw-starter
version: 1.0.0
description: "一键初始化 OpenClaw 自改进型 AI Agent 工作区。基于 Hal Stack 🦞 最佳实践，快速创建 AGENTS.md、SOUL.md、USER.md、SESSION-STATE.md、HEARTBEAT.md 和 memory/ 目录结构。"
author: Kris
homepage: https://github.com/openclaw/openclaw
metadata:
  clawdbot:
    emoji: 🦞
    category: productivity
    tags: [openclaw, hal-stack, self-improving, proactive-agent, setup]
---

# OpenClaw Starter 🦞

**一键初始化 OpenClaw 自改进型 AI Agent 工作区**

基于 Hal Stack 最佳实践，5 分钟完成从 0 到 1 的部署。

## 功能

✅ **一键创建核心文件** — AGENTS.md / SOUL.md / USER.md / SESSION-STATE.md / HEARTBEAT.md / TOOLS.md  
✅ **初始化目录结构** — memory/ 和 ~/self-improving/ 三层记忆系统  
✅ **预置模板** — 所有文件都包含完整模板，开箱即用  
✅ **可选安装增强技能** — memory-tiering / context-monitor / heartbeat-manager  

## 使用方法

### 方式 1：自动初始化（推荐）

```bash
# 在空目录或现有项目中运行
openclaw-starter init
```

这将创建：
```
.
├── AGENTS.md              # 运行规则、WAL协议、学习规则
├── SOUL.md                # AI身份、性格、回复风格
├── USER.md                # 用户信息、偏好、目标
├── SESSION-STATE.md       # 活跃工作记忆（WAL目标）
├── HEARTBEAT.md           # 定期自检清单
├── TOOLS.md               # 工具配置、别名
├── MEMORY.md              # 精选长期记忆（空模板）
└── memory/
    ├── working-buffer.md  # 危险区日志
    └── heartbeat-state.json  # 心跳状态追踪
```

并创建 `~/self-improving/` 目录：
```
~/self-improving/
├── memory.md              # HOT层（≤100行）
├── corrections.md         # 最近50条纠正
├── index.md               # 主题索引
├── heartbeat-state.md     # 心跳状态
├── projects/              # 项目专属模式
├── domains/               # 领域专属
└── archive/               # COLD归档
```

### 方式 2：交互式配置

```bash
openclaw-starter init --interactive
```

会询问：
- AI 名称和性格
- 用户姓名和偏好
- 是否安装增强技能

## 核心协议速查

### WAL 协议（Write-Ahead Log）

**触发**：用户说"其实..."/"不对..."/具体值/决策时

**执行**：
1. **STOP** — 不要开始写回复
2. **WRITE** — 先更新 SESSION-STATE.md
3. **THEN** — 回复用户

### Working Buffer 协议

**触发**：上下文使用率 >60%

**执行**：每句对话记入 `memory/working-buffer.md`

### 压缩恢复协议

**触发**：醒来后发现 `<summary>` 标签或用户问"我们在聊什么？"

**执行**：
1. 先读 `working-buffer.md`（不要问用户）
2. 再读 `SESSION-STATE.md`
3. 提取内容 → 报告："已恢复，上次我们在聊 X"

## 可选增强技能

安装后可自动化管理：

```bash
# 自动晋升/降级记忆
skillhub install memory-tiering

# 自动监控上下文阈值
skillhub install context-monitor

# 自动执行 Heartbeat 检查
skillhub install heartbeat-manager

# 自动恢复上下文
skillhub install context-recovery
```

## 文件模板详情

### AGENTS.md 包含
- 每会话必读清单
- WAL 协议详解
- Working Buffer 协议
- 压缩恢复协议
- 学习规则（3次晋升/30天降级/90天归档）

### SOUL.md 包含
- AI 身份定义
- 核心原则（先理解再轻推/不迎合幻想）
- 回复风格（短句/停顿感）

### USER.md 包含
- 用户基本信息
- 重要背景
- 活跃项目

### SESSION-STATE.md 包含
- 当前焦点
- 待处理事项
- 本次会话偏好
- 最近纠正记录

### HEARTBEAT.md 包含
- 6 项定期检查清单
- 响应规则（HEARTBEAT_OK vs 直接报告）

### ~/self-improving/memory.md 包含
- HOT 层规则示例
- 晋升/降级说明

### ~/self-improving/corrections.md 包含
- 记录格式模板
- 示例纠正记录

## 快速开始清单

### Day 0：部署（已自动完成）
- [x] 创建 AGENTS.md（含 WAL 协议）
- [x] 创建 SOUL.md（定义 AI 性格）
- [x] 创建 USER.md（填写用户信息）
- [x] 创建 SESSION-STATE.md
- [x] 创建 HEARTBEAT.md
- [x] 创建 memory/working-buffer.md
- [x] 创建 ~/self-improving/ 目录结构

### Day 1：养成习惯
- [ ] 第一次收到纠正 → 练习 WAL 协议
- [ ] 检查上下文使用率 → 体验危险区缓冲
- [ ] 第一次重启后 → 练习压缩恢复

### Day 7：优化（可选）
- [ ] 安装 memory-tiering（自动晋升/降级）
- [ ] 安装 context-monitor（自动上下文监控）
- [ ] 安装 heartbeat-manager（自动 Heartbeat 执行）

## 核心口诀

```
WAL先行：收到纠正先写文件，再回复
缓冲危险区：60%上下文开始记每句话
恢复不问：醒来后读 buffer，不麻烦用户
三层记忆：3次晋升，30天降级，90天归档
Heartbeat：无事项 OK，有事项直接报
安全检查：共享频道发之前，三问隐私
```

## 更新日志

### v1.0.0
- ✨ 初始发布
- ✨ 一键初始化工作区
- ✨ 包含完整 Hal Stack 协议
- ✨ 预置所有文件模板

## License

MIT — 自由使用、修改、分发。

---

**Part of the Hal Stack 🦞**

*"Every day, ask: How can I surprise my human with something amazing?"*