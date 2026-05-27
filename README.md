# dab

Projeto base para Azure Databricks com:

- **Terraform** para provisionar a infraestrutura no Azure
- **Databricks Asset Bundles** para publicar jobs e código para dev/prod

## Estrutura

```text
.
├── databricks.yml
├── bundles/
│   └── jobs.yml
├── src/
│   └── notebooks/
│       └── hello.py
└── terraform/
    ├── main.tf
    ├── outputs.tf
    ├── providers.tf
    ├── variables.tf
    └── env/
        ├── dev.tfvars
        └── prod.tfvars
```

## Terraform

O Terraform cria, por ambiente:

- resource group
- storage account
- workspace do Azure Databricks

### Exemplo

```bash
cd terraform
terraform init
terraform plan -var-file=env/dev.tfvars
terraform apply -var-file=env/dev.tfvars
```

## Databricks bundle

O bundle publica um job simples de exemplo no workspace do ambiente selecionado.

### Exemplo

```bash
databricks bundle validate
databricks bundle deploy -t dev
databricks bundle run hello_world -t dev
```

## Próximos passos

- substituir os placeholders de host do Databricks pelos valores do Terraform
- adicionar backend remoto para o estado do Terraform
- evoluir o job de exemplo para a lógica real do projeto
