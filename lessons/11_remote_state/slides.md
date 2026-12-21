---
marp: true
theme: default
paginate: true
---

# 第 11 课：远程 State 和加锁

---

## 为什么要远程

团队里 state 必须大家都能访问

就像 Git 的远程仓库

---

## backend 决定 state 在哪

- `local`：本地文件（练习用）
- `s3`：团队常用

---

## key 很重要

key 决定这份 state 叫什么

不同 component、不同环境要用不同 key

---

## 为什么要加锁

两个人同时 apply：

后写的会覆盖先写的

state 和真实世界对不上

---

## 在 Atmos 里找什么

1. 用哪种 backend
2. key 对应哪个 component 和环境
3. 有没有锁

---

## 练习

`terraform state pull` 看 state 从哪里读
