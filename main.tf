module "nodes" {
  source      = "./modules/compute"
  for_each    = { dev = "t3.micro", staging = "t3.small", prod = "t3.medium" }
  environment = each.key
  size        = each.value
  ami         = var.ami
  subnet      = var.subnets[each.key]
  cidr        = var.allowed_cidrs[each.key]
}
