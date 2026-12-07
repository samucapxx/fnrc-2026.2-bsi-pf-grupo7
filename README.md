# Projeto Final — Fundamentos de Redes de Computadores (BSI 2026.02) — Grupo 7

Rede virtualizada com 8 VMs Ubuntu Server 22.04 distribuídas em 4 PCs do laboratório (2 VMs por PC), ligadas ao switch pelo modo Placa em Ponte (Bridge) do VirtualBox. Sub-rede `192.168.26.112/28`, sem gateway, com IP estático, nomes padronizados e os mesmos usuários em todas as VMs.

Disciplina: Fundamentos de Redes de Computadores · Bacharelado em Sistemas de Informação · IFAL Campus Maceió · Professor: [alaelson](https://github.com/alaelson)

Enunciado: <https://github.com/alaelson/fnrc_bsi_2026.2/tree/main/projeto-final>

## 👥 Integrantes

| Aluno | Nome | Usuário da VM |
|:--:|:--|:--|
| 1 | Leonardo Silva | leonardo.silva |
| 2 | Samuel Lima de Souza | samuel.souza |
| 3 | David Emiliano de Oliveira | david.oliveira |
| 4 | Maxwell Barbosa de Carvalho Santo | maxwell.carvalho |

## 🌐 Resumo da rede

| Item | Valor |
|:--|:--|
| Sub-rede | 192.168.26.112/28 (255.255.255.240) |
| VMs | 192.168.26.113 a 192.168.26.120 |
| Broadcast | 192.168.26.127 |
| Domínio | grupo7.bsi-26-2.maceio.lab |
| Hostname | `g7-pcY-vmZ` (FQDN: `g7-pcY-vmZ.grupo7.bsi-26-2.maceio.lab`) |
| Interface | enp0s3 · Placa em Ponte |

| VM | Hostname | IP | PC |
|:--:|:--|:--|:--:|
| VM1 | g7-pc1-vm1 | 192.168.26.113 | PC1 |
| VM2 | g7-pc1-vm2 | 192.168.26.114 | PC1 |
| VM3 | g7-pc2-vm1 | 192.168.26.115 | PC2 |
| VM4 | g7-pc2-vm2 | 192.168.26.116 | PC2 |
| VM5 | g7-pc3-vm1 | 192.168.26.117 | PC3 |
| VM6 | g7-pc3-vm2 | 192.168.26.118 | PC3 |
| VM7 | g7-pc4-vm1 | 192.168.26.119 | PC4 |
| VM8 | g7-pc4-vm2 | 192.168.26.120 | PC4 |

## 🔑 Acesso às VMs

| Conta | Senha |
|:--|:--|
| `administrador` | `adminifal` |
| `leonardo.silva`, `samuel.souza`, `david.oliveira`, `maxwell.carvalho` | `adminifal` |

As oito VMs usam as mesmas contas e a mesma senha, para o acesso por SSH entre elas.

## 📁 Estrutura do repositório

```text
fnrc-2026.2-bsi-grupo7/
├── README.md
├── 01-planejamento.md
├── 02-criacao-das-vms.md
├── 03-usuarios.md
├── 04-rede-netplan.md
├── 05-hostname-e-hosts.md
├── 06-testes.md
├── configs/
│   ├── hosts
│   └── netplan/
│       ├── g7-pc1-vm1.yaml
│       └── ... (um arquivo por VM)
├── scripts/
│   └── configurar-vm.sh
├── validacao/
│   ├── validacao-pf.sh
│   └── validacao-g7-pcY-vmZ.txt   (saída de cada VM)
└── imagens/
    ├── topologia-fisica-grupo7.svg
    ├── topologia-logica-grupo7.svg
    └── ... (capturas de evidência)
```

## 📚 Documentação

| Etapa | Descrição | Arquivo |
|:--:|:--|:--|
| 01 | Planejamento, endereçamento, nomes, usuários e topologia | [01-planejamento.md](01-planejamento.md) |
| 02 | Criação das VMs (VM base, limpeza, OVA e clones) | [02-criacao-das-vms.md](02-criacao-das-vms.md) |
| 03 | Criação dos usuários dos integrantes | [03-usuarios.md](03-usuarios.md) |
| 04 | Placa em Ponte e IP estático (Netplan) | [04-rede-netplan.md](04-rede-netplan.md) |
| 05 | Hostname e `/etc/hosts` | [05-hostname-e-hosts.md](05-hostname-e-hosts.md) |
| 06 | Testes de `ping`, `ssh` e resolução de nomes | [06-testes.md](06-testes.md) |

## ⚙️ Arquivos de configuração e apoio

- [configs/hosts](configs/hosts): bloco do `/etc/hosts` usado nas 8 VMs.
- [configs/netplan/](configs/netplan/): arquivo Netplan de cada VM.
- [scripts/configurar-vm.sh](scripts/configurar-vm.sh): configura usuários, hostname, `/etc/hosts`, Netplan e identidade (`machine-id` e chaves SSH) de uma VM.
- [validacao/](validacao/): script de validação já configurado para o Grupo 7 e as saídas de cada VM.
- [imagens/](imagens/): capturas de tela usadas como evidência.

## 🤝 Contribuições

Cada integrante registra abaixo as VMs que configurou. As contribuições também aparecem no histórico de commits.

| Integrante | PC | Atividades realizadas |
|:--|:--:|:--|
| Leonardo Silva | PC1 | Criação, limpeza e exportação da `ubuntu-base-v2.ova`; configuração de `g7-pc1-vm1` e `g7-pc1-vm2` |
| Samuel Lima de Souza | PC2 | Estruturação do repositório, scripts de automação/validação e configuração de `g7-pc2-vm1` e `g7-pc2-vm2` |
| David Emiliano de Oliveira | PC3 | Revisão da documentação, fechamento de checklist e validação de `g7-pc3-vm1` e `g7-pc3-vm2` |
| Maxwell Barbosa de Carvalho Santo | PC4 | Configuração de `g7-pc4-vm1` e `g7-pc4-vm2`, testes de conectividade e validação em rede |
