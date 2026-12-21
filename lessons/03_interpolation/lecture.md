# 第 3 课：字符串插值和引用

## 这节课学什么

- 在字符串里放入变量，用 `${ }`
- 引用另一个 resource 的属性
- Terraform 怎么自动决定先创建谁

## 先用 JavaScript 类比

```js
const filename = `out/summary-${env}.txt`;
```

Terraform 写法：

```hcl
filename = "out/summary-${var.env}.txt"
```

`${ }` 和 JavaScript 模板字符串里的 `${ }` 一样，只不过 Terraform 要把它放在双引号字符串里。

## 引用另一个 resource

```hcl
resource "local_file" "copy_of_summary" {
  content = local_file.summary.content
}
```

这一行的意思是：「我的 content 等于 `local_file.summary` 那个东西的 content」。

JavaScript 类比：

```js
copy.content = summary.content;
```

## 依赖关系是自动的

这是 Terraform 很聪明的地方。上面的代码里，`copy_of_summary` 用了 `summary` 的值，所以 Terraform 会知道：

> 先创建 `summary`，再创建 `copy_of_summary`

你**不需要**写先后顺序。这叫做 **dependency graph（依赖图）**。

依赖关系只看代码里的引用，不看书写顺序。`copy_of_summary` 里只要有一处写了 `local_file.summary.xxx`，就会产生依赖。

`terraform plan` 只显示每个资源最后的属性值，不会列出依赖关系。想看依赖关系，可以运行：

```
terraform graph
```

输出的是 DOT 格式的文字。箭头从「依赖别人的」指向「被依赖的」，所以 `copy_of_summary -> summary` 表示 `copy_of_summary` 依赖 `summary`，创建顺序正好相反：先建 `summary`，再建 `copy_of_summary`。

## 常用的内置函数

| 函数 | 作用 | JavaScript 对应 |
|---|---|---|
| `basename(path)` | 取文件名部分 | `path.basename` |
| `upper("dev")` | 转大写 | `"dev".toUpperCase()` |
| `length(list)` | 长度 | `.length` |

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
2. 把 `copy_of_summary` 的 `content` 和 `filename` 都改成不引用 `local_file.summary` 的固定值，例如：

   ```hcl
   resource "local_file" "copy_of_summary" {
     filename = "${path.module}/out/copy-of-hard-coded.txt"
     content  = "hard-coded"
   }
   ```

   然后运行 `terraform graph`，看 `copy_of_summary` 还有没有指向 `summary` 的箭头。`plan` 不会列出依赖关系，所以要用 `graph` 来看。

## 常见错误

- **忘记 `${ }`**：写成 `"out/summary-var.env.txt"`，文件名会变成字面意思，不是变量的值
- **写 `local_file.summary.content` 时拼错名字**：名字要和 resource 的第二个标签完全一致
- **在 `${ }` 里写了不该写的字符**：只放表达式，不要放多余的引号
- **以为改掉 `content` 就断开依赖**：`filename` 里的 `local_file.summary.filename` 也是引用，只要还有一处引用，依赖就还在

## 小测验

1. `"logs-${var.env}"` 里 `${ }` 相当于 JavaScript 的什么？
2. 为什么 `copy_of_summary` 不需要写「先创建 summary」？
