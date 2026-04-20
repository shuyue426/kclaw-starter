# OpenClaw Starter 🦞

一键初始化 OpenClaw 自改进型 AI Agent 工作区。

基于 [Hal Stack](https://github.com/openclaw/openclaw) 最佳实践，5 分钟完成从 0 到 1 的部署。

## 最短启动路径（3 步）

### Step 1: 安装

```bash
# 通过 skillhub 安装
skillhub install openclaw-starter

# 或手动克隆
git clone https://github.com/Kris/openclaw-starter.git
cd openclaw-starter
```

### Step 2: 初始化

```bash
# 一键创建工作区
./scripts/setup.sh
```

或在空目录中运行：
```bash
openclaw-starter init
```

### Step 3: 填写配置

编辑两个文件即可启动：

| 文件 | 填写内容 | 作用 |
|------|---------|------|
| `SOUL.md` | AI 名称、性格、回复风格 | 定义你的 AI 是谁 |
| `USER.md` | 你的姓名、偏好、目标 | 让 AI 认识你 |

完成！你的 AI Agent 已就绪。

---

## 初始化文件一览

运行 `setup.sh` 后会创建以下文件：

### 核心工作区文件

```
.
├── AGENTS.md              # 📋 运行规则与协议
│   ├── 每会话必读清单
│   ├── WAL 协议（先写后回）
│   ├── Working Buffer 协议（危险区保护）
│   ├── 压缩恢复协议（醒来不懵）
│   └── 学习规则（3次晋升/30天降级/90天归档）
│
├── SOUL.md                # 🎭 AI 身份定义
│   ├── 你是谁（名称、物种、气质）
│   ├── 核心原则（先理解再轻推/不迎合幻想）
│   └── 回复风格（短句/停顿感/像真人聊天）
│
├── USER.md                # 👤 用户信息
│   ├── 基本资料（姓名、时区、MBTI）
│   ├── 重要背景（职业、目标、价值观）
│   └── 活跃项目（当前在忙什么）
│
├── SESSION-STATE.md       # 📝 活跃工作记忆（RAM）
│   ├── 当前焦点（正在做什么）
│   ├── 待处理事项（记住的决策/纠正）
│   └── 本次会话偏好（临时设置）
│
├── HEARTBEAT.md           # 💓 定期自检清单
│   ├── 主动行为检查
│   ├── 安全检查
│   ├── 自我修复
│   └── 记忆维护
│
├── TOOLS.md               # 🔧 工具配置
│   ├── API 密钥/凭证
│   ├── 别名和快捷方式
│   └── 环境特定设置
│
├── MEMORY.md              # 🧠 精选长期记忆
│   └── 跨会话保留的核心记忆
│
└── memory/                # 📁 每日日志目录
    ├── working-buffer.md  # 危险区日志（上下文>60%时记录）
    ├── heartbeat-state.json  # 心跳状态追踪
    └── 2026-04-20.md      # 每日原始记录（自动创建）
```

### 自改进系统目录

```
~/self-improving/
├── memory.md              # 🔥 HOT层（最近、最常用的规则，≤100行）
├── corrections.md         # ❌ 最近50条纠正（从错误中学习）
├── index.md               # 📇 主题索引（快速定位记忆）
├── heartbeat-state.md     # 💓 自改进心跳状态
├── projects/              # 项目专属模式
├── domains/               # 领域专属知识
└── archive/               # 🧊 COLD归档（90天未用自动降级至此）
```

---

## 核心机制速查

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

---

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

---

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

---

## 核心口诀

```
WAL先行：收到纠正先写文件，再回复
缓冲危险区：60%上下文开始记每句话
恢复不问：醒来后读 buffer，不麻烦用户
三层记忆：3次晋升，30天降级，90天归档
Heartbeat：无事项 OK，有事项直接报
安全检查：共享频道发之前，三问隐私
```

## License

MIT — 自由使用、修改、分发。

---

**Part of the Hal Stack 🦞**

*"Every day, ask: How can I surprise my human with something amazing?"*
