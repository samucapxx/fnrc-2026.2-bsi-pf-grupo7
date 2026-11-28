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

### g7-pc1-vm1

```text
(saída de getent passwd ... e ls -l /home)
```

![Usuários em g7-pc1-vm1](imagens/g7-pc1-vm1_usuarios.png)

(repetir para as demais 7 VMs)
