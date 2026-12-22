
Work in namespace `netpol`.

1. Pods `frontend` and `other` can both reach Pod `api` now. Create a NetworkPolicy named `api-allow-frontend` that applies to Pods with label `app=api`.
2. Allow incoming traffic only from Pods with label `role=frontend`, only on TCP port `80`.
3. Confirm that `frontend` still reaches `http://api` and that `other` is blocked.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 2`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 2`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `podSelector` (အပေါ်) က policy သက်ရောက်မယ့် Pod၊ `ingress.from.podSelector` က ဝင်ခွင့်ပေးမယ့် Pod ပါ။
- `kubectl exec other -n netpol -- wget -qO- -T 3 http://api` နဲ့ စမ်းပါ။

</details>

<details><summary>✅ Solution</summary>

NetworkPolicy မှာ `kubectl create` command မရှိလို့ YAML ရေးရပါတယ်။ Docs က ဥပမာကို copy ကူးပြီး ပြင်ပါ။

```bash
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: api-allow-frontend
  namespace: netpol
spec:
  podSelector:
    matchLabels:
      app: api
  policyTypes: ["Ingress"]
  ingress:
  - from:
    - podSelector:
        matchLabels:
          role: frontend
    ports:
    - protocol: TCP
      port: 80
YAML
```{{copy}}

`frontend` က ရပြီး `other` က timeout ဖြစ်ရပါမယ်။

```bash
kubectl exec frontend -n netpol -- wget -qO- -T 3 http://api | head -4
kubectl exec other -n netpol -- wget -qO- -T 3 http://api || echo blocked
```{{copy}}

</details>
