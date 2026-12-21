---
marp: true
theme: default
paginate: true
---

# 第 7 课：State

Terraform 的账本

---

## State 是什么

一本账：

代码里的名字 → 真实世界里的东西

Terraform 靠它知道「哪些东西是我建的」

---

## 类比：数据库 migration 表

- Django / Alembic 记录「哪些迁移执行过」
- Terraform state 记录「哪些真实资源存在，ID 是什么」

---

## Terraform 比较三样东西

1. 代码里写了什么
2. state 里记了什么
3. 真实世界现在是什么

---

## 查看 state（安全）

- `terraform state list`：列出名字
- `terraform show`：看详细属性

学习时只用这两个

---

## 改名的陷阱

`hello` 改成 `greeting`

Terraform 看到：旧的没了，新的出现了

结果：`-/+` 删除并重建

---

## 解决办法：moved 块

```hcl
moved {
  from = local_file.hello
  to   = local_file.greeting
}
```

改名记录写在代码里，随 git 提交

---

## 不要手动编辑 state

- 结构固定，改错会出问题
- 可能含有密钥
- 多人同时改会损坏

---

## 练习

1. `terraform state list` 和 `terraform show`
2. 改名，看 plan 的 `-/+`
3. 加 `moved` 块，看 plan 变成 has moved
