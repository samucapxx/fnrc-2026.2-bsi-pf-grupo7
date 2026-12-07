# 02 — Criação das VMs

Em vez de instalar o Ubuntu 8 vezes, o grupo prepara **uma VM base** (`ubuntu-base`), reduz o tamanho dela, exporta um `.ova` e cria as 8 VMs por importação e clonagem vinculada.

Referências: [Roteiro 01](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/01-instalacao-ubuntu-server.md) (instalação) e [Roteiro 07](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/07-reduzir-e-clonar-vms.md) (VM base, limpeza, OVA e clones).

## 1. Especificação

| Item | Valor |
|:--|:--|
| Sistema | Ubuntu Server 22.04.5 LTS (`ubuntu-22.04.5-live-server-amd64.iso`) |
| CPU | 1 |
| RAM | 1536 MB para instalar; 512 MB depois da instalação e da primeira atualização |
| Disco | 32 GB, VDI, alocação dinâmica, particionamento LVM (`/` 29 GB, `/boot` 1 GB, swap 2 GB) |
| Rede na preparação | NAT |
| Usuário administrador | `administrador` |
| Pacote extra | OpenSSH Server |
| Nome da VM base | `ubuntu-base` |
| Nome das 8 VMs no VirtualBox | o hostname curto (ex.: `g7-pc1-vm1`) |

Pastas no PC: ISO e `.ova` em `C:\2026.2\BSI\VM\original`; VMs em `C:\2026.2\BSI\VM\<NomeDoAluno>`.

## 2. Distribuição entre os PCs

| PC | VM1 | VM2 | Responsável | Origem da VM1 | Origem da VM2 |
|:--:|:--|:--|:--|:--|:--|
| PC1 | g7-pc1-vm1 | g7-pc1-vm2 | Leonardo Silva | clone vinculado da `ubuntu-base` | clone vinculado da `ubuntu-base` |
| PC2 | g7-pc2-vm1 | g7-pc2-vm2 | Samuel Lima de Souza | importada do `.ova` | clone vinculado da VM1 |
| PC3 | g7-pc3-vm1 | g7-pc3-vm2 | David Emiliano de Oliveira | importada do `.ova` | clone vinculado da VM1 |
| PC4 | g7-pc4-vm1 | g7-pc4-vm2 | Maxwell Barbosa de Carvalho Santo | importada do `.ova` | clone vinculado da VM1 |

> Esta tabela assume que a `ubuntu-base` é preparada no **PC1**. Se for outro PC, troque as linhas correspondentes.

## 3. Fase A — preparar a VM base (um PC)

### 3.1 Instalação passo a passo

A VM base foi instalada no **PC1** a partir da ISO `ubuntu-22.04.5-live-server-amd64.iso`. O instalador foi usado com a rede em NAT; os valores abaixo são os usados no projeto. A VM chamou-se `g7-pc1-vm1` na instalação (o hostname definitivo é aplicado depois pelo `configurar-vm.sh`).

#### Criar a VM no VirtualBox

1. **Nome e ISO.** Nome `g7-pc1-vm1`, ISO do Ubuntu Server 22.04.5, tipo Linux / Ubuntu, "Proceed with Unattended Installation" **desmarcado**. O VirtualBox lista a versão como "Ubuntu 22.10 (Kinetic Kudu)", o que não interfere.

   ![Nome e ISO](imagens/instalacao-01-assistente-nome-iso.png)

2. **Hardware.** 1536 MB de RAM e 1 CPU (a RAM é reduzida para 512 MB no final), sem EFI.

   ![Hardware](imagens/instalacao-02-assistente-hardware.png)

3. **Disco.** Novo disco VDI de 32 GB, alocado dinamicamente.

   ![Disco virtual](imagens/instalacao-03-assistente-disco.png)

#### Instalar o Ubuntu Server

4. **Boot.** No GRUB, "Try or Install Ubuntu Server".

   ![GRUB](imagens/instalacao-04-boot-grub.png)

5. **Idioma e atualização do instalador.** Idioma Português; na tela de atualização do instalador, "Continue without updating".

   ![Idioma](imagens/instalacao-05-idioma.png)
   ![Atualização do instalador](imagens/instalacao-06-atualizacao-instalador.png)

6. **Teclado.** Portuguese (Brazil), variante Portuguese (Brazil).

   ![Teclado](imagens/instalacao-07-teclado.png)

7. **Tipo de instalação.** Ubuntu Server (não minimizado), sem drivers de terceiros.

   ![Tipo de instalação](imagens/instalacao-08-tipo-instalacao.png)

8. **Rede, proxy e mirror.** A interface `enp0s3` pegou `10.0.2.15/24` por DHCP (NAT). Proxy em branco e mirror padrão.

   ![Rede](imagens/instalacao-09-rede.png)
   ![Proxy](imagens/instalacao-10-proxy.png)
   ![Mirror](imagens/instalacao-11-mirror.png)

   > Se o instalador falhar nesta fase por causa da rede, desmarque **Virtual Cable Connected** no adaptador (Configurações → Rede), instale offline e reative o cabo depois do primeiro boot (passo 14). Foi o que funcionou no PC1.

#### Particionamento LVM (layout personalizado)

9. **Armazenamento.** "Custom storage layout".

   ![Armazenamento guiado](imagens/instalacao-12-armazenamento-guiado.png)

10. **Partição `/boot`.** Em *free space* → *Add GPT Partition*: 1G, ext4, montada em `/boot`.

    ![Menu da partição](imagens/instalacao-13-particao-boot-menu.png)
    ![Partição /boot](imagens/instalacao-14-particao-boot.png)
    ![Resumo](imagens/instalacao-15-particao-boot-resumo.png)

11. **Partição para o LVM.** O restante do disco (~31 GB) em outra partição GPT, deixada **não formatada**.

    ![Partição LVM](imagens/instalacao-16-particao-lvm.png)
    ![Partição livre](imagens/instalacao-17-particao-lvm-livre.png)

12. **Volume group.** *Create volume group (LVM)* com essa partição, nome `ubuntu-vg`, sem criptografia.

    ![Criar VG](imagens/instalacao-18-volume-group.png)
    ![VG criado](imagens/instalacao-19-volume-group-criado.png)

13. **Volumes lógicos.** No `ubuntu-vg` → *Criar volume lógico*:
    - `ubuntu-lv`: 29G, ext4, montado em `/`;
    - `swap-lv`: o restante (~1,996G), formato swap.

    ![Menu do LV](imagens/instalacao-20-volume-logico-menu.png)
    ![ubuntu-lv](imagens/instalacao-21-volume-logico-raiz.png)
    ![Resumo parcial](imagens/instalacao-22-volume-logico-resumo.png)
    ![swap-lv](imagens/instalacao-23-volume-logico-swap.png)

    Resultado final: `/` 29G (LVM), `/boot` 1G (partição) e swap ~2G (LVM). Confirme a ação destrutiva com *Continue*.

    ![Armazenamento final](imagens/instalacao-24-armazenamento-final.png)
    ![Confirmação](imagens/instalacao-25-confirmar-destrutivo.png)

#### Perfil, SSH e conclusão

14. **Perfil.** Nome `administrador`, servidor `g7-pc1-vm1`, usuário `administrador` e a senha do projeto (ver README).

    ![Perfil](imagens/instalacao-26-perfil.png)

15. **Ubuntu Pro.** "Skip Ubuntu Pro setup for now".

    ![Ubuntu Pro](imagens/instalacao-27-ubuntu-pro.png)

16. **SSH.** Marcar **Install OpenSSH server** (autenticação por senha habilitada). Não instalar snaps.

    ![SSH](imagens/instalacao-28-ssh.png)

17. **Fim da instalação.** Quando aparecer "Installation complete!", escolha *Reboot Now*. Ao pedir para remover a mídia, o `Failed unmounting /cdrom` é normal: aperte Enter.

    ![Instalação concluída](imagens/instalacao-29-instalacao-concluida.png)
    ![Remover mídia](imagens/instalacao-30-remover-midia.png)

18. **Cabo virtual.** Se a instalação foi feita offline, reative **Virtual Cable Connected** no adaptador 1 (NAT).

    ![Cabo virtual](imagens/instalacao-31-rede-cabo-virtual.png)

19. **Primeiro login.** O boot mostra "Wait for Network to be Configured" por um tempo quando não há cabo; é esperado. Entre como `administrador`.

    ![Login](imagens/instalacao-32-primeiro-boot-login.png)
    ![Senha](imagens/instalacao-33-login-senha.png)

#### Reduzir a memória e clonar

20. **RAM de 512 MB.** Com a VM desligada, Configurações → Sistema → Placa-Mãe: Base Memory **512 MB**.

    ![Memória 512 MB](imagens/instalacao-34-memoria-512mb.png)

21. **Clonar.** Clique direito na VM → *Clonar…* → clone completo (política de MAC: apenas placas NAT).

    ![Menu de clone](imagens/instalacao-35-menu-clonar.png)
    ![Assistente de clone](imagens/instalacao-36-assistente-clone.png)

### 3.2 O que a base já leva (igual nas 8 VMs)

```bash
sudo apt update
sudo apt upgrade -y
sudo apt install -y net-tools traceroute
```

![apt update e upgrade](imagens/preparacao-01-apt-update-upgrade.png)
![Instalação de net-tools e traceroute](imagens/preparacao-02-apt-install-net-tools.png)
![Kernel, disco e memória](imagens/preparacao-03-uname-df-free.png)

- `validacao/validacao-pf.sh` do **Grupo 7** (não o original, que é do Grupo 0), copiado para a pasta do `administrador`.
- `scripts/configurar-vm.sh`, na mesma pasta.
- Os 4 usuários dos integrantes, com a **mesma senha nas 8 VMs**:

```bash
for u in leonardo.silva samuel.souza david.oliveira maxwell.carvalho; do
  sudo useradd -m -s /bin/bash "$u"
  sudo passwd "$u"
done
getent passwd leonardo.silva samuel.souza david.oliveira maxwell.carvalho
```

Depois, reduza a RAM da VM para 512 MB (Roteiro 01, seção 5.1) e tire o snapshot `antes-da-limpeza`.

### 3.3 Limpeza (comandos um de cada vez, lendo a saída)

Anote o kernel em uso. **Ele nunca pode ser removido.**

```bash
uname -r
df -h /
```

```bash
sudo apt clean
sudo journalctl --vacuum-size=20M
sudo apt autoremove --purge
```

Opcional (maior ganho): firmware e snaps. Leia a lista do `apt` antes de confirmar. Ela não pode conter `linux-image-`/`linux-modules-` do kernel em uso.

```bash
sudo apt-mark manual linux-image-$(uname -r) linux-modules-$(uname -r)
sudo apt purge linux-generic linux-image-generic linux-headers-generic 'linux-firmware*'
sudo apt autoremove --purge
sudo reboot
```

```bash
uname -r        # deve ser o mesmo de antes
ip -c -4 a      # a rede deve continuar funcionando
sudo apt purge snapd fwupd
sudo apt autoremove --purge
df -h /
```

Se a VM não subir ou ficar sem rede, restaure o snapshot `antes-da-limpeza` e pule a parte opcional.

### 3.4 Zerar o espaço livre e desligar

1. Com a VM desligada, apague o snapshot `antes-da-limpeza` (*Máquina → Ferramentas → Snapshots → Excluir*) e ligue de novo.
2. Confira **32 GB livres** no `C:` do Windows (o `.vdi` cresce durante o `dd`).

```bash
sudo rm -f /root/.bash_history /home/*/.bash_history
sudo apt clean
sudo dd if=/dev/zero of=/zero bs=1M status=progress
sudo rm /zero
df -h /boot
```

O `dd` termina com `No space left on device`, o que é esperado. Se o `/boot` aparecer em partição própria:

```bash
sudo dd if=/dev/zero of=/boot/zero bs=1M status=progress
sudo rm /boot/zero
```

No mesmo terminal, nesta ordem:

```bash
history -c
unset HISTFILE
sudo poweroff
```

### 3.5 Compactar o disco (PowerShell, no Windows)

Faça backup da VM antes. Confira que não restou nenhum snapshot.

```powershell
cd 'C:\Program Files\Oracle\VirtualBox'
.\VBoxManage.exe modifymedium disk "C:\2026.2\BSI\VM\<NomeDoAluno>\ubuntu-base\ubuntu-base.vdi" --compact
```

Depois, tire o snapshot `base-limpa`.

### 3.6 Exportar o OVA

1. *Arquivo → Exportar Appliance*, selecione `ubuntu-base`.
2. Formato **OVF 2.0**, arquivo `C:\2026.2\BSI\VM\original\ubuntu-base-v2.ova`.
3. **Política de endereço MAC:** *Remover todos os endereços MAC das placas de rede*.
4. Gere o hash:

```powershell
Get-FileHash 'C:\2026.2\BSI\VM\original\ubuntu-base-v2.ova' -Algorithm SHA256
```

| Item | Valor |
|:--|:--|
| Arquivo | `ubuntu-base-v2.ova` |
| Tamanho do `.ova` | 0,84 GB |
| SHA-256 | `2F74182A7C462FF074DB60AEF2914FB057BAD55F71ABDD46E648E9C7E1BBD561` |
| Formato / RAM / MAC | OVF 2.0, 1 CPU, 512 MB, sem endereços MAC |

> **Use o `v2`.** O primeiro `.ova` (`ubuntu-base.ova`) tinha um script de configuração que não desativava a configuração de rede do cloud-init. Com ele, o IP estático gravado no Netplan era sobrescrito por DHCP no primeiro reinício. O `v2` já traz o script corrigido e o arquivo `/etc/cloud/cloud.cfg.d/99-disable-network-config.cfg`. Se alguém já importou o `ubuntu-base.ova`, basta copiar para a VM o `configurar-vm.sh` atualizado deste repositório e executá-lo de novo com `--sem-identidade`.

## 4. Fase B — criar as 8 VMs

### 4.1 No PC da base

Crie **as duas** VMs do PC como clones vinculados da `ubuntu-base` (botão direito → **Clonar**):
- nomes `g7-pc1-vm1` e `g7-pc1-vm2`;
- **Política de MAC:** *Gerar novos endereços MAC para todas as placas*;
- **Tipo de clone:** *Clone vinculado*.

A `ubuntu-base` fica desligada e **não pode ser apagada nem movida** enquanto houver clones.

### 4.2 Nos outros 3 PCs

1. Copie o `ubuntu-base-v2.ova` para `C:\2026.2\BSI\VM\original` e confira o SHA-256 (deve ser igual ao da tabela acima).
2. *Arquivo → Importar Appliance*, **Pasta base da máquina** `C:\2026.2\BSI\VM\<NomeDoAluno>`, **MAC novo** para todas as placas, e nome `g7-pcY-vm1`.
3. Clone vinculado da VM importada, com nome `g7-pcY-vm2` e MAC novo.

## 5. Fase C — identidade e rede de cada VM

Em cada uma das 8 VMs, ainda em NAT, ligue e anote que ela inicia. Depois:

1. Desligue e troque o Adaptador 1 para **Placa em Ponte** (ver [04-rede-netplan.md](04-rede-netplan.md)).
2. Ligue e rode o script, que gera `machine-id` e chaves SSH novos, cria os usuários que faltarem, define hostname e `/etc/hosts` e grava o Netplan (sobrescrevendo o arquivo inteiro, o que elimina as linhas `match: macaddress` herdadas):

```bash
sudo bash configurar-vm.sh <PC> <VM>      # ex.: sudo bash configurar-vm.sh 1 1
```

3. Reinicie e rode a validação (ver [06-testes.md](06-testes.md)).

> **Configuração fora do laboratório:** o PC1 foi preparado em casa, sem acesso ao switch. Lá o script foi executado com `--sem-aplicar` (grava o Netplan sem aplicar, para não perder o SSH em NAT). No laboratório basta trocar o Adaptador 1 para **Placa em Ponte** e ligar a VM: o IP estático passa a valer no boot. Em seguida, rode a validação.

> **RAM:** a base foi reduzida para **512 MB** antes do snapshot `base-limpa`, então as clones e as VMs importadas já nascem com 512 MB.

## 6. Checklist

- [ ] `ubuntu-base` instalada, atualizada e com pacotes, scripts e usuários
- [ ] Snapshot `antes-da-limpeza` criado e depois apagado
- [ ] Limpeza feita, kernel em uso conferido e rede testada
- [ ] `dd` de zeros na raiz (e no `/boot`, se separado) e histórico apagado
- [ ] `VBoxManage ... --compact` e snapshot `base-limpa`
- [ ] `ubuntu-base-v2.ova` exportado (MAC removido) e SHA-256 registrado
- [ ] PC1: `g7-pc1-vm1` e `g7-pc1-vm2` (clones da base)
- [ ] PC2, PC3, PC4: VM1 importada (MAC novo) e VM2 clone vinculado
- [ ] 8 VMs com `configurar-vm.sh` executado e Bridge ativa

## 7. Evidências

Para cada etapa: comando executado, saída e captura de tela.

### Tamanho depois da limpeza

Sistema de arquivos da VM base já limpa (kernel `5.15.0-204-generic`) e tamanho do disco virtual depois do `--compact`:

```text
$ df -h /
Filesystem                         Size  Used Avail Use% Mounted on
/dev/mapper/ubuntu--vg-ubuntu--lv   29G  2.3G   25G   9% /
```

O arquivo `ubuntu-base.vdi` ocupa cerca de **2,7 GB** no Windows, embora o disco virtual tenha 32 GB, porque a alocação é dinâmica e o espaço livre foi zerado antes de compactar.

<!-- Adicionar a captura em imagens/ubuntu-base_df.png e tirar o comentário:
![Espaço em disco da VM base depois da limpeza](imagens/ubuntu-base_df.png)
-->

### Exportação e hash do OVA

```text
Algorithm : SHA256
Hash      : 2F74182A7C462FF074DB60AEF2914FB057BAD55F71ABDD46E648E9C7E1BBD561
Path      : C:\2026.2\BSI\VM\original\ubuntu-base-v2.ova
```

<!-- Adicionar a captura em imagens/ubuntu-base_export_ova.png e tirar o comentário:
![Exportação do OVA](imagens/ubuntu-base_export_ova.png)
-->

### Registro das 8 VMs

Console de cada VM depois de configurada. O `hostnamectl` mostra o nome completo, o `Machine ID` (diferente em cada VM, porque o script gera um novo) e o sistema; abaixo dele, o IP fixo de `enp0s3`.

| Computador | VM 1 | VM 2 |
|:--|:--|:--|
| PC1 | ![g7-pc1-vm1](imagens/g7-pc1-vm1.png) | ![g7-pc1-vm2](imagens/g7-pc1-vm2.png) |
| PC2 | ![g7-pc2-vm1](imagens/g7-pc2-vm1.png) | ![g7-pc2-vm2](imagens/g7-pc2-vm2.png) |
| PC3 | ![g7-pc3-vm1](imagens/g7-pc3-vm1.png) | ![g7-pc3-vm2](imagens/g7-pc3-vm2.png) |
| PC4 | ![g7-pc4-vm1](imagens/g7-pc4-vm1.png) | ![g7-pc4-vm2](imagens/g7-pc4-vm2.png) |

<!-- Adicionar a captura da janela do VirtualBox com as VMs do PC e tirar o comentário:
![VMs do PC1 no VirtualBox](imagens/pc1_virtualbox_vms.png)
-->

## 8. Próxima etapa

Com as oito VMs criadas e com identidade própria, criamos e verificamos as contas dos integrantes: [03-usuarios.md](03-usuarios.md).

---

[⬅️ Voltar ao planejamento](01-planejamento.md) • [Avançar para os usuários ➡️](03-usuarios.md)
