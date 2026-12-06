# 01 — Planejamento — Grupo 7

Turma **bsi-26-2** · Domínio: `grupo7.bsi-26-2.maceio.lab`

## Integrantes e usuários

| Aluno | Nome | Usuário da VM |
|:--:|:--|:--|
| 1 | Leonardo Silva | leonardo.silva |
| 2 | Samuel Lima de Souza | samuel.souza |
| 3 | David Emiliano de Oliveira | david.oliveira |
| 4 | Maxwell Barbosa de Carvalho Santo | maxwell.carvalho |

Todas as VMs também têm o usuário `administrador`.

## Endereçamento

| Item | Valor |
|:--|:--|
| Sub-rede | 192.168.26.112/28 |
| Máscara | 255.255.255.240 |
| Broadcast | 192.168.26.127 |
| Endereços úteis | .113 a .126 |
| VMs (VM1..VM8) | .113 a .120 |
| Livres | .121 a .126 |
| Gateway | não há (rede só entre as VMs do grupo) |

## Nomes das VMs

| VM | PC | Hostname | Interface / modo | IP / máscara | FQDN |
|:--:|:--:|:--|:--|:--|:--|
| VM1 | PC1 | g7-pc1-vm1 | enp0s3 · Bridge | 192.168.26.113/28 | g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab |
| VM2 | PC1 | g7-pc1-vm2 | enp0s3 · Bridge | 192.168.26.114/28 | g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab |
| VM3 | PC2 | g7-pc2-vm1 | enp0s3 · Bridge | 192.168.26.115/28 | g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab |
| VM4 | PC2 | g7-pc2-vm2 | enp0s3 · Bridge | 192.168.26.116/28 | g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab |
| VM5 | PC3 | g7-pc3-vm1 | enp0s3 · Bridge | 192.168.26.117/28 | g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab |
| VM6 | PC3 | g7-pc3-vm2 | enp0s3 · Bridge | 192.168.26.118/28 | g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab |
| VM7 | PC4 | g7-pc4-vm1 | enp0s3 · Bridge | 192.168.26.119/28 | g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab |
| VM8 | PC4 | g7-pc4-vm2 | enp0s3 · Bridge | 192.168.26.120/28 | g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab |

## Bloco do /etc/hosts (nas 8 VMs)

Arquivo: [configs/hosts](configs/hosts)

```
# Grupo 7 - bsi-26-2 - grupo7.bsi-26-2.maceio.lab
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab  g7-pc1-vm1
192.168.26.114  g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab  g7-pc1-vm2
192.168.26.115  g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab  g7-pc2-vm1
192.168.26.116  g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab  g7-pc2-vm2
192.168.26.117  g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab  g7-pc3-vm1
192.168.26.118  g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab  g7-pc3-vm2
192.168.26.119  g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab  g7-pc4-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab  g7-pc4-vm2
```

## Topologia


![Topologia do Grupo 7](imagens/topologia-grupo7.svg)
