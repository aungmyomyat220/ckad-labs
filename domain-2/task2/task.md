
Work in namespace `canary`.

1. Deployment `web-stable` runs 4 Pods behind Service `web`. Create a Deployment named `web-canary` with image `nginx:1.27`, so that 1 of 5 Pods is the canary.
2. Give the canary Pods the labels `app=web` and `track=canary`.
3. Change Service `web` so that it sends traffic to both the stable and the canary Pods. Do not change `web-stable`.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 2`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 2`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- Service က Pod ကို label selector နဲ့ပဲ ရွေးပါတယ်။ `kubectl get svc web -n canary -o yaml` မှာ selector ကို ကြည့်ပါ။
- Selector ထဲက `track` ကို ဖြုတ်ရင် Pod ၅ ခုလုံးကို ရောက်ပါမယ်။

</details>

<details><summary>✅ Solution</summary>

Canary Deployment ကို replica ၁ ခုနဲ့ ဆောက်ပါ။

```bash
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-canary
  namespace: canary
spec:
  replicas: 1
  selector:
    matchLabels:
      app: web
      track: canary
  template:
    metadata:
      labels:
        app: web
        track: canary
    spec:
      containers:
      - name: nginx
        image: nginx:1.27
        ports:
        - containerPort: 80
YAML
```{{copy}}

Service selector ကို `app=web` ပဲ ချန်ပါ။

```bash
kubectl set selector service web app=web -n canary
kubectl get endpointslices -l kubernetes.io/service-name=web -n canary
```{{copy}}

</details>
