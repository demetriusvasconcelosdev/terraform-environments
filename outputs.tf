output "addresses" { value = { for k, v in module.nodes : k => v.private_ip } }
