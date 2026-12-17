variable "region" {
  type    = string
  default = "us-east-1"
}
variable "ami" {
  type = string
  validation {
    condition     = can(regex("^ami-([a-f0-9]{8}|[a-f0-9]{17})$", var.ami))
    error_message = "Supply a valid AMI ID."
  }
}
variable "subnets" {
  type = object({ dev = string, staging = string, prod = string })
  validation {
    condition     = length(distinct(values(var.subnets))) == 3 && alltrue([for id in values(var.subnets) : can(regex("^subnet-([a-f0-9]{8}|[a-f0-9]{17})$", id))])
    error_message = "Use a separate subnet for each environment."
  }
}
variable "allowed_cidrs" {
  type = object({ dev = string, staging = string, prod = string })
  validation {
    condition     = alltrue([for block in values(var.allowed_cidrs) : can(cidrnetmask(block)) && !endswith(block, "/0")])
    error_message = "Supply restricted IPv4 CIDR blocks."
  }
}
