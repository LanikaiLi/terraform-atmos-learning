# 第 2 课：变量、类型和 locals

## 这节课学什么

- `variable` 是什么，相当于 Python 的什么
- Terraform 有哪些类型
- `locals` 和 `variable` 的区别
- 变量为什么不能重新赋值

## 先用 Python 类比

```python
def make_summary(greeting: str = "Hello", retention_days: int = 30):
    ...
```

`variable` 就像函数的参数，`default` 就是默认值。

## 三个参数

```hcl
variable "retention_days" {
  type    = number   # 类型：只接受数字
  default = 30       # 默认值：没有外部传入时用 30
}
```

- `type`：限定只能是什么类型，写错会直接报错，这是好事
- `default`：可选。没有 default 的变量，运行时必须由你传入
- `description`：可选，写一句话说明用途，以后别人读得懂

## 常用类型

| Terraform 类型 | Python 对应 | 例子 |
|---|---|---|
| `string` | `str` | `"dev"` |
| `number` | `int` / `float` | `30` |
| `bool` | `bool` | `true` |
| `list(string)` | `list[str]` | `["ana", "ben"]` |
| `map(string)` | `dict[str, str]` | `{ env = "dev" }` |

## variable 和 locals 的区别

| | variable | locals |
|---|---|---|
| 从哪来 | 外面传进来，或用 default | 在这里计算出来 |
| 相当于 | 函数参数 | 模块内部的常量 |
| 引用方式 | `var.名字` | `local.名字` |

## 最重要的一点：不能重新赋值

Python 里你可以：

```python
x = 1
x = 2
```

Terraform 里**不行**。每个名字只能定义一次。这是 Terraform 和 Python 最大的不同之一。

## 动手练习

在 `lessons/02_variables` 里：

```
terraform init
terraform plan
```

然后试三种改法，每次都跑一下 `terraform plan`：

1. 直接改 `variable "greeting"` 的 default，比如改成 `"Hi"`
2. 不改文件，命令行传值：`terraform plan -var 'greeting=Hey'`
3. 把 `retention_days` 的 `type` 改成 `string`，但 default 还是 `30`，看看会不会报错

## 常见错误

- **引用时忘了 `var.` 前缀**：写成 `greeting` 会报错，要写 `var.greeting`
- **type 和 default 对不上**：例如 `type = number` 但 default 写了 `"30"`
- **想在代码里重新赋值**：Terraform 不允许，改用 `locals` 做计算

## 小测验

1. 你想让某个值由外面传进来，用 `variable` 还是 `locals`？
2. `var.retention_days` 和 `local.env_name` 分别是哪一种？
