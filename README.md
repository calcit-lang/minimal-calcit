## Minimal Calcit

<a href="https://repo.calcit-lang.org/calcit-viewer/?repo=calcit-lang/minimal-calcit" target="_blank" rel="noopener noreferrer">在 Calcit Viewer 中浏览源码</a>（基于本模板创建新仓库后，请将链接中的 `?repo=<owner>/<repo>` 更新为你自己的仓库路径）

> This repo demonstrates a minimal Calcit project using the canonical
> `calcit.cirru` source snapshot.

使用者影响：CLI 与 `@calcit/procs` 同步配对 **0.66.0**。
复制模板后须同步工具链与依赖，并重新生成 `js-out/`；0.62 使用自包含的 Typed Core JS runtime，旧生成物不可混用。
官方 `edit format` 确认 Snapshot 已符合当前类型标注语法、无需改写；不改示例逻辑、Node入口或公开类型，不新增检查脚本/测试框架。

状态：native/Node 入门模板，不作为独立业务模块发版。工具链使用 Calcit 0.66.0，
两个示例函数均为 `Fn() -> Unit`；源码和入口配置以 `calcit.cirru` 为准，
依赖版本以 `deps.cirru` 为准。入口不在依赖清单重复声明。

本地验收：原生运行、全定义检查、完整 strict、JS 生成与 Node 原流程通过。
依赖安装及 Linux CI 以本次 alpha 发布完成后的实际结果为准。

### Usages

1. Install Calcit.

Install the exact Calcit 0.66.0 prebuilt binary for a supported platform from the
[Calcit 0.66.0 release](https://github.com/calcit-lang/calcit/releases/tag/0.66.0).
The JavaScript runtime is pinned to the same version in `package.json`.

以该release实际提供的宿主平台为准；Linux CI通过不等于所有平台均已提供预编译包或完成验收。

2. Run this demo.

```bash
calcit calcit.cirru
```

```bash
.
├── README.md
├── calcit.cirru # canonical source snapshot
└── deps.cirru # toolchain and module metadata
```

### Run compiled JavaScript

Since Calcit compile js into `js-out/*.mjs` files, you need to add `main.mjs` as entry first:

```js
import { main_$x_ } from "./js-out/app.main.mjs";
main_$x_();
```

then install the runtime dependency, run with Node.js with ES Modules support:

```bash
yarn install --immutable
calcit calcit.cirru js
node main.mjs
```

CI checks the canonical snapshot, all definitions and the strict workflow, runs the native demo,
then compiles and runs it with Node.js. This is a native/Node example, not a
browser frontend: there are no static assets to upload to COS or CDN paths to
configure.

本轮保留 Snapshot、两个 `Fn() -> Unit` 函数、Node入口和原 native/Node 执行，只同步正式版
CLI/runtime 与正常生成的 lock。原源码使用的求和、range 和库函数无需改写；以 0.66.0
的格式、全定义、完整 strict、native 和 Node 原流程验收，不关闭默认 proof audit。
示例应输出求和 20、range 0 到 99 并调用库函数。这里只是入门示例，不冒称已有独立单元测试套件。
模板元数据 0.1.3 保持不变，不另发 tag 或业务模块版本。

### Editor

Use Calcit's structured `query`, `edit`, and `tree` commands to inspect and
change `calcit.cirru`. Run `calcit docs agents --contract` before automated
mutations; use `calcit docs agents --full` for first orientation or when the
contract digest changes. The commands are complementary.
The legacy `compact.cirru` and `bundle_calcit` workflow has been retired.

[Calcit Editor](https://github.com/calcit-lang/editor) 与新 Snapshot 格式的写回兼容仍在
[迁移中](https://github.com/calcit-lang/editor/issues/83)；本模板使用上述官方结构化 CLI 维护源码。
[calcit-workflow](https://github.com/calcit-lang/calcit-workflow) 可作为 CI 工作流参考。

### License

MIT
