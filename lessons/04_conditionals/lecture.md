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

`count` 是「创建几份」。

- `count = 1`：创建一份
- `count = 0`：一份都不创建

所以：

```hcl
count = var.enable_logs ? 1 : 0
```

意思是：开关打开就创建一份，关上就一份都不创建。

## 访问被 count 控制的资源

因为 `count` 会变成一个列表，访问时要带上 `[0]`：

```hcl
local_file.optional_log[0].filename
```

这是新手最常错的地方之一，后面会在第 5 课再讲。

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
