
Work in namespace `config`.

1. Create a ConfigMap named `app-config` with `COLOR=blue` and `MODE=prod`.
2. Create a Secret named `app-secret` with key `password` and value `S3cretPass`.
3. Create a Pod named `app` with image `nginx:1.27`. It gets the environment variable `COLOR` from the ConfigMap, and the Secret is mounted read-only at `/etc/secret`.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 1`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 1`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl create configmap` နဲ့ `kubectl create secret generic` မှာ `--from-literal` သုံးပါ။
- Pod YAML ကို `kubectl run app --image=nginx:1.27 --dry-run=client -o yaml` နဲ့ ထုတ်ပါ။

</details>

<details><summary>✅ Solution</summary>

ConfigMap နဲ့ Secret ကို command နဲ့ တိုက်ရိုက် ဆောက်ပါ။

```bash
kubectl create configmap app-config --from-literal=COLOR=blue --from-literal=MODE=prod -n config
kubectl create secret generic app-secret --from-literal=password=S3cretPass -n config
```{{copy}}

Pod မှာ env နဲ့ volume ချိတ်ပါ။

```bash
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: app
  namespace: config
spec:
  containers:
  - name: app
    image: nginx:1.27
    env:
    - name: COLOR
      valueFrom:
        configMapKeyRef:
          name: app-config
          key: COLOR
    volumeMounts:
    - name: secret
      mountPath: /etc/secret
      readOnly: true
  volumes:
  - name: secret
    secret:
      secretName: app-secret
YAML
```{{copy}}

Container ထဲမှာ ရောက်လား စစ်ပါ။

```bash
kubectl wait --for=condition=Ready pod/app -n config --timeout=60s
kubectl exec app -n config -- printenv COLOR
kubectl exec app -n config -- cat /etc/secret/password
```{{copy}}

</details>
