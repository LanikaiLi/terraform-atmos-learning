# 第 10 课：读懂 plan 的输出

## 这节课学什么

- plan 每一行的符号是什么意思
- `~`、`-/+`、`+`、`-` 的区别
- `known after apply` 是什么
- `forces replacement` 是什么意思，为什么它最危险

## 先用 git diff 类比

plan 就像 `git diff`：

- `+` 新增的行
- `-` 删除的行
- `~` 修改的行

Terraform 在 plan 里用的是同样的思路，只是它比较的是「代码」和「真实世界」。

## 四个符号

| 符号 | 意思 | 风险 |
|---|---|---|
| `+` | 新建 | 低 |
| `~` | 原地修改（in-place update） | 中 |
| `-/+` | 删除再重建（replace） | 高 |
| `-` | 删除 | 高 |

**`-/+` 是最需要警惕的**，它意味着真实的东西会被删掉再创建。数据库、IAM role、存储桶都可能因此丢数据或中断服务。

## forces replacement 是什么

plan 里有时会看到一行：

```
# local_file.demo must be replaced
-/+ resource "local_file" "demo" {
      ~ filename = "out/a.txt" -> "out/b.txt" # forces replacement
}
```

意思是：你改的这个参数，**云端不允许原地修改**，只能删掉重建。`# forces replacement` 就是在提醒你这一点。

## known after apply 是什么

```
+ id = (known after apply)
```

意思是：这个值要等 apply 之后才知道。比如资源的 ID、创建时间，Terraform 在 plan 时还不知道。

这很正常，不需要担心。

## 读 plan 的顺序

1. 先看最后一行：`Plan: 1 to add, 0 to change, 0 to destroy.`
2. 如果 `destroy` 不是 0，逐行看是哪一个东西要删
3. 找 `forces replacement`
4. 确认每一个变化都是你预期的

## 动手练习

在 `lessons/10_read_plan` 里：

```
terraform init
terraform apply
```

然后依次做三个实验，每次只改一样东西，再 plan：

1. 改 `content`（`var.content`），看是不是 `~`
2. 改 `filename`（`var.filename`），看是不是 `-/+` 并带 `forces replacement`
3. 不改代码，直接运行 `terraform plan`，看结论是不是 `No changes`

## 常见错误

- **只看 `~` 和 `+`，忽略 `-/+`**：`-/+` 才是真正要小心的
- **看到 known after apply 就慌**：这通常是正常的
- **没看最后的汇总行**：汇总行的 destroy 数字是最快的安全检查

## 小测验

1. 哪个符号代表「删掉再重建」？
2. `forces replacement` 的意思是什么？
