#!/bin/bash
LAB=${LAB:-/root/lab}
set -u
mkdir -p "$LAB/out" "$LAB/answers"
export DEBIAN_FRONTEND=noninteractive
{
  apt-get update -q
  apt-get install -y -q munge slurm-wlm slurmdbd mariadb-server
} >/var/log/skills-lab-install.log 2>&1 || { echo "Package install failed; see /var/log/skills-lab-install.log"; touch /tmp/skills-lab-ready; exit 1; }
H=$(hostname -s)
grep -q " $H\$" /etc/hosts || echo "127.0.0.1 $H" >> /etc/hosts
CPUS=$(nproc); MEM=$(( $(free -m | awk '/^Mem:/{print $2}') - 200 ))
[ -s /etc/munge/munge.key ] || /usr/sbin/mungekey -c -f >/dev/null 2>&1 || dd if=/dev/urandom of=/etc/munge/munge.key bs=1 count=1024 2>/dev/null
chown munge:munge /etc/munge/munge.key; chmod 400 /etc/munge/munge.key
systemctl enable --now munge >/dev/null 2>&1
systemctl enable --now mariadb >/dev/null 2>&1
# Throwaway, local-only database account for the disposable lab machine.
mysql -e "CREATE DATABASE IF NOT EXISTS slurm_acct_db; CREATE USER IF NOT EXISTS 'slurm'@'localhost' IDENTIFIED BY 'lab-only-not-a-secret'; GRANT ALL ON slurm_acct_db.* TO 'slurm'@'localhost'; FLUSH PRIVILEGES;"
mkdir -p /etc/slurm /var/spool/slurmctld /var/spool/slurmd /var/log/slurm
cat > /etc/slurm/slurmdbd.conf <<EOF
DbdHost=localhost
SlurmUser=root
StorageType=accounting_storage/mysql
StorageHost=localhost
StorageUser=slurm
StoragePass=lab-only-not-a-secret
StorageLoc=slurm_acct_db
LogFile=/var/log/slurm/slurmdbd.log
PidFile=/run/slurmdbd.pid
EOF
chmod 600 /etc/slurm/slurmdbd.conf
cat > /etc/slurm/slurm.conf <<EOF
ClusterName=lab
SlurmctldHost=$H
SlurmUser=root
StateSaveLocation=/var/spool/slurmctld
SlurmdSpoolDir=/var/spool/slurmd
SlurmctldLogFile=/var/log/slurm/slurmctld.log
SlurmdLogFile=/var/log/slurm/slurmd.log
ProctrackType=proctrack/linuxproc
TaskPlugin=task/none
SelectType=select/cons_tres
SelectTypeParameters=CR_Core
SchedulerType=sched/backfill
AccountingStorageType=accounting_storage/slurmdbd
AccountingStorageHost=localhost
JobAcctGatherType=jobacct_gather/linux
NodeName=$H CPUs=$CPUS RealMemory=$MEM State=UNKNOWN
PartitionName=main Nodes=$H Default=YES MaxTime=INFINITE State=UP
EOF
systemctl restart slurmdbd >/dev/null 2>&1; sleep 3
systemctl restart slurmctld >/dev/null 2>&1; systemctl restart slurmd >/dev/null 2>&1
for _ in $(seq 1 30); do sinfo -h 2>/dev/null | grep -qE 'idle|mix' && break; sleep 2; done
cat > "$LAB/mixed.sbatch" <<'EOF'
#!/bin/bash
#SBATCH --job-name=lab-mixed
#SBATCH --array=1-4
#SBATCH --output=/root/lab/out/mixed_%a.log
[ "$SLURM_ARRAY_TASK_ID" -eq 3 ] && { echo "synthetic failure"; exit 1; }
echo "task $SLURM_ARRAY_TASK_ID ok"
EOF
cat > "$LAB/array.sbatch" <<'EOF'
#!/bin/bash
#SBATCH --job-name=lab-squares
#SBATCH --array=      # TODO: run tasks 1 to 6
#SBATCH --output=/root/lab/out/squares_%a.log
echo $(( SLURM_ARRAY_TASK_ID * SLURM_ARRAY_TASK_ID )) > /root/lab/out/task_${SLURM_ARRAY_TASK_ID}.txt
EOF
touch /tmp/skills-lab-ready
