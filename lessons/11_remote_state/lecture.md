# 第 11 课：远程 State 和加锁

## 这节课学什么

- 为什么团队不能把 state 只放在自己电脑上
- backend 是什么
- 加锁（locking）为什么重要
- 你在 Atmos 配置里会看到的 backend 长什么样

## 先回顾第 7 课

state 是 Terraform 的账本。在一个人的电脑上，它就是 `terraform.tfstate` 这个文件。

问题是：团队里有好几个人，state 应该放哪里？

## 先用 Git 类比

| Git | Terraform |
|---|---|
| 本地仓库 | 本地 state 文件 |
| 远程仓库（GitHub） | 远程 state（S3 等） |
| push 之前 pull | 运行前读取远程 state |
| 两个人同时 push 冲突 | 两个人同时 apply 会损坏 state |

团队的 state 必须放在一个大家都能访问的地方，这就是 **remote backend**。

## backend 是什么

backend 决定 state 存在哪里。`main.tf` 里的写法：

```hcl
terraform {
  backend "local" {
    path = "out/demo.tfstate"
  }
}
```

这里我们用 `local`，state 在本地。

团队里常见的是 `s3`，大致长这样（**这是示例，不要在本 repo 里运行**）：

```hcl
terraform {
  backend "s3" {
    bucket = "some-team-terraform-state"
    key    = "dbx-iam/dev/terraform.tfstate"
    region = "us-east-1"
  }
}
```

`key` 就像文件路径，决定这一份 state 叫什么。不同 component、不同环境要用不同的 key，否则会互相覆盖。

## 加锁是什么

加锁的意思是：**同一时间只允许一个人 apply**。

想象两个人同时 apply：

1. A 读取 state
2. B 读取 state
3. A 写入新 state
4. B 写入新 state，覆盖了 A 的结果

结果：state 和真实世界对不上了。加锁就是为了防止这种情况。

具体用什么锁，取决于 backend。不同工具的实现不同，你只需要知道「有锁，才能安全协作」。

## 你在 Atmos 里会看到什么

Atmos 的配置里会有 backend 相关的设置，通常在 stack 或 component 的配置里指定 bucket、key 这类参数。

你以后读 `dbx-iam` 的配置时，找 backend 那一段，记住三件事：

1. 它用哪种 backend
2. key 是什么（对应哪个 component 和环境）
3. 有没有锁

## 动手练习（纯概念，不需要云端）

在 `lessons/11_remote_state` 里：

```
terraform init
terraform apply
terraform state pull
```

`terraform state pull` 会把当前 state 打印出来，这是读取 backend 的方式。注意它是从 `out/demo.tfstate` 读的，因为 backend 指向了那里。

## 常见错误

- **多个 component 用了同一个 key**：会互相覆盖，非常危险
- **忘了环境不同要用不同 key**：dev 和 prod 的 state 必须分开
- **手动删除远程 state 文件**：等于删掉了账本

## 小测验

1. 为什么团队不能把 state 只放在自己电脑上？
2. 加锁防止的是什么情况？
