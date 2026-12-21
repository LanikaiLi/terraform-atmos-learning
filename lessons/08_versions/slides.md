---
marp: true
theme: default
paginate: true
---

# 第 8 课：版本约束和锁文件

---

## 两个文件，两种角色

- `main.tf` 里的 version：约定（像 package.json）
- `.terraform.lock.hcl`：收据（像 package-lock.json）

---

## 版本符号

- `~> 2.0`：2.x，不允许 3.0
- `>= 1.5.0`：没有上限，危险
- `2.1.0`：完全固定

---

## 为什么要写 version

不写，init 就取安装那天的最新版

今天和下周可能不一样

---

## 锁文件要提交

它记录实际装的版本和校验码

保证团队和 CI 用的是同一个版本

---

## 练习

1. 找到锁文件里的 version
2. 改成 `~> 1.0`，看 init 报错
3. `terraform init -upgrade`
