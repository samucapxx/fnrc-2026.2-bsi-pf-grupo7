# 04 — Placa em Ponte e IP estático (Netplan)

Referência: [Roteiro 05](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/05-bridge-e-ip-estatico-netplan.md).

## VirtualBox

Com a VM desligada: **Configurações → Rede → Adaptador 1 → Conectado a: Placa em Ponte**, selecionando a placa de rede física do PC.

> A captura da tela de Rede do VirtualBox com **Placa em Ponte** será adicionada no laboratório. Nos testes em casa, o Adaptador 1 ficou em **Rede Interna** (`g7-teste`), que faz o papel do switch.

## Netplan

A rede do grupo não tem gateway: sem `routes` e sem `nameservers`. Os arquivos de cada VM estão em [configs/netplan/](configs/netplan/).

| VM | IP/máscara | Arquivo |
|:--|:--|:--|
| g7-pc1-vm1 | 192.168.26.113/28 | [g7-pc1-vm1.yaml](configs/netplan/g7-pc1-vm1.yaml) |
| g7-pc1-vm2 | 192.168.26.114/28 | [g7-pc1-vm2.yaml](configs/netplan/g7-pc1-vm2.yaml) |
| g7-pc2-vm1 | 192.168.26.115/28 | [g7-pc2-vm1.yaml](configs/netplan/g7-pc2-vm1.yaml) |
| g7-pc2-vm2 | 192.168.26.116/28 | [g7-pc2-vm2.yaml](configs/netplan/g7-pc2-vm2.yaml) |
| g7-pc3-vm1 | 192.168.26.117/28 | [g7-pc3-vm1.yaml](configs/netplan/g7-pc3-vm1.yaml) |
| g7-pc3-vm2 | 192.168.26.118/28 | [g7-pc3-vm2.yaml](configs/netplan/g7-pc3-vm2.yaml) |
| g7-pc4-vm1 | 192.168.26.119/28 | [g7-pc4-vm1.yaml](configs/netplan/g7-pc4-vm1.yaml) |
| g7-pc4-vm2 | 192.168.26.120/28 | [g7-pc4-vm2.yaml](configs/netplan/g7-pc4-vm2.yaml) |

Modelo (g7-pc1-vm1):

```yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.113/28
```

## Comandos

```bash
ls /etc/netplan/
sudo nano /etc/netplan/00-installer-config.yaml   # usar o nome listado
sudo netplan apply
ip -4 addr show enp0s3      # deve mostrar o IP /28 da VM
ip route                    # deve mostrar 192.168.26.112/28 dev enp0s3
```

## Persistência após reiniciar (cloud-init)

No Ubuntu Server 22.04 o arquivo do Netplan se chama `50-cloud-init.yaml` e é **gerado pelo cloud-init**. Sem um ajuste, o cloud-init o regenera (com `dhcp4: true`) no próximo boot, e o IP estático some depois de reiniciar a VM. Foi o que aconteceu nos testes antes da correção.

Para o Netplan persistir, desative a configuração de rede do cloud-init (o `configurar-vm.sh` já faz isso):

```bash
echo "network: {config: disabled}" | sudo tee /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
```

Confira reiniciando a VM; o IP estático deve continuar:

```bash
sudo reboot
# depois do boot:
ip -4 addr show enp0s3
grep -E "dhcp4|addresses" -A1 /etc/netplan/50-cloud-init.yaml
```

## Evidências

Saída real das 8 VMs: Netplan gravado (`/etc/netplan/50-cloud-init.yaml`), IP em `enp0s3` e rota da sub-rede. Todas as VMs mantiveram o IP estático depois de reiniciar (cloud-init desativado).

> **Observação:** os testes foram feitos em casa, com as 8 VMs na rede interna `g7-teste` do VirtualBox, que faz o papel do switch do laboratório. O arquivo do Netplan e os IPs são idênticos ao que vale com **Placa em Ponte** no laboratório; falta apenas repetir os testes lá.

### g7-pc1-vm1

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.113/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.113

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.113/28
```

![IP e Netplan de g7-pc1-vm1](imagens/g7-pc1-vm1_rede.png)

### g7-pc1-vm2

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.114/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.114

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.114/28
```

![IP e Netplan de g7-pc1-vm2](imagens/g7-pc1-vm2_rede.png)

### g7-pc2-vm1

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.115/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.115

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.115/28
```

![IP e Netplan de g7-pc2-vm1](imagens/g7-pc2-vm1_rede.png)

### g7-pc2-vm2

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.116/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.116

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.116/28
```

![IP e Netplan de g7-pc2-vm2](imagens/g7-pc2-vm2_rede.png)

### g7-pc3-vm1

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.117/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.117

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.117/28
```

![IP e Netplan de g7-pc3-vm1](imagens/g7-pc3-vm1_rede.png)

### g7-pc3-vm2

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.118/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.118

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.118/28
```

![IP e Netplan de g7-pc3-vm2](imagens/g7-pc3-vm2_rede.png)

### g7-pc4-vm1

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.119/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.119

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.119/28
```

![IP e Netplan de g7-pc4-vm1](imagens/g7-pc4-vm1_rede.png)

### g7-pc4-vm2

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.120/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.120

$ cat /etc/netplan/50-cloud-init.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.120/28
```

![IP e Netplan de g7-pc4-vm2](imagens/g7-pc4-vm2_rede.png)
