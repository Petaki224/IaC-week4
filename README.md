# IaC week 4 - Ansible

Uitwerking van lab 4 (repository `les-03` in het lab). Uitgevoerd op mijn eigen homelab: Proxmox VE in plaats van ESXi.

## VM deployen

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars   # vul pm_api_token in
terraform init
terraform apply
cd ..
```

Terraform maakt 1 Ubuntu 24.04 VM. Inloggen gaat met SSH-key (cloud-init). Terraform schrijft zelf de Ansible inventory `inventory.ini`, met bij de host `app_name="demoapp"`.

## Ansible gebruiken

`ansible.cfg` wijst naar `inventory.ini`, dus `-i` is niet nodig.

```bash
ansible-playbook opdracht2.yaml   # opdracht 2: variabelen
ansible-playbook opdracht3.yaml   # opdracht 3: voorwaardelijke taken
```
