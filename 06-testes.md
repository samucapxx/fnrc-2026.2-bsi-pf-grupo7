# 06 — Testes e validação

Referência: [Roteiro 04](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/04-ssh-e-diagnostico-de-rede.md).

## 1. Ping entre as VMs (IP, apelido e FQDN)

Cada VM faz ping nas outras 7. Exemplo a partir da `g7-pc1-vm1`:

```bash
ping -c 3 192.168.26.115
ping -c 3 g7-pc2-vm1
ping -c 3 g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab
```

Matriz de resultado (cada célula: `ping` por IP, por apelido e por FQDN, mais porta 22/TCP; `OK` só se os 4 passaram):

| origem \ destino | pc1-vm1 | pc1-vm2 | pc2-vm1 | pc2-vm2 | pc3-vm1 | pc3-vm2 | pc4-vm1 | pc4-vm2 |
|:--|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| g7-pc1-vm1 | — | OK | OK | OK | OK | OK | OK | OK |
| g7-pc1-vm2 | OK | — | OK | OK | OK | OK | OK | OK |
| g7-pc2-vm1 | OK | OK | — | OK | OK | OK | OK | OK |
| g7-pc2-vm2 | OK | OK | OK | — | OK | OK | OK | OK |
| g7-pc3-vm1 | OK | OK | OK | OK | — | OK | OK | OK |
| g7-pc3-vm2 | OK | OK | OK | OK | OK | — | OK | OK |
| g7-pc4-vm1 | OK | OK | OK | OK | OK | OK | — | OK |
| g7-pc4-vm2 | OK | OK | OK | OK | OK | OK | OK | — |

Resultado: **56 de 56 pares OK, 0 falhas**. Detalhe por origem em [validacao/matriz-conectividade.txt](validacao/matriz-conectividade.txt).

Exemplo de `ping` por FQDN (de `g7-pc1-vm1`):

```text

--- g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab ping statistics ---
3 packets transmitted, 3 received, 0% packet loss, time 2004ms
rtt min/avg/max/mdev = 1.293/1.536/1.898/0.260 ms
```

### Capturas de tela por origem

Uma captura do console de cada VM para cada destino, com `ping` por IP, apelido e FQDN (padrão `imagens/g7-pcX-vmY-para-g7-pcZ-vmW.png`).

#### Origem: g7-pc1-vm1

![Pings de g7-pc1-vm1 para g7-pc1-vm2](imagens/g7-pc1-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc1-vm1 para g7-pc2-vm1](imagens/g7-pc1-vm1-para-g7-pc2-vm1.png)

![Pings de g7-pc1-vm1 para g7-pc2-vm2](imagens/g7-pc1-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc1-vm1 para g7-pc3-vm1](imagens/g7-pc1-vm1-para-g7-pc3-vm1.png)

![Pings de g7-pc1-vm1 para g7-pc3-vm2](imagens/g7-pc1-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc1-vm1 para g7-pc4-vm1](imagens/g7-pc1-vm1-para-g7-pc4-vm1.png)

![Pings de g7-pc1-vm1 para g7-pc4-vm2](imagens/g7-pc1-vm1-para-g7-pc4-vm2.png)

#### Origem: g7-pc1-vm2

![Pings de g7-pc1-vm2 para g7-pc1-vm1](imagens/g7-pc1-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc2-vm1](imagens/g7-pc1-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc2-vm2](imagens/g7-pc1-vm2-para-g7-pc2-vm2.png)

![Pings de g7-pc1-vm2 para g7-pc3-vm1](imagens/g7-pc1-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc3-vm2](imagens/g7-pc1-vm2-para-g7-pc3-vm2.png)

![Pings de g7-pc1-vm2 para g7-pc4-vm1](imagens/g7-pc1-vm2-para-g7-pc4-vm1.png)

![Pings de g7-pc1-vm2 para g7-pc4-vm2](imagens/g7-pc1-vm2-para-g7-pc4-vm2.png)

#### Origem: g7-pc2-vm1

![Pings de g7-pc2-vm1 para g7-pc1-vm1](imagens/g7-pc2-vm1-para-g7-pc1-vm1.png)

![Pings de g7-pc2-vm1 para g7-pc1-vm2](imagens/g7-pc2-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc2-vm1 para g7-pc2-vm2](imagens/g7-pc2-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc2-vm1 para g7-pc3-vm1](imagens/g7-pc2-vm1-para-g7-pc3-vm1.png)

![Pings de g7-pc2-vm1 para g7-pc3-vm2](imagens/g7-pc2-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc2-vm1 para g7-pc4-vm1](imagens/g7-pc2-vm1-para-g7-pc4-vm1.png)

![Pings de g7-pc2-vm1 para g7-pc4-vm2](imagens/g7-pc2-vm1-para-g7-pc4-vm2.png)

#### Origem: g7-pc2-vm2

![Pings de g7-pc2-vm2 para g7-pc1-vm1](imagens/g7-pc2-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc1-vm2](imagens/g7-pc2-vm2-para-g7-pc1-vm2.png)

![Pings de g7-pc2-vm2 para g7-pc2-vm1](imagens/g7-pc2-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc3-vm1](imagens/g7-pc2-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc3-vm2](imagens/g7-pc2-vm2-para-g7-pc3-vm2.png)

![Pings de g7-pc2-vm2 para g7-pc4-vm1](imagens/g7-pc2-vm2-para-g7-pc4-vm1.png)

![Pings de g7-pc2-vm2 para g7-pc4-vm2](imagens/g7-pc2-vm2-para-g7-pc4-vm2.png)

#### Origem: g7-pc3-vm1

![Pings de g7-pc3-vm1 para g7-pc1-vm1](imagens/g7-pc3-vm1-para-g7-pc1-vm1.png)

![Pings de g7-pc3-vm1 para g7-pc1-vm2](imagens/g7-pc3-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc3-vm1 para g7-pc2-vm1](imagens/g7-pc3-vm1-para-g7-pc2-vm1.png)

![Pings de g7-pc3-vm1 para g7-pc2-vm2](imagens/g7-pc3-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc3-vm1 para g7-pc3-vm2](imagens/g7-pc3-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc3-vm1 para g7-pc4-vm1](imagens/g7-pc3-vm1-para-g7-pc4-vm1.png)

![Pings de g7-pc3-vm1 para g7-pc4-vm2](imagens/g7-pc3-vm1-para-g7-pc4-vm2.png)

#### Origem: g7-pc3-vm2

![Pings de g7-pc3-vm2 para g7-pc1-vm1](imagens/g7-pc3-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc1-vm2](imagens/g7-pc3-vm2-para-g7-pc1-vm2.png)

![Pings de g7-pc3-vm2 para g7-pc2-vm1](imagens/g7-pc3-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc2-vm2](imagens/g7-pc3-vm2-para-g7-pc2-vm2.png)

![Pings de g7-pc3-vm2 para g7-pc3-vm1](imagens/g7-pc3-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc4-vm1](imagens/g7-pc3-vm2-para-g7-pc4-vm1.png)

![Pings de g7-pc3-vm2 para g7-pc4-vm2](imagens/g7-pc3-vm2-para-g7-pc4-vm2.png)

#### Origem: g7-pc4-vm1

![Pings de g7-pc4-vm1 para g7-pc1-vm1](imagens/g7-pc4-vm1-para-g7-pc1-vm1.png)

![Pings de g7-pc4-vm1 para g7-pc1-vm2](imagens/g7-pc4-vm1-para-g7-pc1-vm2.png)

![Pings de g7-pc4-vm1 para g7-pc2-vm1](imagens/g7-pc4-vm1-para-g7-pc2-vm1.png)

![Pings de g7-pc4-vm1 para g7-pc2-vm2](imagens/g7-pc4-vm1-para-g7-pc2-vm2.png)

![Pings de g7-pc4-vm1 para g7-pc3-vm1](imagens/g7-pc4-vm1-para-g7-pc3-vm1.png)

![Pings de g7-pc4-vm1 para g7-pc3-vm2](imagens/g7-pc4-vm1-para-g7-pc3-vm2.png)

![Pings de g7-pc4-vm1 para g7-pc4-vm2](imagens/g7-pc4-vm1-para-g7-pc4-vm2.png)

#### Origem: g7-pc4-vm2

![Pings de g7-pc4-vm2 para g7-pc1-vm1](imagens/g7-pc4-vm2-para-g7-pc1-vm1.png)

![Pings de g7-pc4-vm2 para g7-pc1-vm2](imagens/g7-pc4-vm2-para-g7-pc1-vm2.png)

![Pings de g7-pc4-vm2 para g7-pc2-vm1](imagens/g7-pc4-vm2-para-g7-pc2-vm1.png)

![Pings de g7-pc4-vm2 para g7-pc2-vm2](imagens/g7-pc4-vm2-para-g7-pc2-vm2.png)

![Pings de g7-pc4-vm2 para g7-pc3-vm1](imagens/g7-pc4-vm2-para-g7-pc3-vm1.png)

![Pings de g7-pc4-vm2 para g7-pc3-vm2](imagens/g7-pc4-vm2-para-g7-pc3-vm2.png)

![Pings de g7-pc4-vm2 para g7-pc4-vm1](imagens/g7-pc4-vm2-para-g7-pc4-vm1.png)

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
| leonardo.silva | g7-pc1-vm1 | g7-pc3-vm2 | OK |
| samuel.souza | g7-pc2-vm1 | g7-pc4-vm2 | OK |
| david.oliveira | g7-pc3-vm1 | g7-pc1-vm2 | OK |
| maxwell.carvalho | g7-pc4-vm1 | g7-pc2-vm2 | OK |

Cada usuário abriu sessão SSH em uma VM de outro PC, e o destino registrou o IP da VM de origem. Os 4 usuários também fizeram login com sucesso nas 8 VMs (32 de 32 logins).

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

![SSH de leonardo.silva (g7-pc1-vm1 para g7-pc3-vm2)](imagens/g7-pc1-vm1_ssh_leonardo.silva.png)

![SSH de samuel.souza (g7-pc2-vm1 para g7-pc4-vm2)](imagens/g7-pc2-vm1_ssh_samuel.souza.png)

![SSH de david.oliveira (g7-pc3-vm1 para g7-pc1-vm2)](imagens/g7-pc3-vm1_ssh_david.oliveira.png)

![SSH de maxwell.carvalho (g7-pc4-vm1 para g7-pc2-vm2)](imagens/g7-pc4-vm1_ssh_maxwell.carvalho.png)

## 3. Resolução de nomes

```bash
getent hosts g7-pc4-vm2
```

Saída de `getent hosts` em cada VM: ver [05-hostname-e-hosts.md](05-hostname-e-hosts.md).

## 4. Script de validação

Em cada VM (o script já está configurado para o Grupo 7):

```bash
sudo bash validacao-pf.sh | tee validacao-$(hostname -s).txt
```

O resultado esperado é nenhum item com `FALHOU`. As saídas ficam em [validacao/](validacao/):

| VM | Arquivo | Passou | Falhou |
|:--|:--|:--:|:--:|
| g7-pc1-vm1 | [validacao/validacao-g7-pc1-vm1.txt](validacao/validacao-g7-pc1-vm1.txt) | 64 | 0 |
| g7-pc1-vm2 | [validacao/validacao-g7-pc1-vm2.txt](validacao/validacao-g7-pc1-vm2.txt) | 64 | 0 |
| g7-pc2-vm1 | [validacao/validacao-g7-pc2-vm1.txt](validacao/validacao-g7-pc2-vm1.txt) | 64 | 0 |
| g7-pc2-vm2 | [validacao/validacao-g7-pc2-vm2.txt](validacao/validacao-g7-pc2-vm2.txt) | 64 | 0 |
| g7-pc3-vm1 | [validacao/validacao-g7-pc3-vm1.txt](validacao/validacao-g7-pc3-vm1.txt) | 64 | 0 |
| g7-pc3-vm2 | [validacao/validacao-g7-pc3-vm2.txt](validacao/validacao-g7-pc3-vm2.txt) | 64 | 0 |
| g7-pc4-vm1 | [validacao/validacao-g7-pc4-vm1.txt](validacao/validacao-g7-pc4-vm1.txt) | 64 | 0 |
| g7-pc4-vm2 | [validacao/validacao-g7-pc4-vm2.txt](validacao/validacao-g7-pc4-vm2.txt) | 64 | 0 |

As 8 VMs terminaram com **0 falhas e 0 avisos (100%)**.

### Capturas da validação

Final da saída do `validacao-pf.sh` em cada VM (seção 6 e resumo):

![Validação de g7-pc1-vm1](imagens/g7-pc1-vm1_validacao.png)

![Validação de g7-pc1-vm2](imagens/g7-pc1-vm2_validacao.png)

![Validação de g7-pc2-vm1](imagens/g7-pc2-vm1_validacao.png)

![Validação de g7-pc2-vm2](imagens/g7-pc2-vm2_validacao.png)

![Validação de g7-pc3-vm1](imagens/g7-pc3-vm1_validacao.png)

![Validação de g7-pc3-vm2](imagens/g7-pc3-vm2_validacao.png)

![Validação de g7-pc4-vm1](imagens/g7-pc4-vm1_validacao.png)

![Validação de g7-pc4-vm2](imagens/g7-pc4-vm2_validacao.png)
