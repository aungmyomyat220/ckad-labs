
Work in namespace `storage`.

1. Pod `web` stays in `Pending`. Find out why. There is more than one problem.
2. Make PersistentVolumeClaim `data` request `1Gi` and bind to the PersistentVolume `lab-data-pv`. Do not change the PersistentVolume.
3. Make Pod `web` (image `nginx:1.27`) run with claim `data` mounted at `/usr/share/nginx/html`.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 3`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 3`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl describe pod web -n storage` နဲ့ `kubectl describe pvc data -n storage` ရဲ့ Events ကို ဖတ်ပါ။
- PV ရဲ့ size နဲ့ PVC တောင်းတဲ့ size ကို `kubectl get pv,pvc -n storage` နဲ့ ယှဉ်ကြည့်ပါ။
- Pod ရဲ့ volume နဲ့ bind မဖြစ်သေးတဲ့ PVC ရဲ့ size ကို တိုက်ရိုက် ပြင်လို့မရလို့ ဖျက်ပြီး ပြန်ဆောက်ပါ။

</details>

<details><summary>✅ Solution</summary>

ပြဿနာ ၂ ခု ရှိပါတယ်: Pod က မရှိတဲ့ claim `data-claim` ကို သုံးထားပြီး PVC က PV ထက် ကြီးတဲ့ `2Gi` တောင်းထားပါတယ်။

```bash
kubectl describe pod web -n storage | tail -5
kubectl get pv,pvc -n storage
```{{copy}}

နှစ်ခုလုံးကို ဖျက်ပြီး အမှန်နဲ့ ပြန်ဆောက်ပါ။

```bash
kubectl delete pod/web pvc/data -n storage
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: data
  namespace: storage
spec:
  accessModes: ["ReadWriteOnce"]
  storageClassName: lab-manual
  resources:
    requests:
      storage: 1Gi
---
apiVersion: v1
kind: Pod
metadata:
  name: web
  namespace: storage
  labels:
    app: web
spec:
  containers:
  - name: nginx
    image: nginx:1.27
    volumeMounts:
    - name: html
      mountPath: /usr/share/nginx/html
  volumes:
  - name: html
    persistentVolumeClaim:
      claimName: data
YAML
```{{copy}}

</details>
