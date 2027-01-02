# 触弦 - 乐器练习与创作

[![在线体验](https://img.shields.io/badge/在线体验-触弦-f4c66a?style=for-the-badge&logo=googlechrome&logoColor=1a1408)](https://ay1444.github.io/chuxian-app/)
[![下载 APK](https://img.shields.io/badge/下载APK-Android-3ddc84?style=for-the-badge&logo=android&logoColor=1a1408)](https://github.com/Ay1444/chuxian-app/releases/latest/download/chuxian.apk)

手机上的乐器练习与创作工具：演奏、和弦、多轨、节拍器、调音器、听辨与跟弹练习。网页版与 Android APK 共用同一份代码（[www/index.html](www/index.html)），功能一致，支持离线使用。

## 功能一览

- **演奏**：钢琴 / 吉他指板，触弦发声，支持延音、滑音与多种音色
- **录音**：一键录制、重命名、删除，导出到手机本地或分享
- **和弦**：常用和弦库与进行练习
- **多轨**：多轨编辑与混音
- **AI 作曲**：根据参数生成旋律与伴奏
- **多 MIDI 融合**：多个 MIDI 版本对齐投票，生成更准确的旋律与和弦
- **节拍器 / 调音器 / 听辨**：日常练习工具
- **曲库**：内置曲谱 + 自定义导入（JSON / MIDI / 音频），支持搜索、筛选与排序
- **跟弹练习**：跟着曲谱练习，记录进度与评分

## 快速开始

### 在线体验

直接打开：<https://ay1444.github.io/chuxian-app/>（支持添加到主屏幕，离线可用）。

### 下载 APK

Android 用户可直接下载最新安装包：<https://github.com/Ay1444/chuxian-app/releases/latest/download/chuxian.apk>

### 本地运行

页面为纯静态单文件应用，无需构建：

```bash
# 在仓库根目录启动任意静态服务器，例如
python3 -m http.server 8080
# 浏览器打开 http://localhost:8080/www/
```

### 自行构建 APK

推送代码到 `main` 分支后，GitHub Actions（`.github/workflows/build-android.yml`）会自动使用 Capacitor 打包、签名并发布 Release APK。

## 曲谱声明

本应用不内置任何受版权保护的商业曲谱。内置曲目由项目自行整理或程序生成，仅供个人学习练习使用；用户自行导入的曲谱仅保存在设备本地，不会上传。请勿将曲谱内容用于商业用途或公开传播。

## 歌词声明

本应用不内置任何歌词内容。歌词需由用户自行导入，或通过联网搜索获取；导入的歌词仅保存在设备本地，不会上传。歌词受版权保护，仅供个人学习使用，请勿用于商业用途或二次分发。

## 反馈

- 邮箱：<3655944208@qq.com>
- 也欢迎在 GitHub 提 Issue：<https://github.com/Ay1444/chuxian-app/issues>
