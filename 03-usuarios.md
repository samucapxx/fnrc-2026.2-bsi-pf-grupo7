# 03 — Usuários

Referência: [Roteiro 03](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/03-arquivos-e-automacao-de-usuarios.md).

Cada VM tem `administrador` e um usuário por integrante, iguais nas 8 VMs, com `/home/<usuário>` e shell `/bin/bash`.

| Integrante | Usuário |
|:--|:--|
| Leonardo Silva | leonardo.silva |
| Samuel Lima de Souza | samuel.souza |
| David Emiliano de Oliveira | david.oliveira |
| Maxwell Barbosa de Carvalho Santo | maxwell.carvalho |

## Comandos (em cada VM)

```bash
for u in leonardo.silva samuel.souza david.oliveira maxwell.carvalho; do
  sudo useradd -m -s /bin/bash "$u"
  sudo passwd "$u"
done

getent passwd leonardo.silva samuel.souza david.oliveira maxwell.carvalho
ls -l /home
```

O script [scripts/configurar-vm.sh](scripts/configurar-vm.sh) faz esta etapa junto com as demais.

## Evidências

Saída real das 8 VMs (`getent passwd` e `ls -l /home`). Os UIDs/GIDs são os mesmos em todas as VMs, porque os usuários foram criados na VM base, na mesma ordem. Resultado do `validacao-pf.sh`: usuário, diretório e shell corretos nas 8 (itens da seção 4 do script).

### g7-pc1-vm1

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 09:19 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc1-vm1](imagens/g7-pc1-vm1_usuarios.png)

### g7-pc1-vm2

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 10:35 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc1-vm2](imagens/g7-pc1-vm2_usuarios.png)

### g7-pc2-vm1

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 10:35 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc2-vm1](imagens/g7-pc2-vm1_usuarios.png)

### g7-pc2-vm2

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 10:35 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc2-vm2](imagens/g7-pc2-vm2_usuarios.png)

### g7-pc3-vm1

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 09:19 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc3-vm1](imagens/g7-pc3-vm1_usuarios.png)

### g7-pc3-vm2

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 10:35 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc3-vm2](imagens/g7-pc3-vm2_usuarios.png)

### g7-pc4-vm1

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 10:35 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc4-vm1](imagens/g7-pc4-vm1_usuarios.png)

### g7-pc4-vm2

```text
leonardo.silva:x:1001:1001::/home/leonardo.silva:/bin/bash
samuel.souza:x:1002:1002::/home/samuel.souza:/bin/bash
david.oliveira:x:1003:1003::/home/david.oliveira:/bin/bash
maxwell.carvalho:x:1004:1004::/home/maxwell.carvalho:/bin/bash
total 20
drwxr-x--- 4 administrador    administrador    4096 Dec  2 10:35 administrador
drwxr-x--- 2 david.oliveira   david.oliveira   4096 Nov 22 20:03 david.oliveira
drwxr-x--- 2 leonardo.silva   leonardo.silva   4096 Nov 22 20:02 leonardo.silva
drwxr-x--- 2 maxwell.carvalho maxwell.carvalho 4096 Nov 22 20:04 maxwell.carvalho
drwxr-x--- 2 samuel.souza     samuel.souza     4096 Nov 22 20:03 samuel.souza
```

![Usuários de g7-pc4-vm2](imagens/g7-pc4-vm2_usuarios.png)
