# DockerStart · 飞牛容器启动管理 · 项目演变与接手指南

容器依赖的顺序启动、监测与守护工具。原生安装包和容器镜像是两条交付路线，升级修复另有专门分支。

**接手分支**：[`main`](https://github.com/YM040923/fnos-docker-manager/tree/main) · [核对时的文件树 `c813ae04`](https://github.com/YM040923/fnos-docker-manager/tree/c813ae04f1f3f65aa35d9b7af8fdaed618134302) · 可对照的发行标签：[v0.6.1](https://github.com/YM040923/fnos-docker-manager/releases/tag/v0.6.1)

## 为什么这样做

要解决的是宿主重启后容器先后关系与运行状态，而不是给所有服务强制设置同一种重启策略。原生应用还要适配统一入口和升级回调。

## 关键变化

日期按 Git 记录的 UTC 提交日排列；分支并行时，以对应提交和文件树为准。

### 2026-06-04

- **先确定管理方式** · [`87ec29e`](https://github.com/YM040923/fnos-docker-manager/commit/87ec29e49a8577e8fbb2d5cf28668a6b0c94fd7e)  
  保留 fnOS 容器管理器的早期设计。

### 2026-06-05

- **适配统一入口** · [`9618316`](https://github.com/YM040923/fnos-docker-manager/commit/96183161462de6f997a8a538379b189676d6e088)  
  修复通过网关访问时的资源加载。
- **增加有序监测和过滤** · [`84336e9`](https://github.com/YM040923/fnos-docker-manager/commit/84336e942663515f2f983a83e39271ad7a0fb662)  
  从简单开关进入容器编排与监测。

### 2026-07-07

- **提供原生应用** · [`b1a18b4`](https://github.com/YM040923/fnos-docker-manager/commit/b1a18b4fb8e5d757d801247f63e408132d58ac5b)  
  记录 DockerStart 的 fnOS 交付。
- **增加容器分发** · [`945a495`](https://github.com/YM040923/fnos-docker-manager/commit/945a4953985d13cc44664be454ae3f47b843640c)  
  在原生包之外保留常规容器部署方案。

### 2026-12-13

- **隔离升级回调** · [`1d742ce`](https://github.com/YM040923/fnos-docker-manager/commit/1d742ce70657fc3c3b7fca0b1e728dea6f9eaecc)  
  修复线避免在安装升级回调期间重新解开正在运行的服务文件。该提交不是 v0.6.1 已含修复的证明。

## 维护路线

已发版本见 `v0.6.1`。若问题发生在原生应用安装或升级阶段，先比较 [fix/fnos-manager-0.6.2](https://github.com/YM040923/fnos-docker-manager/tree/fix/fnos-manager-0.6.2) 与 `main`。修复分支名称不是已发版本。不要为了验证文档而重启正在使用的容器。

## 从哪里读起

以下链接固定到核对时的版本。开始修改前请比较接手分支的后续变化。

- [`cmd`](https://github.com/YM040923/fnos-docker-manager/tree/c813ae04f1f3f65aa35d9b7af8fdaed618134302/cmd)
- [`src`](https://github.com/YM040923/fnos-docker-manager/tree/c813ae04f1f3f65aa35d9b7af8fdaed618134302/src)
- [`packaging`](https://github.com/YM040923/fnos-docker-manager/tree/c813ae04f1f3f65aa35d9b7af8fdaed618134302/packaging)
- [`scripts`](https://github.com/YM040923/fnos-docker-manager/tree/c813ae04f1f3f65aa35d9b7af8fdaed618134302/scripts)
- [`docs`](https://github.com/YM040923/fnos-docker-manager/tree/c813ae04f1f3f65aa35d9b7af8fdaed618134302/docs)
- [`docker-compose.yml`](https://github.com/YM040923/fnos-docker-manager/blob/c813ae04f1f3f65aa35d9b7af8fdaed618134302/docker-compose.yml)

## 下一次怎样验证

先用两个测试容器验证顺序、延迟、手动停用和监测恢复。飞牛应用另测网关静态资源、升级回调和原偏好；镜像启动通过不等于原生包升级通过。

记录整理于 2026-12-14。本页描述版本证据和建议验证方法，不代表重新构建、部署或验收。
