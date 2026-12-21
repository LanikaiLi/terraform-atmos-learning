# 第 3 课：字符串插值和引用

## 这节课学什么

- 在字符串里放入变量，用 `${ }`
- 引用另一个 resource 的属性
- Terraform 怎么自动决定先创建谁

## 先用 Python 类比

```python
filename = f"out/summary-{env}.txt"
```

Terraform 写法：

```hcl
filename = "out/summary-${var.env}.txt"
```

`${ }` 就是 Python 的 `{ }`，只不过 Terraform 是在字符串外面包一层 `"..."`。

## 引用另一个 resource

```hcl
resource "local_file" "copy_of_summary" {
  content = local_file.summary.content
}
```

这一行的意思是：「我的 content 等于 `local_file.summary` 那个东西的 content」。

Python 类比：

```python
copy.content = summary.content
```

## 依赖关系是自动的

这是 Terraform 很聪明的地方。上面的代码里，`copy_of_summary` 用了 `summary` 的值，所以 Terraform 会知道：

> 先创建 `summary`，再创建 `copy_of_summary`

你**不需要**写先后顺序。这叫做 **dependency graph（依赖图）**。

## 常用的内置函数

| 函数 | 作用 | Python 对应 |
|---|---|---|
| `basename(path)` | 取文件名部分 | `os.path.basename` |
| `upper("dev")` | 转大写 | `"dev".upper()` |
| `length(list)` | 长度 | `len()` |

## 特殊变量 `path.module`

`path.module` 表示「当前这个文件夹的路径」。所以 `${path.module}/out/hello.txt` 就是「当前文件夹下的 out/hello.txt」。

## 动手练习

在 `lessons/03_interpolation` 里：

```
terraform init
terraform plan
```

看 plan 里 `copy_of_summary` 的 `content` 会显示什么。然后：

1. 运行 `terraform plan -var 'env=prod'`，看文件名怎么变
2. 把 `copy_of_summary` 的 `content` 改成 `"hard-coded"`，再 plan，看它还依赖 `summary` 吗

## 常见错误

- **忘记 `${ }`**：写成 `"out/summary-var.env.txt"`，文件名会变成字面意思，不是变量的值
- **写 `local_file.summary.content` 时拼错名字**：名字要和 resource 的第二个标签完全一致
- **在 `${ }` 里写了不该写的字符**：只放表达式，不要放多余的引号

## 小测验

1. `"logs-${var.env}"` 里 `${ }` 相当于 Python 的什么？
2. 为什么 `copy_of_summary` 不需要写「先创建 summary」？
