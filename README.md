# excalibase-xray

在 Excalibase Containers 上跑一个 xray（VLESS + WebSocket）小节点用的部署包。仓库零密钥：UUID 与 WS 路径在 Excalibase Studio 里以环境变量注入，镜像本身不含任何凭据。

## 文件

- `Dockerfile` — alpine 构建期下载官方 Xray-core，启动时跑 `start.sh`
- `start.sh` — 读环境变量 `PORT`（平台注入，默认 3000）、`UUID`（必填）、`WS_PATH`（默认 /ws），生成 config 后启动 xray；出站屏蔽回国与内网 IP
- `.github/workflows/build.yml` — push 后自动把镜像构建并推到 GHCR：`ghcr.io/kmqw012/excalibase-xray:latest`

## Excalibase 侧部署步骤

1. GitHub Actions 首次构建完成后，把 GHCR 里这个 package 的可见性改成 **Public**（Package settings → Change visibility），平台才能免凭据拉取。
2. Excalibase Studio 里新建 project → Containers → 新建 app，镜像填 `ghcr.io/kmqw012/excalibase-xray:latest`（平台按 digest 部署）。
3. 环境变量加两项：`UUID`、`WS_PATH`（值见本地凭据文件，不进仓库）。
4. 端口填 3000（或平台注入的 PORT），部署后得到 `*.apps` 子域名，节点走 wss 443 接入。
