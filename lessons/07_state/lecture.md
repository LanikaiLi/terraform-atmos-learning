# 第 7 课：State（状态文件）

## 这节课学什么

- state 记录了什么，为什么 Terraform 需要它
- 怎么用命令安全地查看 state
- 改名为什么会导致重建，以及 `moved` 块怎么解决
- 为什么绝对不要手动编辑 state

## 先回顾：state 是一本账

第 1 课里，apply 之后会生成 `out/state-demo.txt`。Terraform 同时在 `terraform.tfstate` 里记下：

> 代码里的 `local_file.hello`，对应真实世界的 `out/state-demo.txt`，它的属性是这些

这本账就是 state。

## 先用 JavaScript 类比

```js
// 代码里的名字 -> 真实世界里的对象
const resourceMap = {
  "local_file.hello": "out/state-demo.txt",
};
```

Terraform 比较的是三样东西：

1. 代码里写了什么（你的 `.tf` 文件）
2. state 里记了什么（上一次的账）
3. 真实世界现在是什么（provider 查询得到）

## 查看 state 的三个命令

| 命令 | 作用 | 安全程度 |
|---|---|---|
| `terraform state list` | 列出 state 里所有的资源名字 | 只读，安全 |
| `terraform show` | 显示每个资源的详细属性 | 只读，安全 |
| `terraform state rm` | 让 Terraform 忘掉某个资源（不删真实的东西） | 危险，要先确认 |

**学习时只用前两个。**

## 动手实验 A：看 state

在 `lessons/07_state` 里：

```
terraform init
terraform apply
terraform state list
terraform show
```

记下 `state list` 的输出，应该是 `local_file.hello`。

## 动手实验 B：改名会怎样

1. 把 `main.tf` 里的 `"hello"` 改成 `"greeting"`
2. 运行 `terraform plan`

你会看到类似 `-/+` 的输出，意思是「先删除旧的，再创建新的」。

**原因**：Terraform 看到的是 state 里的 `local_file.hello` 不见了，代码里多了一个 `local_file.greeting`。它没法知道这是改名，只能当作删除加新建。

在真实云端，这意味着 IAM role、数据库之类的东西会被删掉重建，后果很严重。

## 动手实验 C：用 moved 块告诉 Terraform 这是改名

在 `main.tf` 末尾加上：

```hcl
moved {
  from = local_file.hello
  to   = local_file.greeting
}
```

再运行 `terraform plan`，这次应该显示「has moved」，没有删除和新建。

**`moved` 块的作用**：它是写在代码里的「改名记录」，会随代码一起提交到 git，团队里其他人也能看到。这比手动改 state 安全得多。

实验完成后，可以运行 `terraform destroy` 清理。

## 为什么不要手动编辑 state

- state 有固定的内部结构，改错了 Terraform 会报错，或者更糟，误以为东西不存在
- state 可能包含密钥，手动复制粘贴容易泄露
- 多人同时编辑会损坏 state

需要修改 state 时，用 `terraform state` 子命令，或者用 `moved` / `import` 块。

## 常见错误

- **改名后直接 apply**：会删掉真实的东西。先 plan，看到 `-/+` 就停下来
- **把 `terraform.tfstate` 提交到 git**：它可能有敏感信息，还会导致冲突
- **在两台电脑上分别 apply 同一个 stack**：两份 state 会分叉。团队要用远程 state 加锁

## 小测验

1. state 是 Terraform 的什么？用一句话回答。
2. 改名后 plan 显示 `-/+`，说明 Terraform 认为发生了什么？
3. 为什么推荐用 `moved` 块，而不是手动改 state？
