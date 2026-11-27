# IaC week 4 - Ansible

Uitwerking van lab 4 (repository `les-03` in het lab). Uitgevoerd op mijn eigen homelab: Proxmox VE in plaats van ESXi.

## VM deployen

Branch `test`: 1 VM. Branch `productie`: 3 VM's (web-1, web-2, db-1) vanuit hetzelfde manifest, met in de inventory de groepen `web` en `db`.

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

## Productie (branch productie)

- `group_vars/web/vars.yml`: `nginx_port: 8080`
- `host_vars/db-1/vars.yml`: `db_name: myapp`
- `roles/role_web`: lokale role, nginx op poort `nginx_port`, `index.html.j2` toont hostname en datum
- `role_db`: installeert mariadb-server en maakt database `db_name`. Staat op Ansible Galaxy (`petaki224.role_db`), code in https://github.com/Petaki224/role_db

```bash
ansible-galaxy role install -r requirements.yml
ansible-playbook prod.yaml
```
