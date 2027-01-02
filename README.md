# 触弦 - 乐器练习与创作

[![在线体验](https://img.shields.io/badge/在线体验-触弦-f4c66a?style=for-the-badge&logo=googlechrome&logoColor=1a1408)](https://ay1444.github.io/chuxian-app/)
[![下载 APK](https://img.shields.io/badge/下载APK-Android-3ddc84?style=for-the-badge&logo=android&logoColor=1a1408)](https://github.com/Ay1444/chuxian-app/releases/latest/download/chuxian.apk)

手机上的乐器练习与创作工具：演奏、和弦、多轨、节拍器、调音器、听辨与跟弹练习。网页版与 Android APK 共用同一份代码（[www/index.html](www/index.html)），功能一致，支持离线使用。

## 界面预览

| 演奏 | 曲库 / 跟弹 | 和弦指法 |
| --- | --- | --- |
| ![演奏](docs/screenshots/readme-play.jpg) | ![曲库](docs/screenshots/readme-library.jpg) | ![和弦](docs/screenshots/readme-chord.jpg) |

内置深色与浅色（金色 + 白）两套主题，在「我的 → 跟弹设置 → 外观」随时切换。

## 功能一览

- **演奏**：钢琴 / 吉他指板 / 古筝 / 鼓垫，触弦发声，支持延音、滑音与多种音色
- **录音**：一键录制、重命名、删除，导出 MP3（128kbps）到手机本地或分享
- **和弦**：常用和弦库与进行练习，附六弦四品吉他指法图
- **多轨**：多轨编辑与混音，离线渲染导出 MP3
- **AI 作曲**：根据风格与情绪生成旋律与伴奏，可加入多轨或导出
- **写旋律**：钢琴卷帘编辑、循环试听、导出 MIDI / MP3
- **多 MIDI 融合**：多个 MIDI 版本对齐投票，生成更准确的旋律与和弦
- **节拍器**：BPM / 拍号 / 音色 / 预备拍 / Tap 测速，演奏与跟弹页内嵌迷你节拍器
- **调音器**：麦克风实时测音高，标准音 A4 可调（410–470Hz）并可播放
- **听辨练习**：和弦、音程、节奏三类听辨
- **曲库**：内置曲谱 + 自定义导入（JSON / MIDI / 音频），支持搜索、难度与调性筛选、多种排序、滚动分批加载
- **跟弹练习**：跟着曲谱练习，实时命中率 / 连击打分，练习记录与准确率曲线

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

## 更新日志

按批次持续迭代，每条推送都会自动部署网页版并重新打包签名 APK。

### 2027-01 · 多轨增强与版本信息

- 多轨新增「分轨导出」：每条轨道单独离线渲染为 MP3，文件名带轨道名
- 多轨音频轨可设淡入淡出（不淡 / 0.3s / 1s / 2s），实时回放与导出同时生效
- 多轨新增「撤销」（最多 20 步），覆盖新建 / 删除 / 清空 / 录音 / 音量 / 静音 / 独奏 / 音色 / 淡入淡出
- 录音首尾加 15ms 淡入淡出，消除开始与停止时的爆音
- 我的页面底部展示当前版本（平台 / 版本号 / 构建号 / 提交 / 构建时间），由 CI 在构建时写入
- GitHub Release 说明改为可读的更新日志（新功能 / 问题修复 / 其他改动 + 下载入口），并附构建信息

### 2027-01 · 体验打磨

- 录音、多轨、AI 作曲、写旋律的导出统一为 MP3（128kbps，lamejs 本地编码，失败自动回退 WAV）
- 浅色主题补齐全模块（录音 / 多轨 / AI 作曲 / 写旋律 / 节拍器 / 音准 / 听辨 / 融合 / 跟弹）
- PWA 新增 maskable 专用图标，Android 桌面图标不再被裁切
- 内置曲库加载失败时在曲库顶部给出提示与「重试加载」入口
- README 补充界面预览与更新日志

### 2026-12 · 第二批功能

- 录音导出 MP3（128kbps）
- 演奏页与跟弹页内嵌迷你节拍器，与节拍器模块联动
- 跟弹准确率打分（命中率 / 连击 / 最高连击）与历史曲线
- 调音器标准音播放，A4 可调
- 吉他和弦指法图与常用和弦卡片
- 曲库按调性筛选、按最近练习排序
- 浅色主题（金色 + 白）

### 2026-12 · 第一批收尾

- 网页标题与 description / og 元信息，切换模块不再改动标题
- PWA 图标与 APK 图标统一（黑底金色钢琴键），补齐 manifest 与 apple-touch-icon
- 曲库数据拆分为 `songs.json` 异步加载，首屏只渲染 20 首、滚动分批加载
- README 上线

## 曲谱声明

本应用不内置任何受版权保护的商业曲谱。内置曲目由项目自行整理或程序生成，仅供个人学习练习使用；用户自行导入的曲谱仅保存在设备本地，不会上传。请勿将曲谱内容用于商业用途或公开传播。

## 歌词声明

本应用不内置任何歌词内容。歌词需由用户自行导入，或通过联网搜索获取；导入的歌词仅保存在设备本地，不会上传。歌词受版权保护，仅供个人学习使用，请勿用于商业用途或二次分发。

## 反馈

- 邮箱：<3655944208@qq.com>
- 也欢迎在 GitHub 提 Issue：<https://github.com/Ay1444/chuxian-app/issues>
