terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }

  # 本地练习用：state 存在本地文件里
  # 真实团队里会换成 S3 等远程存储，见 lecture.md
  backend "local" {
    path = "out/demo.tfstate"
  }
}

resource "local_file" "shared" {
  filename = "${path.module}/out/shared.txt"
  content  = "state lives remotely in real teams"
}
