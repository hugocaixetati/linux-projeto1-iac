#!/bin/bash

echo "Criando diretorios"

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "criando grupos de usuarios"

groupadd grp_adm
groupadd grp_ven
groupadd grp_sec

echo "criando usuarios"

useradd  carlos -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_adm
useradd  maria -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_adm
useradd  joao -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_adm

useradd  debora -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_ven
useradd  sebastiana -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_ven
useradd  roberto -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_ven

useradd  josefina -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_sec
useradd  amanda -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_sec
useradd  rogerio -m -s /bin/bash -p $(openssl passwd -6 Senha123) -G grp_sec

echo "especificando permissoes dos diretorios"

chown root:grp_adm /adm
chown root:grp_ven /ven
chown root:grp_sec /sec

chmod 770  /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "procedimento finalizado"


