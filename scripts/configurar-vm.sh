#!/usr/bin/env bash
################################################################################
# Configura uma VM do Grupo 7: usuários, hostname, /etc/hosts e Netplan.
# Uso (na VM, com a placa já em Placa em Ponte):
#   sudo bash configurar-vm.sh <PC 1-4> <VM 1-2> [--sem-identidade] [--sem-aplicar]
#   --sem-identidade: não gera novo machine-id nem chaves SSH
#   --sem-aplicar:    grava o Netplan sem aplicar (vale no próximo boot)
# Exemplo (g7-pc1-vm1):
#   sudo bash configurar-vm.sh 1 1
################################################################################
set -euo pipefail

GRUPO=7
TURMA="bsi-26-2"
DOMINIO="grupo${GRUPO}.${TURMA}.maceio.lab"
BASE="192.168.26"
INICIO=$((16 * GRUPO))
IFACE="enp0s3"
USUARIOS=( "leonardo.silva" "samuel.souza" "david.oliveira" "maxwell.carvalho" )

[[ $EUID -eq 0 ]] || { echo "Execute com sudo."; exit 1; }
PC=${1:-}; VM=${2:-}
[[ "$PC" =~ ^[1-4]$ && "$VM" =~ ^[1-2]$ ]] || { echo "Uso: sudo bash $0 <PC 1-4> <VM 1-2>"; exit 1; }

K=$(( (PC - 1) * 2 + VM ))
IP="${BASE}.$((INICIO + K))"
NOME="g${GRUPO}-pc${PC}-vm${VM}"
FQDN="${NOME}.${DOMINIO}"
echo "VM: $NOME | IP: $IP/28 | FQDN: $FQDN"

echo "== 0. Identidade própria (machine-id e chaves SSH)"
# VMs importadas/clonadas da base herdam o mesmo machine-id e as mesmas chaves SSH.
# Use a opção "--sem-identidade" como 3º argumento para pular este passo.
OPCOES=" ${*:3} "
if [[ "$OPCOES" == *" --sem-identidade "* ]]; then
  echo "  pulado"
else
  rm -f /etc/machine-id /var/lib/dbus/machine-id
  systemd-machine-id-setup
  ln -sf /etc/machine-id /var/lib/dbus/machine-id
  rm -f /etc/ssh/ssh_host_*
  ssh-keygen -A
  systemctl restart ssh
  echo "  machine-id: $(cat /etc/machine-id)"
fi

echo "== 1. Usuários"
for u in "${USUARIOS[@]}"; do
  if id "$u" &>/dev/null; then
    echo "  $u já existe"
  else
    useradd -m -s /bin/bash "$u"
    echo "  Defina a senha de $u:"
    passwd "$u"
  fi
done

echo "== 2. Hostname"
hostnamectl set-hostname "$FQDN"

echo "== 3. /etc/hosts"
# Remove bloco antigo do grupo (se o script for executado de novo)
sed -i '/# Grupo 7 - bsi-26-2/,/^$/d' /etc/hosts
if grep -q '^127\.0\.1\.1' /etc/hosts; then
  sed -i "s/^127\.0\.1\.1.*/127.0.1.1    ${FQDN}    ${NOME}/" /etc/hosts
else
  echo "127.0.1.1    ${FQDN}    ${NOME}" >> /etc/hosts
fi
{
  echo
  echo "# Grupo 7 - bsi-26-2 - ${DOMINIO}"
  for pc in 1 2 3 4; do
    for vm in 1 2; do
      k=$(( (pc - 1) * 2 + vm )); n="g${GRUPO}-pc${pc}-vm${vm}"
      printf "%-15s %-42s %s\n" "${BASE}.$((INICIO + k))" "${n}.${DOMINIO}" "$n"
    done
  done
  echo
} >> /etc/hosts

echo "== 4. Netplan"
# O cloud-init regenera o 50-cloud-init.yaml (DHCP) a cada boot e sobrescreve o IP estático.
# Desativar a configuração de rede dele é o que faz o Netplan persistir após reiniciar.
if [[ -d /etc/cloud/cloud.cfg.d ]]; then
  echo "network: {config: disabled}" > /etc/cloud/cloud.cfg.d/99-disable-network-config.cfg
  echo "  cloud-init: configuração de rede desativada (o Netplan não será sobrescrito no boot)"
fi
ARQ=$(ls /etc/netplan/*.yaml | head -n1)
cp "$ARQ" "${ARQ}.bak"
cat > "$ARQ" <<YAML
network:
  version: 2
  renderer: networkd
  ethernets:
    ${IFACE}:
      dhcp4: false
      addresses:
        - ${IP}/28
YAML
chmod 600 "$ARQ"
if [[ "$OPCOES" == *" --sem-aplicar "* ]]; then
  netplan generate
  echo "  Arquivo: $ARQ gravado e validado (backup em ${ARQ}.bak). NÃO aplicado: vale no próximo boot, com a placa em Bridge."
else
  echo "  Arquivo: $ARQ (backup em ${ARQ}.bak). Aplicando..."
  netplan apply
  ip -4 addr show "$IFACE"
fi
echo "Pronto. Valide com: sudo bash validacao-pf.sh | tee validacao-\$(hostname -s).txt"
