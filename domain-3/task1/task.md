
Work in namespace `shop`.

1. Create a Deployment named `web` with image `nginx:1.27` and 3 replicas.
2. Add an HTTP readiness probe on path `/` and port `80`.
3. Expose it inside the cluster as Service `web-svc` on port `80`.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 1`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 1`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl create deploy ... --dry-run=client -o yaml` နဲ့ YAML ထုတ်ပြီး `readinessProbe` ထည့်ပါ။

</details>

<details><summary>✅ Solution</summary>

ထုတ်ထားတဲ့ YAML ထဲက container အောက်မှာ `readinessProbe` ထည့်ပါ။

```bash
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
  namespace: shop
spec:
  replicas: 3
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
        image: nginx:1.27
        ports:
        - containerPort: 80
        readinessProbe:
          httpGet:
            path: /
            port: 80
YAML
```{{copy}}

Service ဆောက်ပြီး endpoint ၃ ခု ရလား စစ်ပါ။

```bash
kubectl expose deploy web --name=web-svc --port=80 -n shop
kubectl rollout status deploy/web -n shop
kubectl get endpointslices -l kubernetes.io/service-name=web-svc -n shop
```{{copy}}

</details>
