# Terraform + Atmos 学习 repo

这是我自己的 Terraform 学习 repo。前 11 课只用 `local` provider，不会在云端创建任何东西。第 12 和 13 课需要本机装有 `atmos`。

## 怎么学

每一课有三样东西：

| 文件 | 用途 |
|---|---|
| `lecture.md` | 讲义：先读这个，用中文讲清楚概念 |
| `slides.md` | 幻灯片：复习用 |
| `main.tf`（或 `atmos.yaml` + `components/` + `stacks/`） | 代码：读完讲义再看 |

**学习顺序**：讲义 → slides → 代码 → 动手练习 → 小测验

每课是一个独立文件夹，按数字顺序做。

## 课程目录

| 课 | 文件夹 | 主题 |
|---|---|---|
| 1 | lessons/01_blocks | Block 和 Argument |
| 2 | lessons/02_variables | 变量、类型、locals |
| 3 | lessons/03_interpolation | 字符串插值和引用 |
| 4 | lessons/04_conditionals | 条件判断 `? :` |
| 5 | lessons/05_loops | 循环 count 和 for_each |
| 6 | lessons/06_for_expressions | for 表达式和 output |
| 7 | lessons/07_state | State 状态文件、改名和 moved 块 |
| 7b | lessons/07b_why_state | 为什么需要账本（四个实验） |
| 8 | lessons/08_versions | 版本约束和锁文件 |
| 9 | lessons/09_modules | Module（模块） |
| 10 | lessons/10_read_plan | 读懂 plan 的输出 |
| 11 | lessons/11_remote_state | 远程 State 和加锁（概念） |
| 12 | lessons/12_atmos_structure | Atmos 目录结构和运行 |
| 13 | lessons/13_atmos_stacks | Atmos stack 继承和覆盖 |

## 看 slides 的方法

`slides.md` 是 Marp 格式。在 VS Code 里安装 Marp 插件，打开文件，点预览即可。没有插件也可以直接当普通 Markdown 阅读。

## 旧草稿

`old-drafts/` 是第一版的代码，可以忽略，或者以后手动删掉。
