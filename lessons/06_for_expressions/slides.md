---
marp: true
theme: default
paginate: true
---

# 第 6 课：for 表达式

像 Python 的列表推导式

---

## 列表推导式

```python
[n.upper() for n in names]
```

```hcl
[for n in var.names : upper(n)]
```

---

## 字典形式

```python
{n: len(n) for n in names}
```

```hcl
{ for n in var.names : n => length(n) }
```

`=>` 读作「键对值」

---

## for 表达式 vs for_each

| | for 表达式 | for_each |
|---|---|---|
| 作用 | 算出一个值 | 创建资源 |
| 位置 | locals / output | resource / module |

一句话：for 表达式算结果，for_each 去创建

---

## output 是什么

= 对外显示的结果

类似 Python 的 `return`

运行 apply 后显示在终端

---

## 练习

1. 改 names，看 output
2. 加一行过滤：`if length(n) > 3`
