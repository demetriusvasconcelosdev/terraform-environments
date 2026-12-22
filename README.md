# Configuração de Infraestrutura Multi-Ambiente

Provision isolated EC2 configurations for three environments.

## Run locally

Use Terraform 1.6+. Validate locally with `terraform init -backend=false` and `terraform validate`.

For planning supply an ami string and subnets and allowed_cidrs maps keyed by dev, staging and prod. These resources are private instances with no public address. Review costs and network inputs before provisioning.

## Project structure

The root module separates provider versions, validated inputs, resources and outputs. The compute module owns the network rules and instance. Supply a different subnet per environment and restrict the source CIDRs.

## Verification

Run `terraform fmt -check -recursive`, `terraform init -backend=false` and `terraform validate` without deploying resources.

<!-- fluxo -->
## Regras de provisionamento

O [módulo raiz](main.tf) cria uma instância por ambiente. O [módulo de computação](modules/compute/main.tf) resolve a VPC da sub-rede informada e cria o grupo de segurança nessa VPC.

| Ambiente | Tipo EC2 | Sub-rede | Origem autorizada em TCP 8080 |
| --- | --- | --- | --- |
| Desenvolvimento | `t3.micro` | `subnets.dev` | `allowed_cidrs.dev` |
| Homologação | `t3.small` | `subnets.staging` | `allowed_cidrs.staging` |
| Produção | `t3.medium` | `subnets.prod` | `allowed_cidrs.prod` |

- As [validações de entrada](variables.tf) exigem três IDs de sub-rede distintos. A AMI compartilhada e as sub-redes usam os prefixos `ami-` e `subnet-` com 8 ou 17 dígitos hexadecimais minúsculos.
- Cada ambiente precisa de um bloco IPv4 em CIDR. A validação rejeita o prefixo `/0`. Confira se o intervalo também atende à política de acesso da rede.
- As instâncias ficam sem IP público, com o volume raiz cifrado e tokens obrigatórios no serviço de metadados. A saída `addresses` associa o ambiente ao IP privado.
- `terraform validate` verifica a configuração local. A verificação das entradas reais, da existência das sub-redes e das mudanças propostas depende de um plano com variáveis e acesso à AWS.

## Exemplo de execução

Os mapas de sub-redes e faixas de acesso separam desenvolvimento, homologação e produção. As instâncias são configuradas sem endereço público. A validação local confere a configuração sem aplicar mudanças na AWS.

![Verificação local dos módulos Terraform](docs/fluxo/1.png)
<!-- /fluxo -->
