# 03 — Criação dos usuários

Referência: [Roteiro 03](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/03-arquivos-e-automacao-de-usuarios.md).

## 1. Padronização

Nas oito VMs existem a conta `administrador` e uma conta para cada integrante. Todas seguem o formato `nome.sobrenome`, têm diretório pessoal em `/home/<usuário>` e usam o shell `/bin/bash`. A mesma senha vale nas oito VMs, para que qualquer integrante consiga entrar por SSH em qualquer máquina do grupo. A senha padrão do grupo é `adminifal`, a mesma da conta `administrador`.

| Integrante | Usuário | Diretório pessoal | Shell | Senha |
|:--|:--|:--|:--|:--|
| Administrador | `administrador` | `/home/administrador` | `/bin/bash` | `adminifal` |
| Leonardo Silva | `leonardo.silva` | `/home/leonardo.silva` | `/bin/bash` | `adminifal` |
| Samuel Lima de Souza | `samuel.souza` | `/home/samuel.souza` | `/bin/bash` | `adminifal` |
| David Emiliano de Oliveira | `david.oliveira` | `/home/david.oliveira` | `/bin/bash` | `adminifal` |
| Maxwell Barbosa de Carvalho Santo | `maxwell.carvalho` | `/home/maxwell.carvalho` | `/bin/bash` | `adminifal` |

## 2. Criação em lote

Em vez de repetir o mesmo comando quatro vezes por VM, usamos um laço `for`. O `useradd -m -s /bin/bash` cria o usuário com o diretório pessoal (`-m`) e o shell definido (`-s`); o `passwd` em seguida pede a senha da conta. Em cada conta digitamos a senha padrão do grupo (`adminifal`), duas vezes: a senha e a confirmação.

```bash
for u in leonardo.silva samuel.souza david.oliveira maxwell.carvalho; do
  sudo useradd -m -s /bin/bash "$u"
  sudo passwd "$u"
done
```

Os usuários foram criados uma única vez, na VM base `ubuntu-base`, antes de ela ser exportada e clonada (ver [02-criacao-das-vms.md](02-criacao-das-vms.md)). Por isso as oito VMs já nascem com as quatro contas, com os mesmos UIDs (1001 a 1004). Se alguma conta faltar, o script [scripts/configurar-vm.sh](scripts/configurar-vm.sh) cria só as que não existem.

## 3. Verificação das contas e dos diretórios

Para conferir que as contas foram gravadas em `/etc/passwd` e que os diretórios pessoais existem com o dono certo, usamos:

```bash
getent passwd leonardo.silva samuel.souza david.oliveira maxwell.carvalho
ls -l /home
```

**Evidência: `g7-pc1-vm1`**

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

![Usuários em g7-pc1-vm1](imagens/g7-pc1-vm1_usuarios.png)

As demais VMs devolvem o mesmo resultado:

<details>
<summary>g7-pc1-vm2</summary>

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

![Usuários em g7-pc1-vm2](imagens/g7-pc1-vm2_usuarios.png)

</details>

<details>
<summary>g7-pc2-vm1</summary>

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

![Usuários em g7-pc2-vm1](imagens/g7-pc2-vm1_usuarios.png)

</details>

<details>
<summary>g7-pc2-vm2</summary>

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

![Usuários em g7-pc2-vm2](imagens/g7-pc2-vm2_usuarios.png)

</details>

<details>
<summary>g7-pc3-vm1</summary>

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

![Usuários em g7-pc3-vm1](imagens/g7-pc3-vm1_usuarios.png)

</details>

<details>
<summary>g7-pc3-vm2</summary>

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

![Usuários em g7-pc3-vm2](imagens/g7-pc3-vm2_usuarios.png)

</details>

<details>
<summary>g7-pc4-vm1</summary>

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

![Usuários em g7-pc4-vm1](imagens/g7-pc4-vm1_usuarios.png)

</details>

<details>
<summary>g7-pc4-vm2</summary>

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

![Usuários em g7-pc4-vm2](imagens/g7-pc4-vm2_usuarios.png)

</details>


## 4. Teste de login de cada usuário

Criar a conta não prova que a senha funciona. Na `g7-pc1-vm1`, abrimos uma sessão SSH para ela mesma com cada usuário, executando `whoami` (quem sou eu) e `pwd` (em que diretório caí). Cada conta entrou com sucesso e caiu no próprio `/home/<usuário>`.

```bash
ssh <usuário>@localhost 'whoami; pwd'
```

![Login de cada usuário em g7-pc1-vm1](imagens/g7-pc1-vm1_login.png)

Os logins entre VMs de PCs diferentes estão em [06-testes.md](06-testes.md), seção 3.

## 5. Resultado

As quatro contas existem nas oito VMs, com diretório pessoal e shell `/bin/bash`, e todas autenticam. O script de validação confirma o mesmo: usuário, diretório e shell aprovados em cada conta, nas oito VMs.

---

[⬅️ Voltar para a criação das VMs](02-criacao-das-vms.md) • [Avançar para a rede e o Netplan ➡️](04-rede-netplan.md)
