---
marp: true
theme: default
paginate: true
---

# 第 12 课：Atmos 目录结构

---

## Atmos 是什么

Terraform 只管一个环境

Atmos 负责：同一份代码，在不同环境用不同参数跑

---

## Python 类比

- component = 函数（代码）
- stack = 每个环境传的参数
- Atmos = 组合并运行

---

## 三个核心位置

- `atmos.yaml`：总设置
- `components/terraform/`：Terraform 代码
- `stacks/`：环境配置（YAML）

---

## 关键对应

stack 里的 `vars` → component 里的 `variable`

---

## name_pattern

stack 的名字来自 `stage` 变量

`stage: dev` → stack 叫 dev

---

## 运行

`atmos terraform plan <component> -s <stack>`

---

## 练习

1. 运行 dev 的 plan
2. 改 greeting，看变化
3. 加 prod.yaml，运行 prod
