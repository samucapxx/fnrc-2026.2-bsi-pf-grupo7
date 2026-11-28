# 04 — Placa em Ponte e IP estático (Netplan)

Referência: [Roteiro 05](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/05-bridge-e-ip-estatico-netplan.md).

## VirtualBox

Com a VM desligada: **Configurações → Rede → Adaptador 1 → Conectado a: Placa em Ponte**, selecionando a placa de rede física do PC.

![Placa em Ponte no PC1](imagens/pc1_virtualbox_bridge.png)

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

## Evidências

### g7-pc1-vm1

```text
(saída de ip -4 addr show enp0s3 e ip route)
```

![IP de g7-pc1-vm1](imagens/g7-pc1-vm1_ip_addr.png)

(repetir para as demais 7 VMs)
