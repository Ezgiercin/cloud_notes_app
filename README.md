# Cloud Notes App

Cloud Notes App is a cloud-native web application that demonstrates automated deployment on OpenStack using Infrastructure as Code. The application allows users to create and delete notes through a Flask web interface. Instead of storing notes in application memory, each note is saved as a JSON object in OpenStack Object Storage using OpenStack Application Credentials, providing persistent cloud storage.

## Features

- Automatic infrastructure provisioning with Terraform
- Automatic application deployment using cloud-init
- Dockerized Flask application
- Persistent note storage in OpenStack Swift
- Authentication using OpenStack Application Credentials

## Deployment

Clone the repository:

```bash
git clone https://github.com/Ezgiercin/cloud_notes_app.git
cd cloud_notes_app
```

Configure the required OpenStack environment variables.

Example (PowerShell):

```powershell
$env:OS_AUTH_URL="https://..."
$env:OS_PROJECT_NAME="..."
$env:OS_USERNAME="..."
$env:OS_PASSWORD="..."
$env:OS_USER_DOMAIN_NAME="default"
$env:OS_PROJECT_DOMAIN_NAME="default"
$env:OS_REGION_NAME="RegionOne"
$env:OS_INSECURE="true"
```

Deploy the application:

```bash
cd terraform
terraform init
terraform apply
```

Terraform automatically creates the required OpenStack resources and provisions the virtual machine. During the first boot, cloud-init installs Docker, clones the GitHub repository, builds the Docker image, and starts the application.
