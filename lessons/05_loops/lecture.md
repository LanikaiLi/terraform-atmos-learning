# 第 5 课：循环（count 和 for_each）

## 这节课学什么

- Terraform 没有 `for` 循环语句，也没有 `while`
- 用 `count` 和 `for_each` 一次创建多份
- 为什么 `for_each` 通常比 `count` 更安全

## 先用 JavaScript 类比

```js
["raw", "curated"].forEach((team) => makeFile(team));
```

Terraform 写法：

```hcl
resource "local_file" "team_file" {
  for_each = var.teams
  filename = "out/${each.key}.txt"
}
```

## 为什么没有 while

Terraform 不允许写「一直循环直到某个条件」。它需要在运行前就知道一共要创建几个东西。所以所有「循环」都是 `count` 或 `for_each`。

## count：按数字编号

```hcl
count = 3
```

会创建 3 份，编号是 0、1、2。

- 在代码里用 `count.index` 拿到编号
- 访问时用 `local_file.numbered[0]`、`[1]`、`[2]`

## for_each：按名字

```hcl
for_each = var.teams
```

- `each.key`：名字（这里是 `"raw"` 或 `"curated"`）
- `each.value`：值（这里和 key 一样，因为是 set）
- 访问时用 `local_file.team_file["raw"]`

## count 和 for_each 的关键区别

这是这一课最重要的部分。

| | count | for_each |
|---|---|---|
| 身份标识 | 编号 0, 1, 2 | 名字 "raw", "curated" |
| 删掉中间一个 | 后面的编号会往前挪，可能导致重建 | 只删掉那一个 |
| 推荐程度 | 只用于简单的开关或固定数量 | 大多数情况首选 |

**原因**：`count` 用的是位置。删掉 1 号，原来的 2 号就变成 1 号，Terraform 会以为「2 号被改了」，于是重建。`for_each` 用的是名字，删掉 `"raw"` 只影响 `"raw"`。

注意：这种重建发生在 `count` 和 list 一起用、并且删的不是最后一个的时候。这一课的 `count = 3` 改成 `2`，只会删掉最后一个，不会重建。完整的例子和怎么选，见第 5b 课。

## set 和 list 的区别

- `list`：有顺序，可以重复
- `set`：没有顺序，不能重复

`for_each` 要求是 map 或 set，不能是普通 list。所以这里用 `set(string)`。

## 动手练习

在 `lessons/05_loops` 里：

```
terraform init
terraform plan
terraform apply
```

看 `out/` 里有 `raw.txt`、`curated.txt`、`numbered-0.txt`、`numbered-1.txt`、`numbered-2.txt`。

然后做一个对比实验：

1. 把 `teams` 的 default 改成只有 `["curated"]`，跑 `terraform plan`。plan 里会显示删掉哪一个？
2. 把 `count` 改成 `2`，跑 `terraform plan`。plan 里会显示什么？

## 常见错误

- **在 for_each 里用 list**：要用 `toset(...)` 转成 set
- **访问时忘了 `[0]` 或 `["raw"]`**：被循环创建的东西，访问要带索引或名字
- **用 count 管理有名字的东西**：删除中间一个时会造成连锁重建

## 小测验

1. 你想用名字来区分每一份资源，用 count 还是 for_each？
2. 为什么删掉 count 中间一个，可能会导致后面的资源被重建？
