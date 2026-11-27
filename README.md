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

## Includes, imports en roles (branch tasks)

```bash
ansible-playbook site.yaml --list-tasks
ansible-playbook site.yaml
```

### Verschil tussen import_tasks en include_tasks

- `import_tasks` is statisch: Ansible laadt de taken al in bij het inlezen van het playbook, voordat er iets draait. Daarom zie je ze bij `--list-tasks` gewoon staan, en gelden `when` en tags voor elke taak apart.
- `include_tasks` is dynamisch: Ansible laadt de taken pas in op het moment dat die regel wordt uitgevoerd. Bij `--list-tasks` zie je alleen de include zelf, en tijdens de run zie je eerst de regel `included: ...`.

Wanneer gebruik je welke:

- `import_tasks` als de taken altijd hetzelfde zijn en je ze vooraf wilt kunnen zien (bijv. met `--list-tasks` of tags).
- `include_tasks` als pas tijdens de run bepaald wordt wat er geladen moet worden, bijvoorbeeld met een variabele bestandsnaam, een `loop` of een `when` op basis van een uitkomst eerder in de run.

### Waarom roles handig zijn

Een role bundelt taken, variabelen, templates en handlers in een vaste mappenstructuur. Daardoor kun je dezelfde functionaliteit (zoals `role_firewall`) hergebruiken in meerdere playbooks en projecten, blijft je playbook kort en overzichtelijk, en kun je roles delen via Ansible Galaxy.
