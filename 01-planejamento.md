# 01 — Planejamento da rede do Grupo 7

Antes de criar qualquer máquina, o grupo definiu quem faz parte, qual faixa de endereços usa e como cada VM vai se chamar. Essas decisões valem para as oito VMs e aparecem de novo nos documentos seguintes.

## 1. Identificação do grupo

- **Disciplina:** Fundamentos de Redes de Computadores
- **Turma:** BSI 2026.2 (`bsi-26-2`)
- **Grupo:** 7
- **Projeto:** rede virtualizada com 8 VMs Ubuntu Server 22.04, duas em cada PC do laboratório

### 1.1 Integrantes e usuários

Cada integrante tem uma conta própria em todas as VMs, no formato `nome.sobrenome`, em minúsculas e sem acento. Além dessas, todas as VMs têm a conta `administrador`, criada na instalação.

| Aluno | Nome | Usuário da VM |
|:--:|:--|:--|
| 1 | Leonardo Silva | `leonardo.silva` |
| 2 | Samuel Lima de Souza | `samuel.souza` |
| 3 | David Emiliano de Oliveira | `david.oliveira` |
| 4 | Maxwell Barbosa de Carvalho Santo | `maxwell.carvalho` |

## 2. Endereçamento IPv4

A turma usa a rede `192.168.26.0/24`, dividida em sub-redes `/28`, uma por grupo. O endereço da sub-rede de cada grupo é `192.168.26.(16 × X)/28`, onde X é o número do grupo.

Para o Grupo 7: 16 × 7 = **112**, então a sub-rede é `192.168.26.112/28`. Um `/28` tem 16 endereços: o primeiro (`.112`) identifica a rede, o último (`.127`) é o broadcast, e sobram 14 para equipamentos. As oito VMs ocupam os primeiros oito endereços úteis.

| Parâmetro | Valor |
|:--|:--|
| Sub-rede | `192.168.26.112/28` |
| Máscara | `255.255.255.240` |
| Endereços das VMs | `192.168.26.113` a `192.168.26.120` |
| Endereços livres | `192.168.26.121` a `192.168.26.126` |
| Broadcast | `192.168.26.127` |
| Gateway | não utilizado: a rede existe só entre as VMs do grupo |

Sem gateway, as VMs conversam entre si, mas não saem para outras redes. Por isso o Netplan não terá `routes` nem `nameservers`.

## 3. Nomes e endereços das máquinas

O hostname segue o padrão `g7-pcY-vmZ`: `g7` é o grupo, `pcY` o computador físico (1 a 4) e `vmZ` a VM dentro dele (1 ou 2). O domínio do grupo é `grupo7.bsi-26-2.maceio.lab`, e o nome completo (FQDN) é o hostname seguido do domínio.

| VM | PC | Hostname | Interface / modo | IP / máscara | FQDN |
|:--:|:--:|:--|:--|:--|:--|
| VM1 | PCc | `g7-pc1-vm1` | `enp0s3` · Bridge | `192.168.26.113/28` | `g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab` |
| VM2 | PCc | `g7-pc1-vm2` | `enp0s3` · Bridge | `192.168.26.114/28` | `g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab` |
| VM3 | PCc | `g7-pc2-vm1` | `enp0s3` · Bridge | `192.168.26.115/28` | `g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab` |
| VM4 | PCc | `g7-pc2-vm2` | `enp0s3` · Bridge | `192.168.26.116/28` | `g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab` |
| VM5 | PCc | `g7-pc3-vm1` | `enp0s3` · Bridge | `192.168.26.117/28` | `g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab` |
| VM6 | PCc | `g7-pc3-vm2` | `enp0s3` · Bridge | `192.168.26.118/28` | `g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab` |
| VM7 | PCc | `g7-pc4-vm1` | `enp0s3` · Bridge | `192.168.26.119/28` | `g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab` |
| VM8 | PCc | `g7-pc4-vm2` | `enp0s3` · Bridge | `192.168.26.120/28` | `g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab` |

Todas usam a interface `enp0s3` ligada em **Placa em Ponte (Bridge)**, para que cada VM apareça na rede do laboratório como um computador independente.

## 4. Bloco do `/etc/hosts`

Como não há DNS, o `/etc/hosts` de cada VM leva uma linha para as oito máquinas, com IP, FQDN e apelido. O mesmo bloco é usado nas oito VMs ([configs/hosts](configs/hosts)):

```text
# Grupo 7 - bsi-26-2 - grupo7.bsi-26-2.maceio.lab
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab      g7-pc1-vm1
192.168.26.114  g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab      g7-pc1-vm2
192.168.26.115  g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab      g7-pc2-vm1
192.168.26.116  g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab      g7-pc2-vm2
192.168.26.117  g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab      g7-pc3-vm1
192.168.26.118  g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab      g7-pc3-vm2
192.168.26.119  g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab      g7-pc4-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab      g7-pc4-vm2
```

Além disso, cada VM mantém a linha `127.0.1.1` apontando para o próprio nome, o que a documentação de hosts detalha em [05-hostname-e-hosts.md](05-hostname-e-hosts.md).

## 5. Topologia

### 5.1 Topologia física

Quatro computadores do laboratório ligados a um switch por cabo. Em cada um, o VirtualBox executa duas VMs, e a placa de rede virtual de cada VM fica em modo ponte com a placa física do computador.

| Computador | Máquinas virtuais |
|:--:|:--|
| PC1 | `g7-pc1-vm1` e `g7-pc1-vm2` |
| PC2 | `g7-pc2-vm1` e `g7-pc2-vm2` |
| PC3 | `g7-pc3-vm1` e `g7-pc3-vm2` |
| PC4 | `g7-pc4-vm1` e `g7-pc4-vm2` |

![Topologia física do Grupo 7](imagens/topologia-fisica-grupo7.svg)

### 5.2 Topologia lógica

Do ponto de vista das VMs, a posição do computador físico não importa: as oito estão no mesmo segmento `192.168.26.112/28` e enxergam umas às outras diretamente, pelo IP, pelo apelido ou pelo FQDN.

![Topologia lógica do Grupo 7](imagens/topologia-logica-grupo7.svg)

## 6. Próxima etapa

Com endereços, nomes e topologia definidos, o próximo passo é criar as oito VMs Ubuntu Server: [02-criacao-das-vms.md](02-criacao-das-vms.md).

---

[⬅️ Voltar para o início](README.md) • [Avançar para a criação das VMs ➡️](02-criacao-das-vms.md)
