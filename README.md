# Ping Alert — 简洁高效的端口可用性监控与告警服务

**轻量级、可 Docker 部署、无需依赖 Agent** 的端口可用性监控服务。
支持 **TCP 端口存活检测 + 邮件告警（QQ邮箱）**，适合部署在内网/家庭服务器/个人监控系统中。

📦 **开箱即用 · 跨平台 · 零依赖 · 一条命令启动**

---

## ✨ 功能特点

* 🔍 **定时检测指定主机端口是否可访问**（例如 `192.168.6.131:80`）
* 🚨 **连续失败 N 次后自动发送告警邮件**
* 📧 **支持 QQ 邮箱 SMTP（SSL 465 / TLS 587）**
* 🐳 **支持 Docker / Docker Compose 部署**
* 🔄 可自定义检测间隔、失败阈值、邮箱配置等

---

## 📁 项目结构

```
ping-alert/
├── app/
│   ├── ping_alert.py        # 主程序逻辑（端口检测 + 邮件告警）
│   └── Dockerfile           # 最终生产镜像
│
├── docker-compose.yml       # 生产环境部署配置
├── docker-compose.local.yml # 本地调试版（可看到实时日志）
```

---

## 🚀 快速开始

### 1. 克隆项目

```bash
git clone https://github.com/yourname/ping-alert.git
cd ping-alert
```

---

## 🐳 使用 Docker Compose 部署

### 生产环境（后台运行）

```bash
docker-compose up -d --build
```

查看日志：

```bash
docker logs -f ping-alert
```

### 本地调试（前台输出日志）

```bash
docker-compose -f docker-compose.local.yml up --build
```

---

## ⚙️ 环境变量配置说明

在 `docker-compose.yml` 中可配置以下参数：

### 🔍 监控配置

| 变量名              | 说明          | 示例             |
| ---------------- | ----------- | -------------- |
| `TARGET_HOST`    | 要监控的目标主机地址  | `192.168.1.10` |
| `TARGET_PORT`    | 要监控的端口      | `80`           |
| `INTERVAL_SEC`   | 检测间隔（秒）     | `60`           |
| `FAIL_THRESHOLD` | 连续失败多少次发送告警 | `3`            |

---

### 📧 邮箱告警（QQ SMTP）

| 变量名         | 说明             | 示例                 |
| ----------- | -------------- | ------------------ |
| `SMTP_HOST` | SMTP 服务器       | `smtp.qq.com`      |
| `SMTP_PORT` | 端口（465 或 587）  | `465`              |
| `SMTP_USER` | QQ 邮箱账号        | `123456@qq.com`    |
| `SMTP_PASS` | QQ 邮箱 SMTP 授权码 | `xxxxabcdxxxxabcd` |
| `MAIL_FROM` | 发件人邮箱          | `123456@qq.com`    |
| `MAIL_TO`   | 收件人邮箱          | `123456@qq.com`    |

⚠️ 注意：

> QQ 邮箱发送邮件 **必须使用授权码**，不是登录密码！

授权码申请路径：
QQ 邮箱 → 设置 → 「帐户」→ 开启 SMTP 服务 → 获取授权码。

---

### 🌏 时区设置

容器默认已使用：

```
Asia/Shanghai
```

如果需要其他时区，可在 Dockerfile 中修改 `TZ` 环境变量。

---

## 📝 日志示例

正常检测：

```
2025-01-01 12:00:00 [OK] 192.168.1.10:80 端口可访问
```

连续失败触发告警：

```
2025-01-01 12:03:00 [FAIL] 无法连接，连续失败次数：3
【邮件】告警邮件已发送
```

QQ SMTP 的 QUIT 阶段返回 `(-1, b'\x00\x00\x00')` 会自动忽略，不影响投递。

---

## 🛠 常见问题（FAQ）

### 1. QQ 邮箱发送失败？

检查：

* 是否开启 SMTP 服务
* 是否使用授权码（不是 QQ 密码）
* `MAIL_FROM` 是否与 `SMTP_USER` 一致
* 端口是否正确（推荐 465 + SSL）

### 2. 日志时间不对？

容器已设置时区为：

```
Asia/Shanghai
```

如果你在中国但仍显示 UTC，请重新构建镜像：

```bash
docker-compose up -d --build
```

---



## 📄 License

本项目使用 MIT License，你可以自由使用、修改、分发。


