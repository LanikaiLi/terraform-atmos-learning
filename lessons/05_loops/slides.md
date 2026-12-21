---
marp: true
theme: default
paginate: true
---

# 第 5 课：循环

count 和 for_each

---

## Terraform 没有 for / while 语句

只能用两种方式一次创建多份：

- `count`
- `for_each`

---

## Python 对应

```python
for team in ["raw", "curated"]:
    make_file(team)
```

```hcl
for_each = var.teams
```

---

## count：按编号

- `count = 3` 得到 0, 1, 2
- 用 `count.index` 取编号

---

## for_each：按名字

- `each.key`：名字
- `each.value`：值

---

## 关键区别

| | count | for_each |
|---|---|---|
| 身份 | 编号 | 名字 |
| 删中间一个 | 后面会连锁重建 | 只影响那一个 |
| 推荐 | 简单开关 | 大多数情况 |

---

## 为什么 count 会连锁重建

Terraform 用位置记人

删掉 1 号，2 号变成 1 号

Terraform 以为「2 号被改了」

---

## 练习

1. 把 teams 改成只剩 `curated`，看 plan 删掉哪个
2. 把 count 改成 2，看 plan
