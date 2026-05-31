# TP11 — Infraestructura como Codigo (IaC) con Terraform

## Estructura del proyecto

    devops-TP11/
    ├── main.tf               <- orquesta modulos
    ├── providers.tf          <- provider Docker
    ├── variables.tf          <- declaracion de variables
    ├── outputs.tf            <- valores de salida
    ├── terraform.tfvars      <- valores por defecto
    ├── modules/
    │   ├── network/          <- redes Docker
    │   ├── storage/          <- volumenes Docker
    │   └── app/              <- contenedores
    ├── envs/
    │   └── prod/             <- tfvars de produccion
    └── scripts/
        └── verificar.sh

## Recursos creados

    - 2 redes Docker (app + monitoring)
    - 3 volumenes (postgres + grafana + prometheus)
    - 3 contenedores (postgres + backend + frontend)

## Comandos principales

    terraform init              # descarga providers
    terraform validate          # valida sintaxis
    terraform plan              # muestra cambios
    terraform apply             # aplica cambios
    terraform destroy           # elimina todo
    terraform state list        # lista recursos
    terraform output            # muestra outputs

## Multi-entorno

    terraform apply                                          # dev (default)
    terraform apply -var-file=envs/prod/terraform.tfvars     # prod

## Escalar

    terraform apply -var="backend_replicas=3" -auto-approve

## Verificar

    bash scripts/verificar.sh
