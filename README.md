# Azure Serverless Music Player

This project deploys a simple serverless music player on Azure using Terraform.

## Components

- **Azure Blob Storage**: Stores the music files in a container.
- **Azure Functions**: Serves a simple HTML page with an audio player.
- **Terraform**: Infrastructure as Code using azurerm provider.

## Deployment

1. Ensure you have Azure CLI installed and logged in: `az login`
2. Navigate to the `terraform` directory.
3. Initialize Terraform: `terraform init`
4. Plan the deployment: `terraform plan`
5. Apply the deployment: `terraform apply`

## Access the Application

After deployment, the function URL will be output. Visit it to see the music player.

## Files

- `files/`: Contains the music files to be uploaded to blob storage.
- `terraform/`: Terraform configuration files.
- `function/`: Azure Function code.
- `html/`: (Optional) Static HTML if needed.