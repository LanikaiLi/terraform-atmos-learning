# 第 2 课：变量、类型和 locals

## 这节课学什么

- `variable` 是什么，相当于 JavaScript 的什么
- Terraform 有哪些类型
- `locals` 和 `variable` 的区别
- 变量为什么不能重新赋值

## 先用 JavaScript 类比

```js
function makeSummary(greeting = "Hello", retentionDays = 30) {
  // ...
}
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

| Terraform 类型 | JavaScript 对应 | 例子 |
|---|---|---|
| `string` | `string` | `"dev"` |
| `number` | `number` | `30` |
| `bool` | `boolean` | `true` |
| `list(string)` | `string[]` | `["ana", "ben"]` |
| `map(string)` | `Record<string, string>` | `{ env = "dev" }` |

## variable 和 locals 的本质区别

区别只有一件事：**这个值允不允许从模块外面改。**

- `variable` 是模块的输入。调用方可以用 `-var` 或 `terraform.tfvars` 覆盖它；没人传时，才用 `default`。
- `locals` 是模块内部的名字。写死在这个模块里，外面传不进来，也覆盖不了。

值是常量还是算出来的，不是区别。`locals` 两种都可以：

```hcl
locals {
  env_name    = "dev"                    # 常量，给 "dev" 起个名字，以后只改这一处
  owner_upper = upper(var.tags["owner"]) # 用 variable 算出来的值
}
```

在 JavaScript 里，相当于函数参数和函数内部的变量：

```js
function makeSummary(greeting = "Hello") {       // variable：调用时可以改
  const envName = "dev";                        // local：调用方改不了
  const ownerUpper = tags.owner.toUpperCase();  // local：也可以由别的值算出来
}
```

两者都写在文件顶层，各自是一个独立的块，不写在 `resource` 里面。

| | variable | locals |
|---|---|---|
| 谁能决定这个值 | 模块外面；没传就用 `default` | 只能在这个模块里写死 |
| 值可以是什么 | 传入的值，或 `default` | 常量，或由表达式算出来 |
| 相当于 | 函数参数 | 函数内部的局部名字 |
| 怎么写 | 顶层 `variable "名字" {}` | 顶层 `locals { 名字 = ... }` |
| 怎么引用 | `var.名字` | `local.名字`（单数，不是 `locals`） |

怎么选：希望别的环境或调用方能改，用 `variable`；只在这个模块里用，用 `locals`。

`local_file` 这种资源、以及 `hashicorp/local` 这个 provider，名字里也有 local，和这里的 `locals` 没关系。

## 最重要的一点：不能重新赋值

JavaScript 里你可以：

```js
let x = 1;
x = 2;
```

Terraform 里**不行**。每个名字只能定义一次。这是 Terraform 和 JavaScript 最大的不同之一。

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
- **想在代码里重新赋值**：Terraform 不允许。`variable` 和 `locals` 都只能定义一次；要得到一个新值，就再声明一个 `local`

## 小测验

1. 你想让某个值由外面传进来，用 `variable` 还是 `locals`？
2. `env_name = "dev"` 放在 `locals` 里，是因为它是常量，还是因为外面不该改它？
3. `var.retention_days` 和 `local.env_name` 分别是哪一种？引用 `locals` 里的名字时，前缀是 `local` 还是 `locals`？
