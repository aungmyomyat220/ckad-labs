export HOME=/root LAB_ANY_CLUSTER=1
clear; echo "Waiting for the cluster..."
while [ ! -f /opt/ckad/lab.sh ] || ! kubectl get --raw /readyz >/dev/null 2>&1; do sleep 1; done
bash /opt/ckad/lab.sh l5-1 setup
bash /opt/ckad/lab.sh l5-2 setup
bash /opt/ckad/lab.sh l5-3 setup
echo; echo "Session is ready. Press START."
