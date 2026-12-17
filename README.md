# Configuração de Infraestrutura Multi-Ambiente

Provision isolated EC2 configurations for three environments.

## Run locally

Use Terraform 1.6+. Validate locally with `terraform init -backend=false` and `terraform validate`.

For planning supply an ami string and subnets and allowed_cidrs maps keyed by dev, staging and prod. These resources are private instances with no public address. Review costs and network inputs before provisioning.

## Project structure

The root module separates provider versions, validated inputs, resources and outputs. The compute module owns the network rules and instance. Supply a different subnet per environment and restrict the source CIDRs.

## Verification

Run `terraform fmt -check -recursive`, `terraform init -backend=false` and `terraform validate` without deploying resources.
