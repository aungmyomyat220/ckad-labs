#!/usr/bin/env bash
# CKAD lab runner: prepares a lab in your practice cluster, checks your work and cleans up.
#   curl -fsSL <site>/labs/lab.sh | bash -s -- <lab> <setup|check|cleanup>
# Needs kubectl and a local cluster. Written for bash 3.2, the version macOS ships.
# Tasks, hints and solutions are in src/data/ckad-labs.ts; keep the ids and names in step.
set -u

ID=""; NS=""; PASS=0; FAIL=0
OWNER="aca-lab" # label on every namespace and volume a lab creates
WORK="${HOME:?}/ckad-labs"
WAIT="${LAB_WAIT:-40}s" # how long a check waits for Pods to become ready
if [ -t 1 ]; then R=$'\033[31m'; G=$'\033[32m'; Y=$'\033[33m'; B=$'\033[1m'; N=$'\033[0m'; else R=""; G=""; Y=""; B=""; N=""; fi

die() { printf '%s\n' "${R}$*${N}" >&2; exit 1; }
k() { kubectl -n "$NS" "$@"; }
apply() { k apply -f - >/dev/null || die "Setup failed. Fix the kubectl error above, then run setup again."; }

# ---------- check helpers ----------
ok() { PASS=$((PASS + 1)); printf '%s\n' "${G}✅ $1${N}"; }
no() { FAIL=$((FAIL + 1)); printf '%s\n' "${R}❌ $1${N}${2:+  ($2)}"; }
get() { k get "$1" -o jsonpath="$2" 2>/dev/null; }                  # get <resource> <jsonpath>
is() { if [ "$2" = "$3" ]; then ok "$1"; else no "$1" "found: ${2:-nothing}"; fi; } # is <text> <actual> <expected>
yes() { local t="$1"; shift; if "$@" >/dev/null 2>&1; then ok "$t"; else no "$t"; fi; }
not() { ! "$@"; }
has() { case " $1 " in *" $2 "*) return 0 ;; esac; return 1; }        # has "<list>" <word>
answers() { # answers <deployment> <url>: retried, because a changed Service needs a few seconds
  local i; for i in 1 2 3 4 5; do k exec "deploy/$1" -- curl -fsS -m 3 "$2" && return 0; sleep 2; done; return 1
}
settle() { k rollout status "deploy/$1" --timeout="${2:-$WAIT}" >/dev/null 2>&1; }
newest() { # newest Pod with this label that is not being deleted
  k get pods -l "$1" --sort-by=.metadata.creationTimestamp -o go-template='{{range .items}}{{if not .metadata.deletionTimestamp}}{{.metadata.name}}{{"\n"}}{{end}}{{end}}' 2>/dev/null | tail -1
}
endpoints() { # number of ready Pod addresses behind a Service
  k get endpointslices -l "kubernetes.io/service-name=$1" -o jsonpath='{range .items[*].endpoints[?(@.conditions.ready==true)]}{.addresses[0]}{"\n"}{end}' 2>/dev/null | sort -u | grep -c .
}

# ---------- 1. Application Design and Build ----------
setup_l1_1() { :; }
check_l1_1() {
  k wait --for=condition=complete job/import --timeout="$WAIT" >/dev/null 2>&1
  is "Job import uses busybox:1.37" "$(get job/import '{.spec.template.spec.containers[0].image}')" busybox:1.37
  is "Job import needs 3 completions" "$(get job/import '{.spec.completions}')" 3
  is "Job import runs 3 Pods in parallel" "$(get job/import '{.spec.parallelism}')" 3
  is "Job import has backoffLimit 2" "$(get job/import '{.spec.backoffLimit}')" 2
  is "Job import finished 3 times" "$(get job/import '{.status.succeeded}')" 3
  is "CronJob cleanup runs every 15 minutes" "$(get cronjob/cleanup '{.spec.schedule}')" "*/15 * * * *"
  is "CronJob cleanup never overlaps" "$(get cronjob/cleanup '{.spec.concurrencyPolicy}')" Forbid
  is "CronJob cleanup keeps 1 successful Job" "$(get cronjob/cleanup '{.spec.successfulJobsHistoryLimit}')" 1
  k wait --for=condition=complete job/cleanup-now --timeout="$WAIT" >/dev/null 2>&1
  is "Job cleanup-now was created from the CronJob" "$(get job/cleanup-now '{.metadata.ownerReferences[0].kind}/{.metadata.ownerReferences[0].name}')" CronJob/cleanup
  is "Job cleanup-now finished" "$(get job/cleanup-now '{.status.succeeded}')" 1
}

setup_l1_2() {
  apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: { name: app }
spec:
  replicas: 1
  selector: { matchLabels: { app: app } }
  template:
    metadata: { labels: { app: app } }
    spec:
      terminationGracePeriodSeconds: 1
      containers:
      - name: app
        image: busybox:1.37
        command: [sh, -c, 'while true; do echo "$(date) order received" >> /var/log/app/app.log; sleep 2; done']
        volumeMounts:
        - { name: logs, mountPath: /var/log/app }
      volumes:
      - name: logs
        emptyDir: {}
YAML
  settle app 120s
}
check_l1_2() {
  settle app; local all c="{.spec.template.spec.containers[?(@.name=='app')]"
  all="$(get deploy/app '{.spec.template.spec.containers[*].name} {.spec.template.spec.initContainers[?(@.restartPolicy=="Always")].name}')"
  yes "Container log-reader runs next to the app" has "$all" log-reader
  is "Container app still writes to the logs volume" "$(get deploy/app "$c.volumeMounts[0].name}")" logs
  is "The logs volume is still an emptyDir" "$(get deploy/app '{.spec.template.spec.volumes[?(@.name=="logs")].name}')" logs
  is "The new Pod is ready" "$(get deploy/app '{.status.updatedReplicas}/{.status.readyReplicas}')" 1/1
  local i=0; while [ $i -lt 10 ] && ! k logs "$(newest app=app)" -c log-reader --tail=5 2>/dev/null | grep -q "order received"; do i=$((i + 1)); sleep 1; done
  if [ $i -lt 10 ]; then ok "kubectl logs -c log-reader shows the app log"; else no "kubectl logs -c log-reader shows the app log"; fi
}

setup_l1_3() {
  kubectl apply -f - >/dev/null <<'YAML' || die "Could not create the PersistentVolume."
apiVersion: v1
kind: PersistentVolume
metadata: { name: lab-data-pv, labels: { aca-lab: l1-3 } }
spec:
  capacity: { storage: 1Gi }
  accessModes: [ReadWriteOnce]
  storageClassName: lab-manual
  hostPath: { path: /tmp/lab-data, type: DirectoryOrCreate }
YAML
  apply <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: { name: data }
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: lab-manual
  resources: { requests: { storage: 2Gi } }
---
apiVersion: v1
kind: Pod
metadata: { name: web, labels: { app: web } }
spec:
  containers:
  - name: nginx
    image: nginx:1.27
    volumeMounts:
    - { name: html, mountPath: /usr/share/nginx/html }
  volumes:
  - name: html
    persistentVolumeClaim: { claimName: data-claim }
YAML
}
check_l1_3() {
  k wait --for=condition=Ready pod/web --timeout="$WAIT" >/dev/null 2>&1
  is "PersistentVolume lab-data-pv is unchanged (1Gi)" "$(kubectl get pv lab-data-pv -o jsonpath='{.spec.capacity.storage}' 2>/dev/null)" 1Gi
  is "PVC data requests 1Gi" "$(get pvc/data '{.spec.resources.requests.storage}')" 1Gi
  is "PVC data is bound to lab-data-pv" "$(get pvc/data '{.status.phase} {.spec.volumeName}')" "Bound lab-data-pv"
  is "Pod web uses PVC data" "$(get pod/web '{.spec.volumes[?(@.persistentVolumeClaim)].persistentVolumeClaim.claimName}')" data
  yes "Pod web mounts it at /usr/share/nginx/html" has "$(get pod/web '{.spec.containers[0].volumeMounts[*].mountPath}')" /usr/share/nginx/html
  is "Pod web is running and ready" "$(get pod/web '{.status.phase} {.status.containerStatuses[0].ready}')" "Running true"
}

# ---------- 2. Application Deployment ----------
setup_l2_1() {
  apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: { name: web }
spec:
  replicas: 3
  selector: { matchLabels: { app: web } }
  template:
    metadata: { labels: { app: web } }
    spec:
      containers:
      - { name: nginx, image: "nginx:1.26" }
YAML
  settle web 120s || die "nginx:1.26 did not start. Check your internet connection and run setup again."
  k set image deploy/web nginx=nginx:1.27-broken >/dev/null
}
check_l2_1() {
  settle web
  is "Deployment web is back on nginx:1.26" "$(get deploy/web '{.spec.template.spec.containers[0].image}')" nginx:1.26
  is "Deployment web asks for 4 replicas" "$(get deploy/web '{.spec.replicas}')" 4
  is "All 4 Pods are updated and available" "$(get deploy/web '{.status.updatedReplicas}/{.status.availableReplicas}')" 4/4
  is "Strategy is RollingUpdate" "$(get deploy/web '{.spec.strategy.type}')" RollingUpdate
  is "maxSurge is 1" "$(get deploy/web '{.spec.strategy.rollingUpdate.maxSurge}')" 1
  is "maxUnavailable is 0" "$(get deploy/web '{.spec.strategy.rollingUpdate.maxUnavailable}')" 0
}

setup_l2_2() {
  apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: { name: web-stable }
spec:
  replicas: 4
  selector: { matchLabels: { app: web, track: stable } }
  template:
    metadata: { labels: { app: web, track: stable } }
    spec:
      containers:
      - { name: nginx, image: "nginx:1.26", ports: [{ containerPort: 80 }] }
---
apiVersion: v1
kind: Service
metadata: { name: web }
spec:
  selector: { app: web, track: stable }
  ports: [{ port: 80, targetPort: 80 }]
YAML
  settle web-stable 120s
}
check_l2_2() {
  settle web-canary; settle web-stable
  is "web-stable still runs nginx:1.26" "$(get deploy/web-stable '{.spec.template.spec.containers[0].image}')" nginx:1.26
  is "web-stable has 4 ready Pods" "$(get deploy/web-stable '{.status.readyReplicas}')" 4
  is "web-canary runs nginx:1.27" "$(get deploy/web-canary '{.spec.template.spec.containers[0].image}')" nginx:1.27
  is "web-canary has 1 ready Pod" "$(get deploy/web-canary '{.status.readyReplicas}')" 1
  is "Canary Pods have labels app=web, track=canary" "$(get deploy/web-canary '{.spec.template.metadata.labels.app},{.spec.template.metadata.labels.track}')" web,canary
  is "Service web sends traffic to all 5 Pods" "$(endpoints web)" 5
}

setup_l2_3() {
  local d="$WORK/l2-3"; mkdir -p "$d/base" || die "Could not create $d"
  cat > "$d/base/deployment.yaml" <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
      - name: nginx
        image: nginx:1.26
        ports:
        - containerPort: 80
YAML
  cat > "$d/base/service.yaml" <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: web
spec:
  selector:
    app: web
  ports:
  - port: 80
    targetPort: 80
YAML
  cat > "$d/base/kustomization.yaml" <<'YAML'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
- deployment.yaml
- service.yaml
YAML
  echo "Files are in $d/base"
}
check_l2_3() {
  local d="$WORK/l2-3"; settle staging-web
  yes "overlays/staging builds with kubectl kustomize" kubectl kustomize "$d/overlays/staging"
  yes "The base still uses nginx:1.26" grep -q "nginx:1.26" "$d/base/deployment.yaml"
  is "Deployment staging-web runs nginx:1.27" "$(get deploy/staging-web '{.spec.template.spec.containers[0].image}')" nginx:1.27
  is "Deployment staging-web has 3 ready Pods" "$(get deploy/staging-web '{.status.readyReplicas}')" 3
  is "Service staging-web reaches all 3 Pods" "$(endpoints staging-web)" 3
}

# ---------- 3. Application Observability and Maintenance ----------
setup_l3_1() { :; }
check_l3_1() {
  settle web; local p='{.spec.template.spec.containers[0].readinessProbe.httpGet'
  is "Deployment web uses nginx:1.27" "$(get deploy/web '{.spec.template.spec.containers[0].image}')" nginx:1.27
  is "3 replicas are ready" "$(get deploy/web '{.status.readyReplicas}')" 3
  is "Readiness probe calls path /" "$(get deploy/web "$p.path}")" /
  is "Readiness probe uses port 80" "$(get deploy/web "$p.port}")" 80
  is "Service web-svc is ClusterIP on port 80" "$(get svc/web-svc '{.spec.type} {.spec.ports[0].port}')" "ClusterIP 80"
  is "Service web-svc reaches all 3 Pods" "$(endpoints web-svc)" 3
  yes "http://web-svc answers inside the cluster" answers web http://web-svc
}

setup_l3_2() {
  mkdir -p "$WORK/l3-2" || die "Could not create $WORK/l3-2"
  apply <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata: { name: api-config }
data: { DB_HOST: db.internal }
---
apiVersion: apps/v1
kind: Deployment
metadata: { name: api }
spec:
  replicas: 1
  selector: { matchLabels: { app: api } }
  template:
    metadata: { labels: { app: api } }
    spec:
      terminationGracePeriodSeconds: 1
      containers:
      - name: api
        image: busybox:1.37
        command:
        - sh
        - -c
        - |
          if [ -z "$DB_HOST" ]; then echo "FATAL: DB_HOST is not set"; exit 1; fi
          echo "Connected to $DB_HOST, listening on 8080"
          mkdir -p /www && echo ok > /www/index.html
          exec httpd -f -p 8080 -h /www
        ports: [{ containerPort: 8080 }]
        livenessProbe:
          httpGet: { path: /, port: 80 }
          periodSeconds: 5
YAML
}
check_l3_2() {
  settle api; local c='{.spec.template.spec.containers[0]'
  yes "~/ckad-labs/l3-2/error.txt has the error line" grep -q "FATAL: DB_HOST is not set" "$WORK/l3-2/error.txt"
  is "DB_HOST comes from ConfigMap api-config" "$(get deploy/api "$c.env[?(@.name=='DB_HOST')].valueFrom.configMapKeyRef.name}$c.envFrom[*].configMapRef.name}")" api-config
  is "The liveness probe uses port 8080" "$(get deploy/api "$c.livenessProbe.httpGet.port}")" 8080
  is "Image is unchanged" "$(get deploy/api "$c.image}")" busybox:1.37
  is "The new Pod is available" "$(get deploy/api '{.status.updatedReplicas}/{.status.availableReplicas}')" 1/1
  yes "The app reads DB_HOST=db.internal" sh -c "kubectl -n $NS logs $(newest app=api) | grep -q 'Connected to db.internal'"
}

setup_l3_3() {
  local d="$WORK/l3-3"; mkdir -p "$d" || die "Could not create $d"
  cat > "$d/app.yaml" <<'YAML'
apiVersion: apps/v1beta1
kind: Deployment
metadata:
  name: old-web
  namespace: legacy
spec:
  replicas: 2
  template:
    metadata:
      labels:
        app: old-web
    spec:
      containers:
      - name: nginx
        image: nginx:1.27
---
apiVersion: batch/v1beta1
kind: CronJob
metadata:
  name: old-backup
  namespace: legacy
spec:
  schedule: "0 2 * * *"
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: OnFailure
          containers:
          - name: backup
            image: busybox:1.37
            command: ["echo", "backup done"]
YAML
  echo "The manifest is $d/app.yaml"
}
check_l3_3() {
  local f="$WORK/l3-3/app.yaml"; settle old-web
  yes "app.yaml has no v1beta1 API left" not grep -q "^apiVersion:.*v1beta1" "$f"
  yes "The cluster accepts app.yaml" kubectl apply --dry-run=server -f "$f"
  is "Deployment old-web has 2 ready Pods" "$(get deploy/old-web '{.status.readyReplicas}')" 2
  is "Deployment old-web selects app=old-web" "$(get deploy/old-web '{.spec.selector.matchLabels.app}')" old-web
  is "CronJob old-backup exists with its schedule" "$(get cronjob/old-backup '{.spec.schedule}')" "0 2 * * *"
}

# ---------- 4. Application Environment, Configuration and Security ----------
setup_l4_1() { :; }
check_l4_1() {
  k wait --for=condition=Ready pod/app --timeout="$WAIT" >/dev/null 2>&1
  is "ConfigMap app-config has COLOR and MODE" "$(get cm/app-config '{.data.COLOR},{.data.MODE}')" blue,prod
  is "Secret app-secret has password" "$(get secret/app-secret '{.data.password}')" UzNjcmV0UGFzcw==
  is "Pod app is ready" "$(get pod/app '{.status.containerStatuses[0].ready}')" true
  is "COLOR comes from the ConfigMap" "$(get pod/app '{.spec.containers[0].env[?(@.name=="COLOR")].valueFrom.configMapKeyRef.name}{.spec.containers[0].envFrom[*].configMapRef.name}')" app-config
  is "COLOR is blue inside the container" "$(k exec app -- printenv COLOR 2>/dev/null)" blue
  is "The Secret is mounted at /etc/secret" "$(k exec app -- cat /etc/secret/password 2>/dev/null)" S3cretPass
  is "The mount is readOnly" "$(get pod/app '{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/secret")].readOnly}')" true
}

setup_l4_2() {
  apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: { name: runner }
spec:
  replicas: 1
  selector: { matchLabels: { app: runner } }
  template:
    metadata: { labels: { app: runner } }
    spec:
      terminationGracePeriodSeconds: 1
      containers:
      - name: runner
        image: busybox:1.37
        command: [sleep, infinity]
YAML
  settle runner 120s
}
check_l4_2() {
  settle runner; local c='{.spec.template.spec.containers[0]' p; p="$(newest app=runner)"
  is "The new Pod is ready" "$(get deploy/runner '{.status.updatedReplicas}/{.status.readyReplicas}')" 1/1
  is "The process runs as user 1000, group 3000" "$(k exec "$p" -- id -u 2>/dev/null):$(k exec "$p" -- id -g 2>/dev/null)" 1000:3000
  is "Privilege escalation is off" "$(get deploy/runner "$c.securityContext.allowPrivilegeEscalation}")" false
  is "The root filesystem is read-only" "$(get deploy/runner "$c.securityContext.readOnlyRootFilesystem}")" true
  is "All capabilities are dropped" "$(get deploy/runner "$c.securityContext.capabilities.drop[*]}")" ALL
  is "Requests are 100m CPU and 64Mi memory" "$(get deploy/runner "$c.resources.requests.cpu} $c.resources.requests.memory}")" "100m 64Mi"
  is "Limits are 200m CPU and 128Mi memory" "$(get deploy/runner "$c.resources.limits.cpu} $c.resources.limits.memory}")" "200m 128Mi"
}

setup_l4_3() {
  apply <<'YAML'
apiVersion: v1
kind: ServiceAccount
metadata: { name: pod-viewer }
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: { name: pod-reader }
rules:
- { apiGroups: [""], resources: [pods], verbs: [get] }
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata: { name: pod-reader-binding }
subjects:
- { kind: ServiceAccount, name: default, namespace: rbac }
roleRef: { kind: Role, name: pod-reader, apiGroup: rbac.authorization.k8s.io }
---
apiVersion: apps/v1
kind: Deployment
metadata: { name: viewer }
spec:
  replicas: 1
  selector: { matchLabels: { app: viewer } }
  template:
    metadata: { labels: { app: viewer } }
    spec:
      containers:
      - { name: nginx, image: "nginx:1.27" }
YAML
  settle viewer 120s
}
can() { k auth can-i "$2" "$3" --as="system:serviceaccount:$NS:$1" 2>/dev/null; } # prints yes or no
check_l4_3() {
  settle viewer; local v
  for v in get list watch; do is "pod-viewer can $v pods" "$(can pod-viewer $v pods)" yes; done
  is "pod-viewer cannot delete pods" "$(can pod-viewer delete pods)" no
  is "pod-viewer cannot read secrets" "$(can pod-viewer get secrets)" no
  is "ServiceAccount default can no longer get pods" "$(can default get pods)" no
  is "Deployment viewer uses pod-viewer" "$(get deploy/viewer '{.spec.template.spec.serviceAccountName}')" pod-viewer
  is "Deployment viewer is ready" "$(get deploy/viewer '{.status.updatedReplicas}/{.status.readyReplicas}')" 1/1
}

# ---------- 5. Services and Networking ----------
setup_l5_1() {
  apply <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: { name: frontend }
spec:
  replicas: 2
  selector: { matchLabels: { app: frontend } }
  template:
    metadata: { labels: { app: frontend } }
    spec:
      containers:
      - { name: nginx, image: "nginx:1.27", ports: [{ containerPort: 80 }] }
---
apiVersion: v1
kind: Service
metadata: { name: frontend }
spec:
  selector: { app: front-end }
  ports: [{ port: 80, targetPort: 8080 }]
YAML
  settle frontend 120s
}
check_l5_1() {
  settle frontend
  is "Deployment frontend is unchanged" "$(get deploy/frontend '{.spec.template.metadata.labels.app} {.spec.template.spec.containers[0].ports[0].containerPort} {.status.readyReplicas}')" "frontend 80 2"
  is "Service frontend still listens on port 80" "$(get svc/frontend '{.spec.ports[0].port}')" 80
  is "Service frontend finds both Pods" "$(endpoints frontend)" 2
  yes "http://frontend answers inside the cluster" answers frontend http://frontend
}

setup_l5_2() {
  apply <<'YAML'
apiVersion: v1
kind: Pod
metadata: { name: api, labels: { app: api } }
spec:
  containers:
  - { name: nginx, image: "nginx:1.27", ports: [{ containerPort: 80 }] }
---
apiVersion: v1
kind: Service
metadata: { name: api }
spec:
  selector: { app: api }
  ports: [{ port: 80 }]
---
apiVersion: v1
kind: Pod
metadata: { name: frontend, labels: { role: frontend } }
spec:
  terminationGracePeriodSeconds: 1
  containers:
  - { name: client, image: "busybox:1.37", command: [sleep, infinity] }
---
apiVersion: v1
kind: Pod
metadata: { name: other, labels: { role: other } }
spec:
  terminationGracePeriodSeconds: 1
  containers:
  - { name: client, image: "busybox:1.37", command: [sleep, infinity] }
YAML
  k wait --for=condition=Ready pod --all --timeout=120s >/dev/null
  kubectl get ds -A -o name 2>/dev/null | grep -qE "calico|canal|cilium" ||
    printf '%s\n' "${Y}No Calico found, so this cluster may ignore NetworkPolicies. If your policy is right but Pod other is never blocked, do this lab on minikube: minikube start --cni=calico${N}"
}
fetch() { k exec "$1" -- wget -q -T 3 -O /dev/null http://api; }
check_l5_2() {
  local np=networkpolicy/api-allow-frontend
  is "NetworkPolicy api-allow-frontend selects app=api" "$(get $np '{.spec.podSelector.matchLabels.app}')" api
  yes "It controls Ingress" has "$(get $np '{.spec.policyTypes[*]}')" Ingress
  is "It allows TCP port 80 only" "$(get $np '{range .spec.ingress[*].ports[*]}{.protocol} {.port}{end}')" "TCP 80"
  yes "Pod frontend can reach the api" fetch frontend
  if fetch other >/dev/null 2>&1; then no "Pod other is blocked" "it still connects; NetworkPolicy also needs a CNI such as Calico"; else ok "Pod other is blocked"; fi
}

setup_l5_3() {
  local s
  for s in shop blog; do
    apply <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: { name: $s }
spec:
  replicas: 1
  selector: { matchLabels: { app: $s } }
  template:
    metadata: { labels: { app: $s } }
    spec:
      containers:
      - { name: nginx, image: "nginx:1.27", ports: [{ containerPort: 80 }] }
---
apiVersion: v1
kind: Service
metadata: { name: $s }
spec:
  selector: { app: $s }
  ports: [{ port: 80 }]
YAML
  done
  settle shop 120s; settle blog 60s
}
check_l5_3() {
  local s p
  is "Ingress site uses class nginx" "$(get ingress/site '{.spec.ingressClassName}')" nginx
  is "It has only host lab.example.com" "$(get ingress/site '{.spec.rules[*].host}' | tr ' ' '\n' | sort -u)" lab.example.com
  for s in shop blog; do
    p="{.spec.rules[*].http.paths[?(@.path=='/$s')]"
    is "/$s goes to Service $s, port 80" "$(get ingress/site "$p.backend.service.name}:$p.backend.service.port.number}")" "$s:80"
    is "/$s has pathType Prefix" "$(get ingress/site "$p.pathType}")" Prefix
  done
}

# ---------- runner ----------
LABS="l1-1 l1-2 l1-3 l2-1 l2-2 l2-3 l3-1 l3-2 l3-3 l4-1 l4-2 l4-3 l5-1 l5-2 l5-3"
namespace() {
  case "$1" in
    l1-1) echo batch ;; l1-2) echo logging ;; l1-3) echo storage ;;
    l2-1) echo rollout ;; l2-2) echo canary ;; l2-3) echo staging ;;
    l3-1) echo shop ;; l3-2) echo debug ;; l3-3) echo legacy ;;
    l4-1) echo config ;; l4-2) echo secure ;; l4-3) echo rbac ;;
    l5-1) echo web ;; l5-2) echo netpol ;; l5-3) echo ingress ;;
  esac
}

need_cluster() {
  command -v kubectl >/dev/null || die "kubectl is not installed. See the Labs page for the one-time setup."
  local ctx; ctx="$(kubectl config current-context 2>/dev/null)"
  case "$ctx" in
    minikube | kind-* | k3d-* | docker-desktop | rancher-desktop | orbstack | colima*) ;;
    *) [ "${LAB_ANY_CLUSTER:-}" = 1 ] || die "Your kubectl context is '${ctx:-not set}', which does not look like a local practice cluster. Nothing was changed.
Switch with: kubectl config use-context docker-desktop (or minikube)
If it is a practice cluster with another name, run: export LAB_ANY_CLUSTER=1" ;;
  esac
  kubectl get --raw /readyz >/dev/null 2>&1 || die "Cannot reach the cluster. Start Docker, then start your cluster (Docker Desktop: Kubernetes page; minikube: minikube start)."
}
owner() { kubectl get ns "$NS" --ignore-not-found -o jsonpath="{.metadata.name}:{.metadata.labels.$OWNER}" 2>/dev/null; }

# Removes only what this lab created: its labelled namespace and volumes, and its folder in ~/ckad-labs.
remove() {
  case "$(owner)" in
    "") ;;
    "$NS:$ID") echo "Removing the old lab (namespace $NS)..."; kubectl delete ns "$NS" --timeout=90s >/dev/null || die "Namespace $NS is still being deleted. Try again in a minute." ;;
    *) die "Namespace '$NS' already exists and was not created by this lab. Nothing was changed." ;;
  esac
  kubectl delete pv -l "$OWNER=$ID" --timeout=60s >/dev/null 2>&1
  if [ -d "$WORK/$ID" ]; then rm -r "${WORK:?}/${ID:?}"; fi
}

main() {
  ID="${1:-}"; local cmd="${2:-}"
  has "$LABS" "$ID" && [ -n "$ID" ] || die "Usage: bash -s -- <lab> <setup|check|cleanup>   Labs: $LABS"
  NS="$(namespace "$ID")"; local fn="${ID/-/_}"
  case "$cmd" in
    setup)
      need_cluster; remove
      echo "Preparing lab $ID. The first run downloads images, so it can take a minute..."
      kubectl create ns "$NS" >/dev/null || die "Could not create namespace $NS."
      kubectl label ns "$NS" "$OWNER=$ID" >/dev/null
      "setup_$fn"
      printf '%s\n' "${G}${B}Lab $ID is ready.${N} Work in namespace ${B}$NS${N}." ;;
    check)
      need_cluster
      [ "$(owner)" = "$NS:$ID" ] || die "Lab $ID is not set up in this cluster. Run its setup command first."
      echo "Checking lab $ID (this can take up to a minute)..."
      "check_$fn"
      echo
      if [ $FAIL -eq 0 ]; then printf '%s\n' "${G}${B}All $PASS checks passed 🎉${N} Go back to the app and press Mark as done."
      else printf '%s\n' "${B}$PASS of $((PASS + FAIL)) checks passed.${N} Fix the ❌ lines and run check again."; exit 1; fi ;;
    cleanup) need_cluster; remove; echo "Lab $ID is cleaned up." ;;
    *) die "Unknown step '$cmd'. Use setup, check or cleanup." ;;
  esac
}
main "$@"
