---
marp: true
theme: default
paginate: true
---

# 第 1 课：Block 和 Argument

Terraform 的积木

---

## 核心想法

Terraform 描述的是「我想要的最终状态」

你写配置，它算出差异，再去执行

---

## 一个 block 的三个部分

```hcl
resource "local_file" "hello" {
  filename = "out/hello.txt"
}
```

- `resource`：我要创建一个东西
- `"local_file"`：东西的类型
- `"hello"`：你起的本地名字

---

## Provider 是什么

Provider = 一个插件，负责和外部世界说话

- `local`：操作本地文件
- `aws`：操作 AWS
- `databricks`：操作 Databricks

---

## 四个命令

1. `init`：下载插件（第一次）
2. `plan`：只看，不动（最重要）
3. `apply`：真正执行
4. `destroy`：清理

---

## plan 的符号

- `+` 新建
- `~` 修改
- `-` 删除

---

## 今天的练习

1. 在 `lessons/01_blocks` 里 `terraform init`
2. `terraform plan` 然后 `terraform apply`
3. 改 `content`，再 plan，找到 `~`
4. `terraform destroy`
