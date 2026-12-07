# 06 — Testes e validação

Referência: [Roteiro 04](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/04-ssh-e-diagnostico-de-rede.md).

## 1. Ambiente dos testes

Os testes desta página foram executados em um **ensaio prévio**, com as oito VMs ligadas ao mesmo tempo em um único computador e conectadas por uma rede interna do VirtualBox (`g7-teste`), que faz o papel do switch. Cada VM foi acessada pelo próprio console. O Netplan, os IPs, os nomes e os usuários são exatamente os que valem no laboratório; muda apenas o modo da placa (Rede Interna aqui, Placa em Ponte lá). A repetição no laboratório está na seção 6.

O FQDN de cada VM é o apelido seguido de `.grupo7.bsi-26-2.maceio.lab`.

| VM (apelido) | IPv4 |
|:--|:--|
| `g7-pc1-vm1` | `192.168.26.113` |
| `g7-pc1-vm2` | `192.168.26.114` |
| `g7-pc2-vm1` | `192.168.26.115` |
| `g7-pc2-vm2` | `192.168.26.116` |
| `g7-pc3-vm1` | `192.168.26.117` |
| `g7-pc3-vm2` | `192.168.26.118` |
| `g7-pc4-vm1` | `192.168.26.119` |
| `g7-pc4-vm2` | `192.168.26.120` |

## 2. Ping por IP, apelido e FQDN

Cada VM testa as outras sete de três formas. O `ping` pelo IP prova a conectividade; pelo apelido e pelo FQDN prova que o `/etc/hosts` está resolvendo.

```bash
ping -c 3 192.168.26.115
ping -c 3 g7-pc2-vm1
ping -c 3 g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab
```

Cada célula da matriz resume os quatro testes de um par (ping por IP, por apelido, por FQDN e porta 22/TCP aberta). `OK` significa que os quatro passaram. O resultado bruto está em [validacao/matriz-conectividade.txt](validacao/matriz-conectividade.txt).

| origem \ destino | pc1-vm1 | pc1-vm2 | pc2-vm1 | pc2-vm2 | pc3-vm1 | pc3-vm2 | pc4-vm1 | pc4-vm2 |
|:--|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| `g7-pc1-vm1` | — | OK | OK | OK | OK | OK | OK | OK |
| `g7-pc1-vm2` | OK | — | OK | OK | OK | OK | OK | OK |
| `g7-pc2-vm1` | OK | OK | — | OK | OK | OK | OK | OK |
| `g7-pc2-vm2` | OK | OK | OK | — | OK | OK | OK | OK |
| `g7-pc3-vm1` | OK | OK | OK | OK | — | OK | OK | OK |
| `g7-pc3-vm2` | OK | OK | OK | OK | OK | — | OK | OK |
| `g7-pc4-vm1` | OK | OK | OK | OK | OK | OK | — | OK |
| `g7-pc4-vm2` | OK | OK | OK | OK | OK | OK | OK | — |

**Resultado:** 56 de 56 pares aprovados, sem nenhuma falha.

As capturas abaixo mostram cada origem com os três pings para cada um dos sete destinos:

<details>
<summary>Origem: g7-pc1-vm1 (192.168.26.113)</summary>

![Pings de g7-pc1-vm1 para g7-pc1-vm2](imagens/g7-pc1-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc1-vm1 para g7-pc2-vm1](imagens/g7-pc1-vm1-para-g7-pc2-vm1.png)

![Pings de g7-pc1-vm1 para g7-pc2-vm2](imagens/g7-pc1-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc1-vm1 para g7-pc3-vm1](imagens/g7-pc1-vm1-para-g7-pc3-vm1.png)

![Pings de g7-pc1-vm1 para g7-pc3-vm2](imagens/g7-pc1-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc1-vm1 para g7-pc4-vm1](imagens/g7-pc1-vm1-para-g7-pc4-vm1.png)

![Pings de g7-pc1-vm1 para g7-pc4-vm2](imagens/g7-pc1-vm1-para-g7-pc4-vm2.png)

</details>

<details>
<summary>Origem: g7-pc1-vm2 (192.168.26.114)</summary>

![Pings de g7-pc1-vm2 para g7-pc1-vm1](imagens/g7-pc1-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc2-vm1](imagens/g7-pc1-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc2-vm2](imagens/g7-pc1-vm2-para-g7-pc2-vm2.png)

![Pings de g7-pc1-vm2 para g7-pc3-vm1](imagens/g7-pc1-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc3-vm2](imagens/g7-pc1-vm2-para-g7-pc3-vm2.png)

![Pings de g7-pc1-vm2 para g7-pc4-vm1](imagens/g7-pc1-vm2-para-g7-pc4-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc4-vm2](imagens/g7-pc1-vm2-para-g7-pc4-vm2.png)

</details>

<details>
<summary>Origem: g7-pc2-vm1 (192.168.26.115)</summary>

![Pings de g7-pc2-vm1 para g7-pc1-vm1](imagens/g7-pc2-vm1-para-g7-pc1-vm1.png)

![Pings de g7-pc2-vm1 para g7-pc1-vm2](imagens/g7-pc2-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc2-vm1 para g7-pc2-vm2](imagens/g7-pc2-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc2-vm1 para g7-pc3-vm1](imagens/g7-pc2-vm1-para-g7-pc3-vm1.png)

![Pings de g7-pc2-vm1 para g7-pc3-vm2](imagens/g7-pc2-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc2-vm1 para g7-pc4-vm1](imagens/g7-pc2-vm1-para-g7-pc4-vm1.png)

![Pings de g7-pc2-vm1 para g7-pc4-vm2](imagens/g7-pc2-vm1-para-g7-pc4-vm2.png)

</details>

<details>
<summary>Origem: g7-pc2-vm2 (192.168.26.116)</summary>

![Pings de g7-pc2-vm2 para g7-pc1-vm1](imagens/g7-pc2-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc1-vm2](imagens/g7-pc2-vm2-para-g7-pc1-vm2.png)

![Pings de g7-pc2-vm2 para g7-pc2-vm1](imagens/g7-pc2-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc3-vm1](imagens/g7-pc2-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc3-vm2](imagens/g7-pc2-vm2-para-g7-pc3-vm2.png)

![Pings de g7-pc2-vm2 para g7-pc4-vm1](imagens/g7-pc2-vm2-para-g7-pc4-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc4-vm2](imagens/g7-pc2-vm2-para-g7-pc4-vm2.png)

</details>

<details>
<summary>Origem: g7-pc3-vm1 (192.168.26.117)</summary>

![Pings de g7-pc3-vm1 para g7-pc1-vm1](imagens/g7-pc3-vm1-para-g7-pc1-vm1.png)

![Pings de g7-pc3-vm1 para g7-pc1-vm2](imagens/g7-pc3-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc3-vm1 para g7-pc2-vm1](imagens/g7-pc3-vm1-para-g7-pc2-vm1.png)

![Pings de g7-pc3-vm1 para g7-pc2-vm2](imagens/g7-pc3-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc3-vm1 para g7-pc3-vm2](imagens/g7-pc3-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc3-vm1 para g7-pc4-vm1](imagens/g7-pc3-vm1-para-g7-pc4-vm1.png)

![Pings de g7-pc3-vm1 para g7-pc4-vm2](imagens/g7-pc3-vm1-para-g7-pc4-vm2.png)

</details>

<details>
<summary>Origem: g7-pc3-vm2 (192.168.26.118)</summary>

![Pings de g7-pc3-vm2 para g7-pc1-vm1](imagens/g7-pc3-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc1-vm2](imagens/g7-pc3-vm2-para-g7-pc1-vm2.png)

![Pings de g7-pc3-vm2 para g7-pc2-vm1](imagens/g7-pc3-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc2-vm2](imagens/g7-pc3-vm2-para-g7-pc2-vm2.png)

![Pings de g7-pc3-vm2 para g7-pc3-vm1](imagens/g7-pc3-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc4-vm1](imagens/g7-pc3-vm2-para-g7-pc4-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc4-vm2](imagens/g7-pc3-vm2-para-g7-pc4-vm2.png)

</details>

<details>
<summary>Origem: g7-pc4-vm1 (192.168.26.119)</summary>

![Pings de g7-pc4-vm1 para g7-pc1-vm1](imagens/g7-pc4-vm1-para-g7-pc1-vm1.png)

![Pings de g7-pc4-vm1 para g7-pc1-vm2](imagens/g7-pc4-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc4-vm1 para g7-pc2-vm1](imagens/g7-pc4-vm1-para-g7-pc2-vm1.png)

![Pings de g7-pc4-vm1 para g7-pc2-vm2](imagens/g7-pc4-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc4-vm1 para g7-pc3-vm1](imagens/g7-pc4-vm1-para-g7-pc3-vm1.png)

![Pings de g7-pc4-vm1 para g7-pc3-vm2](imagens/g7-pc4-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc4-vm1 para g7-pc4-vm2](imagens/g7-pc4-vm1-para-g7-pc4-vm2.png)

</details>

<details>
<summary>Origem: g7-pc4-vm2 (192.168.26.120)</summary>

![Pings de g7-pc4-vm2 para g7-pc1-vm1](imagens/g7-pc4-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc4-vm2 para g7-pc1-vm2](imagens/g7-pc4-vm2-para-g7-pc1-vm2.png)

![Pings de g7-pc4-vm2 para g7-pc2-vm1](imagens/g7-pc4-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc4-vm2 para g7-pc2-vm2](imagens/g7-pc4-vm2-para-g7-pc2-vm2.png)

![Pings de g7-pc4-vm2 para g7-pc3-vm1](imagens/g7-pc4-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc4-vm2 para g7-pc3-vm2](imagens/g7-pc4-vm2-para-g7-pc3-vm2.png)

![Pings de g7-pc4-vm2 para g7-pc4-vm1](imagens/g7-pc4-vm2-para-g7-pc4-vm1.png)

</details>


## 3. Acesso por SSH

Cada integrante entrou com a **própria conta** em uma VM de **outro computador**, executando `hostname` e `w` na sessão remota. O nome do destino confirma que o acesso chegou na máquina certa, e o campo de origem mostra o IP da VM de onde veio a conexão.

```bash
ssh leonardo.silva@g7-pc3-vm2
hostname
w
exit
```

| Usuário | Origem | Destino | Resultado |
|:--|:--|:--|:--:|
| `leonardo.silva` | `g7-pc1-vm1` | `g7-pc3-vm2` | OK |
| `samuel.souza` | `g7-pc2-vm1` | `g7-pc4-vm2` | OK |
| `david.oliveira` | `g7-pc3-vm1` | `g7-pc1-vm2` | OK |
| `maxwell.carvalho` | `g7-pc4-vm1` | `g7-pc2-vm2` | OK |

```text
leonardo.silva@g7-pc1-vm1 $ ssh leonardo.silva@g7-pc3-vm2
hostname: g7-pc3-vm2
usuario:  leonardo.silva
origem:   192.168.26.113

samuel.souza@g7-pc2-vm1 $ ssh samuel.souza@g7-pc4-vm2
hostname: g7-pc4-vm2
usuario:  samuel.souza
origem:   192.168.26.115

david.oliveira@g7-pc3-vm1 $ ssh david.oliveira@g7-pc1-vm2
hostname: g7-pc1-vm2
usuario:  david.oliveira
origem:   192.168.26.117

maxwell.carvalho@g7-pc4-vm1 $ ssh maxwell.carvalho@g7-pc2-vm2
hostname: g7-pc2-vm2
usuario:  maxwell.carvalho
origem:   192.168.26.119
```

![SSH de leonardo.silva: g7-pc1-vm1 para g7-pc3-vm2](imagens/g7-pc1-vm1_ssh_leonardo.silva.png)

![SSH de samuel.souza: g7-pc2-vm1 para g7-pc4-vm2](imagens/g7-pc2-vm1_ssh_samuel.souza.png)

![SSH de david.oliveira: g7-pc3-vm1 para g7-pc1-vm2](imagens/g7-pc3-vm1_ssh_david.oliveira.png)

![SSH de maxwell.carvalho: g7-pc4-vm1 para g7-pc2-vm2](imagens/g7-pc4-vm1_ssh_maxwell.carvalho.png)

**Resultado:** as quatro contas abriram sessão SSH entre VMs de PCs diferentes, e o destino registrou o IP de origem correto.

## 4. Resolução de nomes

```bash
getent hosts g7-pc4-vm2
```

A saída deve trazer o IP `192.168.26.120`, o FQDN e o apelido. As capturas de cada VM estão em [05-hostname-e-hosts.md](05-hostname-e-hosts.md), seção 3.

## 5. Script de validação

O script do professor, já ajustado para o Grupo 7 ([validacao/validacao-pf.sh](validacao/validacao-pf.sh)), roda em cada VM como `administrador`:

```bash
sudo bash validacao-pf.sh | tee validacao-$(hostname -s).txt
```

Ele confere hostname, FQDN, IP, `/etc/hosts`, usuários, serviço SSH e a conectividade com as outras sete VMs. Os relatórios completos ficam em [validacao/](validacao/).

| VM | Relatório | Passou | Falhou | Avisos |
|:--|:--|:--:|:--:|:--:|
| `g7-pc1-vm1` | [validacao-g7-pc1-vm1.txt](validacao/validacao-g7-pc1-vm1.txt) | 64 | 0 | 0 |
| `g7-pc1-vm2` | [validacao-g7-pc1-vm2.txt](validacao/validacao-g7-pc1-vm2.txt) | 64 | 0 | 0 |
| `g7-pc2-vm1` | [validacao-g7-pc2-vm1.txt](validacao/validacao-g7-pc2-vm1.txt) | 64 | 0 | 0 |
| `g7-pc2-vm2` | [validacao-g7-pc2-vm2.txt](validacao/validacao-g7-pc2-vm2.txt) | 64 | 0 | 0 |
| `g7-pc3-vm1` | [validacao-g7-pc3-vm1.txt](validacao/validacao-g7-pc3-vm1.txt) | 64 | 0 | 0 |
| `g7-pc3-vm2` | [validacao-g7-pc3-vm2.txt](validacao/validacao-g7-pc3-vm2.txt) | 64 | 0 | 0 |
| `g7-pc4-vm1` | [validacao-g7-pc4-vm1.txt](validacao/validacao-g7-pc4-vm1.txt) | 64 | 0 | 0 |
| `g7-pc4-vm2` | [validacao-g7-pc4-vm2.txt](validacao/validacao-g7-pc4-vm2.txt) | 64 | 0 | 0 |

**Resultado:** cada uma das oito VMs terminou com 64 verificações aprovadas, nenhuma falha e nenhum aviso (aproveitamento de 100%).

> Nos relatórios do ensaio aparece uma linha `[INFO]` sobre rota padrão. Ela vem da placa NAT extra que usamos só para administrar as VMs a partir do computador do ensaio; no laboratório essa placa não existe, e o projeto não exige gateway.

As capturas mostram o final da execução (seção 6 e resumo):

![Validação de g7-pc1-vm1](imagens/g7-pc1-vm1_validacao.png)

![Validação de g7-pc1-vm2](imagens/g7-pc1-vm2_validacao.png)

![Validação de g7-pc2-vm1](imagens/g7-pc2-vm1_validacao.png)

![Validação de g7-pc2-vm2](imagens/g7-pc2-vm2_validacao.png)

![Validação de g7-pc3-vm1](imagens/g7-pc3-vm1_validacao.png)

![Validação de g7-pc3-vm2](imagens/g7-pc3-vm2_validacao.png)

![Validação de g7-pc4-vm1](imagens/g7-pc4-vm1_validacao.png)

![Validação de g7-pc4-vm2](imagens/g7-pc4-vm2_validacao.png)

## 6. Teste no laboratório (Placa em Ponte)

A mesma bateria deve ser repetida com as VMs nos quatro computadores do laboratório, com o Adaptador 1 em Placa em Ponte. O resultado entra na tabela abaixo.

| Verificação | Resultado no laboratório |
|:--|:--:|
| Placa em Ponte ativa nas 8 VMs | |
| `validacao-pf.sh` sem falhas nas 8 VMs | |
| `ping` entre VMs de PCs diferentes (IP, apelido e FQDN) | |
| SSH dos 4 integrantes entre PCs diferentes | |

---

[⬅️ Voltar para hostname e hosts](05-hostname-e-hosts.md)
