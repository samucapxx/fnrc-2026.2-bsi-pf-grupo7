# 06 — Testes e validação

Referência: [Roteiro 04](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/04-ssh-e-diagnostico-de-rede.md).

## 1. Ping entre as VMs (IP, apelido e FQDN)

Cada VM faz ping nas outras 7. Exemplo a partir da `g7-pc1-vm1`:

```bash
ping -c 3 192.168.26.115
ping -c 3 g7-pc2-vm1
ping -c 3 g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab
```

Matriz de resultado (preencher com OK / FALHOU):

| origem \ destino | pc1-vm1 | pc1-vm2 | pc2-vm1 | pc2-vm2 | pc3-vm1 | pc3-vm2 | pc4-vm1 | pc4-vm2 |
|:--|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| g7-pc1-vm1 | — | | | | | | | |
| g7-pc1-vm2 | | — | | | | | | |
| g7-pc2-vm1 | | | — | | | | | |
| g7-pc2-vm2 | | | | — | | | | |
| g7-pc3-vm1 | | | | | — | | | |
| g7-pc3-vm2 | | | | | | — | | |
| g7-pc4-vm1 | | | | | | | — | |
| g7-pc4-vm2 | | | | | | | | — |

![Ping da VM3 para a VM8](imagens/g7-pc2-vm1_ping.png)

## 2. SSH entre VMs de PCs diferentes

Cada integrante acessa com o próprio usuário:

```bash
ssh leonardo.silva@g7-pc3-vm2
hostname     # dentro da sessão remota
w            # mostra a sessão aberta e o IP de origem
exit
```

| Usuário | Origem | Destino | Resultado |
|:--|:--|:--|:--:|
| leonardo.silva | g7-pc1-vm1 | g7-pc3-vm2 | |
| samuel.souza | | | |
| david.oliveira | | | |
| maxwell.carvalho | | | |

![SSH de g7-pc1-vm1 para g7-pc3-vm2](imagens/g7-pc1-vm1_ssh.png)

## 3. Resolução de nomes

```bash
getent hosts g7-pc4-vm2
```

## 4. Script de validação

Em cada VM (o script já está configurado para o Grupo 7):

```bash
sudo bash validacao-pf.sh | tee validacao-$(hostname -s).txt
```

O resultado esperado é nenhum item com `FALHOU`. As saídas ficam em [validacao/](validacao/):

| VM | Arquivo | Passou | Falhou |
|:--|:--|:--:|:--:|
| g7-pc1-vm1 | validacao/validacao-g7-pc1-vm1.txt | | |
| g7-pc1-vm2 | validacao/validacao-g7-pc1-vm2.txt | | |
| g7-pc2-vm1 | validacao/validacao-g7-pc2-vm1.txt | | |
| g7-pc2-vm2 | validacao/validacao-g7-pc2-vm2.txt | | |
| g7-pc3-vm1 | validacao/validacao-g7-pc3-vm1.txt | | |
| g7-pc3-vm2 | validacao/validacao-g7-pc3-vm2.txt | | |
| g7-pc4-vm1 | validacao/validacao-g7-pc4-vm1.txt | | |
| g7-pc4-vm2 | validacao/validacao-g7-pc4-vm2.txt | | |
