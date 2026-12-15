# TechUStart: VM de desarrollo en Azure

Esta configuración crea una VM Ubuntu 22.04, una red virtual, una IP pública
estática y un grupo de seguridad que permite HTTP entrante por el puerto 80.
El resto del tráfico entrante se deniega. La VM acepta autenticación SSH
mediante clave pública y no habilita autenticación por contraseña.

## Requisitos

- Terraform 1.5 o superior
- Azure CLI autenticada (`az login`), permisos para crear recursos y el ID de
  la suscripción seleccionada
- Una clave pública OpenSSH

## Uso

1. Inicializa Terraform:

   ```powershell
   $env:ARM_SUBSCRIPTION_ID = az account show --query id -o tsv
   terraform init
   ```

   Revisa y conserva en el repositorio el archivo `.terraform.lock.hcl`
   generado. Este fija la versión y los checksums del proveedor seleccionado
   para que futuras inicializaciones no actualicen automáticamente el
   proveedor.

2. Crea un plan y aplica la configuración, proporcionando tu clave pública:

   ```powershell
   $env:TF_VAR_ssh_public_key = (Get-Content $env:USERPROFILE\.ssh\id_ed25519.pub -Raw).Trim()
   terraform plan
   terraform apply
   ```

   Sustituye la ruta si tu clave pública tiene otro nombre. No compartas ni
   introduzcas aquí la clave privada.

3. Obtén la dirección IP:

   ```powershell
   terraform output -raw public_ip_address
   ```

   Abre `http://<IP-publica>` para comprobar Apache.

4. Cuando termines, elimina los recursos para evitar cargos:

   ```powershell
   terraform destroy
   ```

El puerto 22 no se abre en el grupo de seguridad; la clave SSH queda instalada,
pero para conectarse por SSH habría que añadir una regla de acceso restringida
a una IP de origen confiable.
