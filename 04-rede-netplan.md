# 04 — Placa em Ponte e IP estático (Netplan)

Referência: [Roteiro 05](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/05-bridge-e-ip-estatico-netplan.md).

## 1. Por que mudar a rede da VM

O VirtualBox cria cada VM com a placa em **NAT**. Nesse modo a VM fica atrás de um roteador virtual, recebe um IP privado (`10.0.2.15`) e não é alcançada pelas outras máquinas da rede. Para que as oito VMs conversem, a placa passa para **Placa em Ponte (Bridge)**, que liga a interface virtual direto à placa física do computador, e o IP deixa de ser dado por DHCP e passa a ser **fixo**, configurado com o **Netplan**.

## 2. Placa em Ponte no VirtualBox

Com a VM desligada: **Configurações → Rede → Adaptador 1**:

- **Habilitar placa de rede:** marcado
- **Conectado a:** Placa em Ponte
- **Nome:** a placa de rede física do computador, a que está ligada ao cabo do laboratório
- **Cabo conectado:** marcado

<!-- Depois do teste no laboratório, salvar a captura em imagens/g7-pc1-vm1_virtualbox-bridge.png e tirar o comentário da linha abaixo:
![Placa em Ponte na g7-pc1-vm1](imagens/g7-pc1-vm1_virtualbox-bridge.png)
-->

> Nos ensaios feitos antes do laboratório, as oito VMs ficaram no mesmo computador, com o Adaptador 1 em **Rede Interna** (`g7-teste`), que faz o papel do switch. O Netplan e os IPs são os mesmos nos dois cenários; só o modo da placa muda.

## 3. Preparação: desligar a rede do cloud-init

O Netplan lê arquivos YAML em `/etc/netplan/`. No Ubuntu Server 22.04 o instalador cria ali o `50-cloud-init.yaml`, que é **gerado pelo cloud-init**. O cloud-init o reescreve a cada boot com `dhcp4: true`, e o IP fixo some depois de reiniciar a VM. Foi exatamente o que aconteceu em nossos primeiros testes.

Para o IP fixo sobreviver ao reinício, desativamos a configuração de rede do cloud-init:

```bash
ls /etc/netplan/
echo "network: {config: disabled}" | sudo tee /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
cat /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
```

O `tee` é usado porque o `sudo` não alcança um redirecionamento simples (`>`): quem abre o arquivo é o shell, sem privilégio. O script [scripts/configurar-vm.sh](scripts/configurar-vm.sh) já faz esse passo, e a VM base `ubuntu-base-v2.ova` já vem com ele.

## 4. Configuração do IP

A rede do grupo não tem gateway, então o arquivo não leva `routes` nem `nameservers`. Cada VM tem seu arquivo em [configs/netplan/](configs/netplan/):

| VM | IP/máscara | Arquivo |
|:--|:--|:--|
| `g7-pc1-vm1` | `192.168.26.113/28` | [g7-pc1-vm1.yaml](configs/netplan/g7-pc1-vm1.yaml) |
| `g7-pc1-vm2` | `192.168.26.114/28` | [g7-pc1-vm2.yaml](configs/netplan/g7-pc1-vm2.yaml) |
| `g7-pc2-vm1` | `192.168.26.115/28` | [g7-pc2-vm1.yaml](configs/netplan/g7-pc2-vm1.yaml) |
| `g7-pc2-vm2` | `192.168.26.116/28` | [g7-pc2-vm2.yaml](configs/netplan/g7-pc2-vm2.yaml) |
| `g7-pc3-vm1` | `192.168.26.117/28` | [g7-pc3-vm1.yaml](configs/netplan/g7-pc3-vm1.yaml) |
| `g7-pc3-vm2` | `192.168.26.118/28` | [g7-pc3-vm2.yaml](configs/netplan/g7-pc3-vm2.yaml) |
| `g7-pc4-vm1` | `192.168.26.119/28` | [g7-pc4-vm1.yaml](configs/netplan/g7-pc4-vm1.yaml) |
| `g7-pc4-vm2` | `192.168.26.120/28` | [g7-pc4-vm2.yaml](configs/netplan/g7-pc4-vm2.yaml) |

Modelo (`g7-pc1-vm1`):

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

Aplicação e conferência:

```bash
sudo nano /etc/netplan/50-cloud-init.yaml      # usar o nome do arquivo listado em /etc/netplan
sudo netplan apply
ip -4 addr show enp0s3      # deve mostrar o IP /28 da VM
ip route                    # deve mostrar 192.168.26.112/28 dev enp0s3
```

O arquivo fica com permissão `600` (só o dono lê), como o Netplan recomenda: versões recentes avisam quando ele está aberto demais.

## 5. Persistência após reiniciar

Depois de aplicar, reiniciamos as oito VMs a frio e conferimos se o IP continuava:

```bash
sudo reboot
# depois do boot:
ip -4 -br addr show enp0s3
```

Todas voltaram com o IP fixo, sem DHCP e sem intervenção.

## 6. Evidências

Saída do `ip`, da rota e do arquivo Netplan em cada VM (as capturas são do console da própria VM).

**`g7-pc1-vm1`**

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.113/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.113 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

As outras sete:

<details>
<summary>g7-pc1-vm2</summary>

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.114/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.114 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

</details>

<details>
<summary>g7-pc2-vm1</summary>

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.115/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.115 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

</details>

<details>
<summary>g7-pc2-vm2</summary>

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.116/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.116 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

</details>

<details>
<summary>g7-pc3-vm1</summary>

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.117/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.117 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

</details>

<details>
<summary>g7-pc3-vm2</summary>

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.118/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.118 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

</details>

<details>
<summary>g7-pc4-vm1</summary>

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.119/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.119 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

</details>

<details>
<summary>g7-pc4-vm2</summary>

```text
$ ip -4 -br addr show enp0s3; ip route
enp0s3           UP             192.168.26.120/28 
192.168.26.112/28 dev enp0s3 proto kernel scope link src 192.168.26.120 

$ sudo cat /etc/netplan/50-cloud-init.yaml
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

</details>


## 7. Resultado

As oito VMs têm IP fixo `/28` em `enp0s3`, rota apenas para `192.168.26.112/28` e o arquivo Netplan persistente depois do reinício.

---

[⬅️ Voltar para os usuários](03-usuarios.md) • [Avançar para hostname e hosts ➡️](05-hostname-e-hosts.md)
