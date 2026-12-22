# 第 5b 课：什么时候用 count，什么时候用 for_each

## 这节课学什么

第 5 课讲了两种写法。这一课从业务角度讲怎么选：

- `count` 和 list 一起用，为什么容易出事
- 为什么有时候改 `count` 又完全没事
- 用一个问题决定用哪个

## 业务场景

公司有三个团队，每个团队一个数据库：

```hcl
variable "teams" {
  type    = list(string)
  default = ["finance", "marketing", "sales"]
}
```

有一天 finance 团队撤销了，你把它从名单里删掉。**你期望的结果**：只删 finance 的数据库，另外两个不受影响。

这节课用本地文件代表数据库。

## 写法一：count + list（容易出事）

第 5 课的 `count = 3` 是写死的数字。这里的数字是从名单算出来的：

```hcl
resource "local_file" "by_count" {
  count    = length(var.teams)
  filename = "${path.module}/out/by_count/${var.teams[count.index]}.txt"
  content  = "Database for ${var.teams[count.index]}"
}
```

分两步读：

1. `length(var.teams)`：名单有 3 个名字，所以创建 3 份
2. `var.teams[count.index]`：第 0 份取名单的第 0 个名字，第 1 份取第 1 个，以此类推

JavaScript 类比：

```js
for (let i = 0; i < teams.length; i++) {
  makeDatabase(teams[i]);
}
```

**问题在这里**：Terraform 记住的是座位号，不是团队名。删掉 finance 后，后面的人都往前挪一位：

| 座位 | 之前 | 之后 | Terraform 的判断 |
|---|---|---|---|
| `by_count[0]` | finance | marketing | 内容变了，删掉重建 |
| `by_count[1]` | marketing | sales | 内容变了，删掉重建 |
| `by_count[2]` | sales | 没有了 | 删掉 |

你只想撤一个团队，结果三个数据库都被动了。

## 写法二：for_each（推荐）

```hcl
resource "local_file" "by_name" {
  for_each = toset(var.teams)
  filename = "${path.module}/out/by_name/${each.key}.txt"
  content  = "Database for ${each.key}"
}
```

`teams` 是 list，`for_each` 不接受 list，所以用 `toset()` 转一下。

Terraform 记住的是名字：`by_name["finance"]`、`by_name["marketing"]`、`by_name["sales"]`。删掉 finance，另外两个的名字没变，所以不会被动到。

## 为什么把 count 从 3 改成 2 没有重建

因为那是从**末尾**减少。去掉的是最后一个座位，前面的人不用挪。

`count` 出不出事，取决于名单在哪里变：

| 名单的变化 | count | for_each |
|---|---|---|
| 删掉最后一个（sales） | 只删 1 个 | 只删 1 个 |
| 删掉中间的（marketing） | 重建 1 个，删 1 个 | 只删 1 个 |
| 删掉第一个（finance） | 重建 2 个，删 1 个 | 只删 1 个 |
| 在最前面加一个（design） | 重建 3 个，新建 1 个 | 只新建 1 个 |

业务上你没法保证永远是最后一个团队被撤销，所以不要靠运气。

## 怎么选：问一个问题

> 这些东西，每一个有没有自己的身份？换成另一个行不行？

**有身份，不能互换：用 `for_each`**

- 例子：每个团队的数据库、每个客户的存储桶、每个员工的账号
- 好处：增减一个，不影响其他人；plan 里直接看到名字，审核的人一眼知道动的是谁

**只是开或关：用 `count`**

```hcl
count = var.enable_audit ? 1 : 0
```

- 例子：prod 开审计日志，dev 不开来省钱
- 好处：写法简单，一个开关控制一个功能

**完全一样，可以互换：用 `count`**

- 例子：3 台一模一样的机器，少哪台都行
- 好处：扩容缩容只要改一个数字

### 用业务语言总结：什么时候用哪个、有什么好处

| | 什么时候用 | 带来的好处（Positive Impact） |
|---|---|---|
| **`for_each`** | 每个资源**有独立身份/名字**（比如每个客户一个库、每个团队一个桶、每个服务一个队列） | **变更安全、零误伤**：下线或改动某个客户/团队，绝对不会影响其他人的线上服务 |
| **`count`** | 1. **开关**（`0` 或 `1`，比如 prod 开监控、dev 关监控）<br>2. **完全一样的副本**（比如“给我 3 台一样的机器，删哪台都无所谓”） | **省事、好扩缩容**：改一个数字就能开关功能（省成本）或增减副本（就像 `3 -> 2` 那样直接删最后一台） |

## 真实项目里的后果

- 数据库、存储桶被重建，**里面的数据可能会丢**
- 就算不丢数据，重建期间服务也可能中断
- 不是每个改动都会重建。有的属性可以原地修改（plan 里是 `~`），有的必须重建（plan 里是 `-/+`），取决于资源类型和改的属性

所以 apply 之前，一定要在 plan 里找 `must be replaced`。

## 动手练习

在 `lessons/05b_count_vs_for_each` 里，先创建三个团队：

```
terraform init
terraform apply
```

下面用 `-var` 临时换名单，不用改代码。**只跑 plan，不要 apply**，这样每次都从同样的三个团队开始比较。

**练习 1：撤掉 finance（第一个）**

```
terraform plan -var 'teams=["marketing","sales"]'
```

对比 `by_count` 和 `by_name` 各动了几个。最后一行应该是：

```
Plan: 2 to add, 0 to change, 4 to destroy.
```

重建一个算一次 add 加一次 destroy。4 个 destroy 里，3 个来自 `by_count`，只有 1 个来自 `by_name`。

**练习 2：撤掉 sales（最后一个）**

```
terraform plan -var 'teams=["finance","marketing"]'
```

这次没有重建，和你把 `count` 从 3 改成 2 是同一种情况。

**练习 3：在最前面加一个 design**

```
terraform plan -var 'teams=["design","finance","marketing","sales"]'
```

先猜 `by_count` 会重建几个，再看结果。

**练习 4：关掉审计**

```
terraform plan -var 'enable_audit=false'
```

只有 `audit[0]` 会被删，这是 `count` 适合的用法。

## 常见错误

- **看到 list 就用 `count = length(...)`**：名单里的东西有名字，就用 `for_each = toset(...)`
- **测试时只删最后一个，就以为 count 没问题**：要试删第一个或中间的
- **在已经上线的项目里直接把 count 改成 for_each**：地址从 `[0]` 变成 `["finance"]`，Terraform 会以为要全部删掉重建。要用第 7 课的 `moved` 块告诉它只是改名

## 小测验

1. 名单是 `["a", "b", "c", "d"]`，用 `count` 管理。删掉 `b`，会重建几个，删几个？
2. 每个客户一个存储桶，用哪个？为什么？
3. 只在 prod 创建一个监控，用哪个？
