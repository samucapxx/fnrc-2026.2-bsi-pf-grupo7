# 05 — Hostname e /etc/hosts

Referência: [Roteiro 06](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/06-nomes-de-host-e-etc-hosts.md).

## Hostname

Em cada VM, o hostname configurado é o FQDN completo (exemplo para `g7-pc1-vm1`):

```bash
sudo hostnamectl set-hostname g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab
hostname
cat /etc/hostname
```

## /etc/hosts

Bloco comum às 8 VMs: [configs/hosts](configs/hosts).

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

A linha `127.0.1.1` deve apontar para a própria VM (exemplo para `g7-pc1-vm1`):

```
127.0.1.1    g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc1-vm1
```

```bash
sudo nano /etc/hosts
getent hosts g7-pc4-vm2
```

## Evidências

Saída real das 8 VMs. O hostname é o FQDN, a linha `127.0.1.1` aponta para a própria VM e `getent hosts` resolve os nomes a partir do `/etc/hosts`.

### g7-pc1-vm1

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc1-vm1

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
127.0.1.1       g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1 g7-pc1-vm1
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1 g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc1-vm1](imagens/g7-pc1-vm1_hosts.png)

![Resolução com getent hosts de g7-pc1-vm1](imagens/g7-pc1-vm1_getent.png)

### g7-pc1-vm2

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc1-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc1-vm2

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc1-vm2](imagens/g7-pc1-vm2_hosts.png)

![Resolução com getent hosts de g7-pc1-vm2](imagens/g7-pc1-vm2_getent.png)

### g7-pc2-vm1

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc2-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc2-vm1

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc2-vm1](imagens/g7-pc2-vm1_hosts.png)

![Resolução com getent hosts de g7-pc2-vm1](imagens/g7-pc2-vm1_getent.png)

### g7-pc2-vm2

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc2-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc2-vm2

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc2-vm2](imagens/g7-pc2-vm2_hosts.png)

![Resolução com getent hosts de g7-pc2-vm2](imagens/g7-pc2-vm2_getent.png)

### g7-pc3-vm1

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc3-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc3-vm1

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc3-vm1](imagens/g7-pc3-vm1_hosts.png)

![Resolução com getent hosts de g7-pc3-vm1](imagens/g7-pc3-vm1_getent.png)

### g7-pc3-vm2

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc3-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc3-vm2

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc3-vm2](imagens/g7-pc3-vm2_hosts.png)

![Resolução com getent hosts de g7-pc3-vm2](imagens/g7-pc3-vm2_getent.png)

### g7-pc4-vm1

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab
g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc4-vm1.grupo7.bsi-26-2.maceio.lab    g7-pc4-vm1

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc4-vm1](imagens/g7-pc4-vm1_hosts.png)

![Resolução com getent hosts de g7-pc4-vm1](imagens/g7-pc4-vm1_getent.png)

### g7-pc4-vm2

```text
$ hostname; cat /etc/hostname; grep ^127.0.1.1 /etc/hosts
g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab
g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab
127.0.1.1    g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab    g7-pc4-vm2

$ getent hosts g7-pc4-vm2 g7-pc1-vm1
127.0.1.1       g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2 g7-pc4-vm2
192.168.26.120  g7-pc4-vm2.grupo7.bsi-26-2.maceio.lab g7-pc4-vm2 g7-pc4-vm2
192.168.26.113  g7-pc1-vm1.grupo7.bsi-26-2.maceio.lab g7-pc1-vm1
```

![Hostname e /etc/hosts de g7-pc4-vm2](imagens/g7-pc4-vm2_hosts.png)

![Resolução com getent hosts de g7-pc4-vm2](imagens/g7-pc4-vm2_getent.png)
