# 第 6 课：for 表达式（像列表推导式）

## 这节课学什么

- `for` 表达式：用来「把一组东西转换成另一组东西」
- 和第 5 课的 `for_each` 有什么不同
- `output` 是什么，怎么把结果显示出来

## 先用 JavaScript 类比

```js
const upperNames = names.map((n) => n.toUpperCase());
```

Terraform 写法：

```hcl
upper_names = [for n in var.names : upper(n)]
```

**读法**：对于 `names` 里的每一个 `n`，结果是 `upper(n)`。

## 两种形式

**形式一：生成列表**

```hcl
[for n in var.names : upper(n)]
```

像 JavaScript 的 `names.map((n) => ...)`。

**形式二：生成字典（map）**

```hcl
{ for n in var.names : n => length(n) }
```

像 JavaScript 的 `Object.fromEntries(names.map((n) => [n, n.length]))`。注意中间的 `=>`，它的意思是「键 => 值」。

## for 表达式和 for_each 的区别

这一点很容易混淆：

| | for 表达式 | for_each |
|---|---|---|
| 作用 | 生成一个值（列表或字典） | 创建真实的资源 |
| 在哪里用 | `locals`、`output`、参数里 | `resource` 或 `module` 的参数里 |
| 类比 | 列表推导式 | 对每个元素执行一次「创建」 |

简单说：**for 表达式算出一个结果，for_each 去创建东西。**

## output 是什么

`output` 是「对外展示结果」。运行 `terraform apply` 后，它会在终端打印出来。

JavaScript 类比：函数的 `return`。

```hcl
output "upper_names" {
  value = local.upper_names
}
```

## 动手练习

在 `lessons/06_for_expressions` 里：

```
terraform init
terraform plan
```

plan 里会直接显示两个 output 的值。然后：

1. 把 `names` 改成你自己的几个名字，看 output 变化
2. 在 `locals` 里加一行：`long_names = [for n in var.names : n if length(n) > 3]`，并加一个 output 显示它。这是 `for` 表达式加过滤条件，类似 JavaScript `filter` 里的条件

## 常见错误

- **字典形式忘了 `=>`**：写成 `:` 会报错
- **把 for 表达式当成 for_each 用**：for 表达式不会创建资源
- **忘了 output**：locals 的值不会自动显示在终端，要用 output 才能看到

## 小测验

1. `[for n in var.names : upper(n)]` 对应的 JavaScript 是什么？
2. 你想算出一个新的列表，用 for 表达式还是 for_each？
