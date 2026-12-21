module "greeting" {
  source   = "./modules/greeting_file"
  filename = "${path.module}/out/module-demo.txt"
  greeting = "Hello from a module"
}

output "module_file" {
  value = module.greeting.file_path
}
