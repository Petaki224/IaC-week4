# IaC week 4 - Ansible

Lab 4 (repository les-03 in het lab). Gedaan op mijn homelab met Proxmox in plaats van ESXi.

## VM deployen

- branch test: 1 vm, met app_name="demoapp" in de inventory
- branch productie: 3 vm's (web-1, web-2 en db-1), met de groepen web en db in de inventory

In de map terraform: terraform init en terraform apply. Terraform maakt zelf de inventory.ini voor Ansible. Inloggen op de vm's gaat met een ssh key via cloud-init.

## Ansible gebruiken

ansible.cfg wijst naar inventory.ini, dus -i is niet nodig.

```bash
ansible-playbook opdracht2.yaml
ansible-playbook opdracht3.yaml
```

## Includes, imports en roles

**Verschil:** `import_tasks` is statisch: de taken worden ingeladen bij het inlezen van het playbook. `include_tasks` is dynamisch: de taken worden pas ingeladen tijdens de run.

**Wanneer:** `import_tasks` als de taken altijd hetzelfde zijn. `include_tasks` als pas tijdens de run bepaald wordt wat er geladen moet worden, bijvoorbeeld met een loop of een variabele.

**Waarom roles:** een role bundelt taken, variabelen, templates en handlers op een plek. Zo kun je ze hergebruiken in andere playbooks en houd je je playbook kort.

## Productie

- group_vars/web/vars.yml: nginx_port: 8080
- host_vars/db-1/vars.yml: db_name: myapp
- roles/role_web: nginx op poort nginx_port, index.html.j2 laat hostname en datum zien
- role_db: mariadb-server met database db_name, staat op Ansible Galaxy (Petaki224.role_db) en de code staat in https://github.com/Petaki224/role_db

```bash
ansible-galaxy role install -r requirements.yml
ansible-playbook prod.yaml
```
