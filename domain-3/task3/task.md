
Work in namespace `legacy`.

1. The manifest `~/ckad-labs/l3-3/app.yaml` was written for an old cluster and no longer applies. Update it to API versions that this cluster supports.
2. Add any field that the new versions require. Keep the names, images, replicas and schedule.
3. Apply the manifest.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 3`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 3`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl api-resources | grep -E 'deployments|cronjobs'` က အခု သုံးလို့ရတဲ့ version ကို ပြပါတယ်။
- `apps/v1` Deployment မှာ `spec.selector` မပါမဖြစ် လိုပါတယ်။

</details>

<details><summary>✅ Solution</summary>

Error နဲ့ အခု version တွေကို ကြည့်ပါ။

```bash
kubectl apply --dry-run=server -f ~/ckad-labs/l3-3/app.yaml || true
kubectl api-resources | grep -E 'deployments|cronjobs'
```{{copy}}

`apps/v1` နဲ့ `batch/v1` ပြောင်းပြီး Deployment မှာ `selector` ထည့်ပါ။

```bash
cat > ~/ckad-labs/l3-3/app.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: old-web
  namespace: legacy
spec:
  replicas: 2
  selector:
    matchLabels:
      app: old-web
  template:
    metadata:
      labels:
        app: old-web
    spec:
      containers:
      - name: nginx
        image: nginx:1.27
---
apiVersion: batch/v1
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
kubectl apply -f ~/ckad-labs/l3-3/app.yaml
```{{copy}}

</details>
