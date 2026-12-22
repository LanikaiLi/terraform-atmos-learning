module "config" {
  source   = "./modules/config_file"
  filename = "${path.module}/out/config.txt"
  app_name = "my-app"
}

// 第 2 站：引用 config 模块的 output，当作 notice 模块的输入
module "notice" {
  source      = "./modules/notice_file"
  filename    = "${path.module}/out/notice.txt"
  config_path = module.config.file_path
  config_id   = module.config.file_id
}

// 第 3 站：最外层的 output，给终端前的人或脚本看
output "config_id" {
  value = module.config.file_id
}

output "notice_path" {
  value = module.notice.file_path
}
