variable "ami" { type = string }
variable "subnets" { type = map(string) }
variable "allowed_cidrs" { type = map(string) }
module "nodes" {
  source      = "./modules/compute"
  for_each    = { dev = "t3.micro", staging = "t3.small", prod = "t3.medium" }
  environment = each.key
  size        = each.value
  ami         = var.ami
  subnet      = var.subnets[each.key]
  cidr        = var.allowed_cidrs[each.key]
}
output "addresses" { value = { for k, v in module.nodes : k => v.private_ip } }
