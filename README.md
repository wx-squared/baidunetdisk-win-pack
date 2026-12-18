# 百度网盘 PC 客户端提速工具 · Windows 便携包（v1.2.4）

本仓库是 [Futureppo/fuck_baidunetdisk](https://github.com/Futureppo/fuck_baidunetdisk) **v1.2.4** 的 Windows 分发包装：包含上游官方 Release 的二进制、中文启动/恢复/卸载脚本和使用说明。

- **上游可执行文件未修改**；本仓库的改动集中在启动脚本、状态目录和 Windows 完整性权限兼容性处理。
- 与百度公司及百度网盘官方无关联；**不保证实际下载速度提升**。

> 工具原理：在本机启动代理并用本地 CA 证书进行 HTTPS 中间人，改写百度网盘 PC 客户端“极速下载券”相关接口的响应，使客户端界面认为有券并已使用。
>
> 现实情况：真实加速通道由百度服务端校验。上游 Issue [#1](https://github.com/Futureppo/fuck_baidunetdisk/issues/1) / [#2](https://github.com/Futureppo/fuck_baidunetdisk/issues/2) 的反馈显示，可能出现“界面显示券生效但速度仍停在 100–300 KB/s”，或速度短暂上升后回落到 200 KB/s。工具也**不增加网盘容量**、**不绕过网页端 3 GB 限制**；大文件请在 PC 客户端中选择“下载”而不是“保存到网盘”。

## 参考出处与许可

- 参考/上游项目：[Futureppo/fuck_baidunetdisk](https://github.com/Futureppo/fuck_baidunetdisk)（v1.2.4）
- 许可：**PolyForm Noncommercial License 1.0.0**，见本仓库 [LICENSE](LICENSE)
  - `Required Notice: Copyright (c) 2026 Futureppo (https://github.com/Futureppo/fuck_baidunetdisk)`
- 本仓库的启动脚本、文档与打包改动同样按 PolyForm Noncommercial 1.0.0 提供；仅供**个人、非商业**使用与分享，禁止售卖、代下载、商业使用。转发或再分发时请保留 `LICENSE` 与出处链接。

## 本仓库所做的修复与改进

1. **修复 `.cmd` 在中文 Windows 下闪退**
   - 早期脚本为 UTF-8 + LF 换行，`cmd.exe` 在中文系统按 GBK 解析，中文 `echo` 行与 exe 命令行会被截断或报 `'...' is not recognized`，窗口一闪即关，exe 根本没启动。
   - 现已全部改为**纯 ASCII 内容 + CRLF 换行**，并用 `cmd.exe` 实际解析验证。

2. **状态目录自包含，不再依赖 `%LOCALAPPDATA%`**
   - 所有启动脚本设置 `LOCALAPPDATA=%~dp0state`，工具状态/本地 CA 位于工具目录 `state\fuck_baidunetdisk`。
   - 不再出现启动时 `mkdir C:\Users\...\AppData\Local\fuck_baidunetdisk: Access is denied`；同时避免把私钥/运行状态写进用户配置目录。
   - 定位百度网盘客户端仍使用真实的 `%APPDATA%\baidu\BaiduNetdisk`，功能不变。
   - 打包时已排除本机运行产生的 `state` 目录（不含任何 CA 私钥）。

3. **修复低完整性（Low Integrity）目录导致的 `Access denied` / `CertOpenStore` 失败**
   - 若工具目录继承了 `Mandatory Label\Low Mandatory Level`（例如从某些受限工作区或自动化目录解压/复制），Windows 会让从该目录启动的 exe 以 Low 完整性运行（进程令牌实测 `0x1000`），无法写入 `HKCU` 证书存储，报：
     - `初始化失败：mkdir ... Access is denied`
     - `错误：将 CA 证书安装到证书存储区失败：打开用户证书存储区失败（CertOpenStore）`
   - 新增 `修复标签_如果报拒绝访问.cmd`，执行：
     ```bat
     icacls "%~dp0." /setintegritylevel "(OI)(CI)M" /T
     ```
     将工具目录树设为 Medium 完整性。实测进程完整性恢复为 Medium（`0x2000`）后，证书安装、代理配置和启动全部成功。

4. **补齐易用脚本与说明**
   - `启动官方提速.cmd`：交互确认版（输入 `y`/`同意`，控制台可改单券秒数、回车退出）。
   - `一键启动_自动同意.cmd`：自动输入同意，固定 300 秒/券（关闭窗口或 Ctrl+C 停止并恢复）。
   - `恢复配置.cmd`：恢复客户端代理配置。
   - `彻底卸载.cmd`：恢复代理与客户端 `cacert.pem`，移除用户根证书区 `fuck_baidunetdisk Local CA`，清理 state。
   - `说明.md`：面向最终用户的中文步骤与已知问题说明。
   - 保留上游 `原项目README.zh-CN.md`、`LICENSE` 与 `SHA256SUMS.txt`。

5. **明确标注已知局限**
   - README 与 `说明.md` 均写明“界面券生效 ≠ 真实提速”，并引用上游 Issue #1 / #2，避免把本工具宣传为稳定不限速方案。

## 下载与文件

- 推荐从本仓库 [Releases v1.2.4-win-pack](https://github.com/wx-squared/baidunetdisk-win-pack/releases/tag/v1.2.4-win-pack) 下载 `baidunetdisk-win-pack-v1.2.4.zip`，解压即用；也可以直接 clone/下载以下文件：

| 文件 | 说明 |
| --- | --- |
| `fuck_baidunetdisk-windows-x64.exe` | 上游 v1.2.4 官方 Windows x64 Release 二进制（未改动） |
| `启动官方提速.cmd` | 交互式启动（输入 y 同意） |
| `一键启动_自动同意.cmd` | 自动同意启动，300 秒/券 |
| `恢复配置.cmd` | 只恢复客户端代理配置 |
| `彻底卸载.cmd` | 完整清理：代理、客户端 CA、用户根证书 CA、state |
| `修复标签_如果报拒绝访问.cmd` | 将工具目录树完整性设为 Medium |
| `说明.md` | 给最终用户的中文使用说明 |
| `LICENSE` | PolyForm Noncommercial 1.0.0（必须保留） |
| `SHA256SUMS.txt` | 上游各平台 Release 文件校验和 |
| `原项目README.zh-CN.md` | 上游原版说明（其默认状态目录为 `%LOCALAPPDATA%`；本包启动器改用本目录 `state` 子目录，不影响功能） |

**exe SHA-256**（与上游 `SHA256SUMS.txt` 中 `fuck_baidunetdisk-windows-x64.exe` 一致）：

```text
c359bba92bfeab12997648b191db59fd3192b9e10815e4ce4a39e12ea9553524
```

## 使用步骤（简版）

1. 系统要求：Windows 10 / 11 x64；已安装并登录百度网盘 PC 客户端（本包测试于 `8.10.5.101`）。普通用户权限即可，无需管理员。
2. 下载 Release 压缩包并解压到**普通可写目录**，例如 `D:\Tools\BaiduSpeed\`，不要在压缩包预览里直接运行。
3. 先退出正在进行的网盘下载/上传，然后双击 `启动官方提速.cmd`。
4. 黑框提示时输入 `y`（或 `同意`）并回车；如弹出 Windows 证书安全警告，点“是”。
5. 工具会自动结束并重启百度网盘客户端。
6. 在客户端中开始下载，点击“提速/极速下载”入口并使用“极速下载券”。
7. **下载期间保持黑框打开**。关闭黑框或按 Ctrl+C 会恢复客户端代理配置；黑框里也可直接按回车（交互版）停止。
8. 约 5 分钟降速后，在客户端再点一次提速入口续券（交互版可在控制台输入新的秒数，如 `300` 再回车，下一张券生效）。
9. 使用完毕：双击 `恢复配置.cmd` 或 `彻底卸载.cmd`。
10. 若出现 `Access is denied`、`打开用户证书存储区失败（CertOpenStore）`：先双击 `修复标签_如果报拒绝访问.cmd`，然后重新运行启动脚本。

更完整说明见 [说明.md](说明.md)。

## 已知问题与限制

- **不保证提速效果**：
  - 上游 Issue #1（Windows 11、客户端 8.11.1.101）：界面提示加速、券也正常使用，但下载仍只有几十 KB/s；维护者要求补充日志/截图，尚未确认修复。
  - 上游 Issue #2（Windows 10、客户端 8.5.5.103、v1.2.2）：300 秒券速度短暂升到 3 MB/s 后回落 200 KB/s，续券升到 600 KB/s 后再回落 200 KB/s。
- 仅提供 Windows x64 便携包；macOS / Linux 请参考上游文档自行验证。
- 不增加网盘容量、不绕过网页端 3 GB 限制、不绕过需要转存的分享。
- 工具会安装 10 年有效期的本地 CA 证书（当前用户根证书区），并把百度网盘客户端代理指向本机临时端口；运行期间黑框可能输出完整请求 URI 与错误响应（含账号标识、签名参数、文件名），分享截图/日志前请脱敏。
- 可能违反百度网盘服务条款，导致账号被限速、功能受限或封禁；是否使用及使用后果由使用者自行承担。下载完成后建议执行 `彻底卸载.cmd`。
- 本仓库仅做本地分发与脚本修复，不对上游功能、速度效果或账号风险作任何担保。
