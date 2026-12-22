export HOME=/root LAB_ANY_CLUSTER=1
clear; echo "Waiting for the cluster..."
while [ ! -f /opt/ckad/lab.sh ] || ! kubectl get --raw /readyz >/dev/null 2>&1; do sleep 1; done
bash /opt/ckad/lab.sh l2-1 setup
bash /opt/ckad/lab.sh l2-2 setup
bash /opt/ckad/lab.sh l2-3 setup
echo; echo "Session is ready. Press START."
