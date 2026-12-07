# 05 — Hostname e /etc/hosts

Referência: [Roteiro 06](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/06-nomes-de-host-e-etc-hosts.md).

## 1. Hostname

Em cada VM, o hostname é o FQDN completo. Exemplo para a `g7-pc1-vm1`:

```bash
sudo hostnamectl set-hostname g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab
hostname
cat /etc/hostname
```

O `hostnamectl` grava o nome em `/etc/hostname` e já o aplica, sem precisar reiniciar. O `hostname` mostra o nome em uso e o `cat` confirma o que ficou gravado.

## 2. O arquivo /etc/hosts

Sem DNS, é o `/etc/hosts` que traduz nome em IP. Cada VM leva dois grupos de linhas.

**A linha da própria máquina.** O Ubuntu cria uma linha `127.0.1.1` com o nome antigo da VM. Ela precisa apontar para o nome novo, senão o sistema não resolve o próprio hostname. Exemplo para a `g7-pc1-vm1`:

```text
127.0.1.1    g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc1-vm1
```

**O bloco do grupo**, igual nas oito VMs ([configs/hosts](configs/hosts)), com IP, FQDN e apelido de cada máquina:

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

Edição e conferência:

```bash
sudo nano /etc/hosts
getent hosts g7-pc4-vm2
```

O `getent hosts` consulta o mesmo mecanismo que o `ping` e o `ssh` usam para resolver nomes, por isso é um bom teste: se ele devolve o IP, o resto funciona.

## 3. Evidências

**`g7-pc1-vm1`**

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc1-vm1](imagens/g7-pc1-vm1_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
127.0.1.1       g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1 g7-pc1-vm1
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1 g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc1-vm1](imagens/g7-pc1-vm1_getent.png)

As outras sete:

<details>
<summary>g7-pc1-vm2</summary>

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc1-vm2
```

![Hostname e /etc/hosts de g7-pc1-vm2](imagens/g7-pc1-vm2_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc1-vm2](imagens/g7-pc1-vm2_getent.png)

</details>

<details>
<summary>g7-pc2-vm1</summary>

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc2-vm1
```

![Hostname e /etc/hosts de g7-pc2-vm1](imagens/g7-pc2-vm1_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc2-vm1](imagens/g7-pc2-vm1_getent.png)

</details>

<details>
<summary>g7-pc2-vm2</summary>

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc2-vm2
```

![Hostname e /etc/hosts de g7-pc2-vm2](imagens/g7-pc2-vm2_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc2-vm2](imagens/g7-pc2-vm2_getent.png)

</details>

<details>
<summary>g7-pc3-vm1</summary>

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc3-vm1
```

![Hostname e /etc/hosts de g7-pc3-vm1](imagens/g7-pc3-vm1_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc3-vm1](imagens/g7-pc3-vm1_getent.png)

</details>

<details>
<summary>g7-pc3-vm2</summary>

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc3-vm2
```

![Hostname e /etc/hosts de g7-pc3-vm2](imagens/g7-pc3-vm2_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc3-vm2](imagens/g7-pc3-vm2_getent.png)

</details>

<details>
<summary>g7-pc4-vm1</summary>

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc4-vm1
```

![Hostname e /etc/hosts de g7-pc4-vm1](imagens/g7-pc4-vm1_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc4-vm1](imagens/g7-pc4-vm1_getent.png)

</details>

<details>
<summary>g7-pc4-vm2</summary>

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc4-vm2
```

![Hostname e /etc/hosts de g7-pc4-vm2](imagens/g7-pc4-vm2_hosts.png)

```text
$ getent hosts g7-pc4-vm2 g7-pc1-vm1
127.0.1.1       g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2 g7-pc4-vm2
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2 g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Resolução com getent hosts em g7-pc4-vm2](imagens/g7-pc4-vm2_getent.png)

</details>


Na saída do `getent hosts`, a VM que consulta a si mesma mostra também a linha `127.0.1.1`, porque o nome dela aparece nas duas entradas do arquivo.

## 4. Resultado

As oito VMs têm hostname igual ao FQDN planejado, a linha `127.0.1.1` correta e o bloco do grupo completo no `/etc/hosts`. Cada uma resolve as outras sete pelo apelido e pelo FQDN, o que o [06-testes.md](06-testes.md) confirma com `ping`.

---

[⬅️ Voltar para a rede e o Netplan](04-rede-netplan.md) • [Avançar para os testes ➡️](06-testes.md)
