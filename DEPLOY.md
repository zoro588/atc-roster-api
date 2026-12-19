# atc-roster-api · 轻量 Git 仓库（3 个文件）

把这个仓库交给腾讯云 CloudBase 云托管「Git 平台部署」：

- `Dockerfile`：构建时解压 `source.zip`，安装 OR-Tools，启动 `app.py`（监听 80）。
- `source.zip`：完整 API 源码（app.py、roster_engine、scenarios、benchmarks、requirements.txt）。
- `DEPLOY.md`：本说明。

## 云托管填写

- 服务名称：`atc-roster-api`
- 端口映射：访问 80 → 服务 80
- 构建：Dockerfile，路径 `Dockerfile`，上下文 `/`
- 环境变量：`ROSTER_HARD_TIMEOUT=40`；测试时 `ROSTER_ALLOWED_ORIGINS=*`
- 规格：至少 1C/2GB；超时 ≥60 秒；最小实例可先 0

## 部署后

1. 打开 `<服务地址>/health`，应返回 `{"status":"ok",...}`。
2. 用 PowerShell 验证：

```powershell
$b='https://<服务地址>'
Invoke-RestMethod "$b/health"
$body=@{scenario_id='low_20260703';overrides=@{}}|ConvertTo-Json
$r=Invoke-RestMethod -Method Post -Uri "$b/api/roster/solve" -ContentType 'application/json' -Body $body -TimeoutSec 90
$r.status; $r.ok; $r.metrics
```

3. 把 `<服务地址>` 填入培训系统 `roster-api-config.js`（根目录与 atc-training 各一份）：
   `window.ATC_ROSTER_API_BASE = "https://<服务地址>";`
4. 上传新版 `training-zoro-deploy-20261219.zip` 静态内容并测试页面按钮。

详细步骤：`部署指南_云托管_20261219.md`（atc16）或向交付方索取。
