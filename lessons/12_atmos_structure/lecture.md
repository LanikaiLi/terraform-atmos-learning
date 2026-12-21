# 第 12 课：Atmos 的目录结构

## 这节课学什么

- Atmos 是什么，为什么要用它
- 三个核心位置：`atmos.yaml`、`components/`、`stacks/`
- 怎么运行 `atmos terraform plan <component> -s <stack>`

## 先用 Python 类比

Terraform 本身只管一个环境。Atmos 负责「同一份代码，在 dev 和 prod 里用不同参数跑」。

```python
# 代码只写一份
def greeting_file(stage, greeting): ...

# 配置决定每个环境传什么
dev  = greeting_file(stage="dev",  greeting="Hello from dev")
prod = greeting_file(stage="prod", greeting="Hello from prod")
```

- **component** = 代码（像那个函数）
- **stack** = 配置（像每个环境传的参数）
- **Atmos** = 把两者组合起来运行的工具

## 三个核心位置

```
lessons/12_atmos_structure/
├── atmos.yaml                 # 总设置：去哪里找代码和配置
├── components/terraform/      # 所有 component（Terraform 代码）
│   └── greeting_file/
│       └── main.tf
└── stacks/                    # 所有 stack（环境配置，YAML）
    └── dev.yaml
```

| 位置 | 作用 | 类比 |
|---|---|---|
| `atmos.yaml` | 告诉 Atmos 代码和配置在哪 | 项目的 config 文件 |
| `components/terraform/` | Terraform 代码 | 源代码 |
| `stacks/` | YAML 配置，决定环境参数 | 环境变量文件 |

## 读 atmos.yaml

```yaml
components:
  terraform:
    base_path: "components/terraform"   # component 在这里

stacks:
  base_path: "stacks"                   # stack 在这里
  name_pattern: "{stage}"               # stack 的名字用 stage 命名
```

`name_pattern: "{stage}"` 意思是：stack 的名字就是 `stage` 变量的值。所以 `dev.yaml` 里 `stage: dev` 对应的 stack 名字就是 `dev`。

## 读 stacks/dev.yaml

```yaml
vars:                       # 全局变量，所有 component 都能用
  stage: dev

components:
  terraform:
    greeting_file:          # 对应 components/terraform/greeting_file
      vars:                 # 这个 component 专用的变量
        greeting: "Hello from dev"
```

**YAML 里的 `vars` 就是传给 Terraform 的 variable。** 这是最关键的对应关系。

## 动手练习

在 `lessons/12_atmos_structure` 里：

```
atmos terraform plan greeting_file -s dev
```

看 plan 输出。注意 `greeting` 的值来自 `stacks/dev.yaml`，不是来自 `main.tf`。

然后：

1. 把 `dev.yaml` 里的 `greeting` 改掉，再 plan，看变化
2. 再加一个 `stacks/prod.yaml`，`stage: prod`，然后运行 `atmos terraform plan greeting_file -s prod`

## 常见错误

- **stack 名字和 name_pattern 对不上**：找不到 stack 会报错
- **component 名字写错**：要和 `components/terraform/` 下的文件夹名完全一致
- **在 component 里写死值**：应该让值来自 stack，这样才能复用

## 小测验

1. component 和 stack 分别是什么？用 Python 类比说一下。
2. `name_pattern: "{stage}"` 的作用是什么？
