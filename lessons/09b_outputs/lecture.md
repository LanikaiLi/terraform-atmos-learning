# 第 9b 课：output 的完整旅程

## 这节课学什么

第 6 课讲了 `output` 能把结果显示出来，第 9 课讲了模块用 `output` 交出结果。这一课把整条线连起来：

- `output` 的值从哪来，到哪去
- 谁会引用 `output`
- 一定要有人引用它吗

## 先用 JavaScript 类比

```js
function makeConfig({ appName }) {
  const file = createFile(`app = ${appName}`);
  return { filePath: file.path, fileId: file.id }; // output
}

const config = makeConfig({ appName: "my-app" });
const notice = makeNotice({ configId: config.fileId }); // 引用 output
console.log(config.fileId);                             // 最外层的 output
```

`output` 就是 `return`。函数里没有 return 的东西，外面拿不到。

## 谁会引用 output

看 `output` 写在哪里：

| 写在哪里 | 谁来用 | 怎么用 |
|---|---|---|
| 子模块里（`modules/xxx/`） | 调用这个模块的代码 | `module.模块名.output名` |
| 最外层（运行 `terraform` 的文件夹） | 人 | apply 后看终端，或运行 `terraform output` |
| 最外层 | 脚本、CI | `terraform output -raw 名字` 或 `terraform output -json` |
| 最外层 | 另一个 Terraform 项目 | 读取这个项目的 state（`terraform_remote_state`），state 见第 11 课 |

所以**最外层的 output 不需要在代码里被引用**，它的读者在 Terraform 外面。第 4 课的 `second_log_filename` 就是这种：没有代码引用它，它是给你看的。

## 完整的旅程

这节课的代码有两个模块：`config` 创建配置文件，`notice` 创建一份说明，里面要写上配置文件的 id。

```mermaid
flowchart TD
  subgraph config["module.config"]
    r1["local_file.this"] --> o1["output file_id"]
  end
  subgraph notice["module.notice"]
    v2["variable config_id"] --> r2["local_file.this"]
  end
  o1 -->|"module.config.file_id"| v2
  o1 -->|"module.config.file_id"| o3["最外层 output config_id"]
  o3 --> t["终端 / 脚本"]
```

图里的箭头表示**值往哪里流**，和 `terraform graph` 的箭头（谁依赖谁）方向相反。

**第 1 站**，`modules/config_file/main.tf`，把内部的值交出去：

```hcl
output "file_id" {
  value = local_file.this.id
}
```

**第 2 站**，最外层 `main.tf`，把它传给另一个模块：

```hcl
module "notice" {
  source    = "./modules/notice_file"
  config_id = module.config.file_id
  # 其他参数省略
}
```

两个模块互相看不见，值必须经过最外层转交：一个模块的 output，变成另一个模块的 variable。

**第 3 站**，最外层 `main.tf`，把它显示出来：

```hcl
output "config_id" {
  value = module.config.file_id
}
```

模块里的 output **不会**自动显示在终端。想看到它，最外层要再写一个 output。

## 为什么不直接把值写死

文件路径是你自己定的，写死也行。但 `id` 要等文件创建之后才存在，你没办法提前知道。

真实项目里到处是这种情况：network 模块创建 VPC，AWS 才分配 `vpc-0abc...` 这样的 id，然后 server 模块需要用到它。这就是 output 最主要的用途。

## 动手练习

在 `lessons/09b_outputs` 里：

```
terraform init
terraform plan
```

在 plan 最下面找到：

```
Changes to Outputs:
  + config_id   = (known after apply)
  + notice_path = "./out/notice.txt"
```

`notice_path` 现在就知道，`config_id` 要等创建之后才知道。然后运行 `terraform apply`，再做下面的练习。

**练习 1：用三种方式读 output**

```
terraform output
terraform output -raw notice_path
terraform output -json
```

再运行 `cat "$(terraform output -raw notice_path)"`，这就是脚本使用 output 的方式。看文件里的 id 和 `config_id` 是否一样。

**练习 2：删掉最外层的 `output "config_id"`，再 plan**

没有资源变化，只有 `Changes to Outputs` 里少了一个。`notice` 照样能拿到 id，因为它引用的是模块的 output，不是最外层的这个。做完把它加回来。

**练习 3：绕过 output，直接拿模块里的 resource**

把最外层 `config_id` 的值改成 `module.config.local_file.this.id`，再 plan：

```
Error: Unsupported attribute

This object does not have an attribute named "local_file".
```

从外面看，模块只有它的 output。做完改回来。

**练习 4：运行 `terraform graph`**

找到 `notice` 指向 `config` 的箭头。引用 output 也会产生依赖，所以 Terraform 会先创建 `config`，和第 3 课的规则一样。

## 常见错误

- **以为模块的 output 会自动显示**：只有最外层的 output 才会显示在终端
- **以为 output 会创建东西**：它只传递值，不算进 `Plan: 2 to add`
- **忘了在模块里写 output**：外面引用时会报 `Unsupported attribute`
- **用 output 显示密码**：可以加 `sensitive = true` 让终端不直接显示，但值仍然以明文存在 state 里，而且 `-raw` 和 `-json` 还是会显示它

## 小测验

1. 第 4 课的 `second_log_filename` 没有任何代码引用它，它有用吗？给谁用？
2. `notice` 模块想用 `config` 模块里的 id，要经过哪几步？
3. 为什么 plan 时 `config_id` 是 `(known after apply)`，而 `notice_path` 不是？
