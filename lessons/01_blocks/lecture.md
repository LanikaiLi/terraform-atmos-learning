# 第 1 课：Block 和 Argument（积木和参数）

## 这节课学什么

- Terraform 文件是由一块一块的 **block（积木）** 组成的
- 每个 block 里面有 **argument（参数）**，格式是 `名字 = 值`
- 学会读懂第一个完整的 Terraform 文件

## 先用 JavaScript 类比

```js
const hello = new LocalFile({ filename: "out/hello.txt", content: "Hello from Terraform" });
```

在 Terraform 里，同样的意思写成：

```hcl
resource "local_file" "hello" {
  filename = "out/hello.txt"
  content  = "Hello from Terraform"
}
```

| Terraform 里的部分 | 白话解释 | JavaScript 对应 |
|---|---|---|
| `resource` | 这个 block 的类型：我要创建一个东西 | `new` 一个 class |
| `"local_file"` | 要创建的东西的种类 | class 的名字 |
| `"hello"` | 你给它起的本地名字，之后代码里引用它用这个名字 | `const` 变量名 |
| `filename = ...` | 参数：文件名 | 构造函数的参数对象 |

## 什么是 provider（提供者）

`local_file` 不是 Terraform 自带的，它来自 **provider**。Provider 是一个插件，负责和某个外部世界说话。

- `local` provider：操作你电脑上的文件
- `aws` provider：操作 AWS
- `databricks` provider：操作 Databricks

`terraform { required_providers { ... } }` 这一段的意思是：请先下载 `local` 这个插件。

## Terraform 的四个命令

这四步是你每天都会用的，顺序固定：

1. `terraform init`：下载 provider 插件。只在第一次或者换 provider 时需要
2. `terraform plan`：只看不动。显示「如果现在执行，会改什么」。**这是最重要的一步**
3. `terraform apply`：真正执行。它会再问你一次 yes
4. `terraform destroy`：删掉这个 lesson 创建的所有东西

## 动手练习

在 `lessons/01_blocks` 文件夹里：

```
terraform init
terraform plan
terraform apply
```

看到 `out/hello.txt` 出现了，打开它。然后：

1. 把 `content` 改成别的字，再跑 `terraform plan`，看 plan 里哪一行是 `~`（修改）
2. 再跑 `terraform apply`
3. 最后跑 `terraform destroy` 清理

## 常见错误

- **忘记 init**：会报 provider 找不到，先跑 `terraform init`
- **把 `hello` 当成文件名**：`hello` 只是 Terraform 里的内部名字，文件名是 `filename` 参数决定的
- **`plan` 里的符号**：`+` 是新建，`~` 是修改，`-` 是删除

## 小测验

1. `resource "local_file" "hello"` 里，哪个是类型，哪个是你起的名字？
2. 只想看会改什么、不想真的改，该用哪个命令？
