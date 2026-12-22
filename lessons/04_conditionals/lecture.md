# 第 4 课：条件判断（? :）

## 这节课学什么

- Terraform 没有 `if / else` 语句
- 用 `条件 ? 值A : 值B` 代替
- 用 `count = 0` 实现「不创建」

## 先用 JavaScript 类比

```js
const count = enableLogs ? 1 : 0;
```

Terraform 写法：

```hcl
count = var.enable_logs ? 1 : 0
```

**读法**：问号前面是条件，问号后面是「条件为真时的值」，冒号后面是「条件为假时的值」。

## 为什么没有 if / else

Terraform 的代码是用来**描述**状态的，不是用来**执行**步骤的。所以它只提供「选一个值」的表达式，不提供「做一件事」的语句。

所以你在 Terraform 里看到的判断，几乎都长这样：

```hcl
值 = 条件 ? 选项A : 选项B
```

## 用 count 做开关

`count` 是 Terraform 内置的通用参数，**所有** `resource` 都能写它，用来决定这个资源要创建几份：

- `count = 0`：一份都不创建
- `count = 1`：创建一份
- `count = 3`：创建三份

所以：

```hcl
count = var.enable_logs ? 1 : 0
```

意思是：开关打开就创建一份，关上就一份都不创建。

如果 `count` 大于 1，在资源**内部**可以用 `count.index`（从 0 开始的编号：`0, 1, 2...`）来区分每一份，避免多个实例互相覆盖：

```hcl
resource "local_file" "log" {
  count    = 3
  filename = "${path.module}/out/log-${count.index}.txt" # log-0.txt, log-1.txt, log-2.txt
  content  = "logs are on"
}
```

## 访问被 count 控制的资源

注意区分**内部**和**外部**：

- **资源内部**：用 `count.index` 拿到当前这一份的编号（0, 1, 2...）。
- **资源外部**（比如在另一个 `resource` 或 `output` 里引用它）：只要一个资源写了 `count`，哪怕 `count = 1`，它就变成了一个**列表**，不能再直接写 `local_file.optional_log.filename`，必须带上下标 `[0]`：

```hcl
# ❌ 报错：因为 optional_log 加了 count，它现在是个列表
# content = local_file.optional_log.filename

# ✅ 正确：取第 0 份
content = local_file.optional_log[0].filename
```

这就像 JavaScript 里，哪怕数组里只有 1 个元素 `[file]`，你也得写 `files[0].filename`，不能写 `files.filename`。

> 注意：如果 `count = 0`，列表是空的，直接写 `[0]` 会报错（越界）。实际项目里外部引用时通常也要配合条件判断。

这一块是新手最常错的地方之一，后面会在第 5 课再讲。

## 动手练习

在 `lessons/04_conditionals` 里：

```
terraform init
terraform plan
```

看到会创建 `optional_log`。然后：

1. 运行 `terraform plan -var 'enable_logs=false'`，看它是否消失
2. 把 default 改成 `false`，再 plan 一次，结果一样吗？

## 常见错误

- **写成 `if`**：Terraform 不认识，要用 `? :`
- **忘了 `count`**：不写 count 的资源，就无法用开关控制
- **访问时忘了 `[0]`**：被 count 控制的资源是列表

## 小测验

1. 要关掉某个资源，count 应该设成几？
2. `a ? b : c` 里，哪一部分是条件为假时的值？
