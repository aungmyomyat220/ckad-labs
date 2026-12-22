
Work in namespace `web`.

1. Service `frontend` does not reach the Pods of Deployment `frontend`. Find out why. There is more than one problem.
2. Fix the Service so that it reaches both Pods and still listens on port `80`. Do not change the Deployment.
3. Confirm that `http://frontend` answers from inside the cluster.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 1`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 1`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl get pods --show-labels -n web` နဲ့ `kubectl describe svc frontend -n web` ကို ယှဉ်ကြည့်ပါ။
- `port` က Service ရဲ့ port၊ `targetPort` က container ရဲ့ port ပါ။

</details>

<details><summary>✅ Solution</summary>

Selector က `front-end` ဖြစ်နေပြီး Pod label က `frontend` ပါ။ `targetPort` လည်း `8080` မှားနေပါတယ်။

```bash
kubectl get pods --show-labels -n web
kubectl describe svc frontend -n web
```{{copy}}

နှစ်ခုလုံးကို ပြင်ပါ။

```bash
kubectl patch svc frontend -n web --patch '
spec:
  selector:
    app: frontend
  ports:
  - port: 80
    targetPort: 80
'
```{{copy}}

Endpoint နဲ့ response ကို စစ်ပါ။

```bash
kubectl get endpointslices -l kubernetes.io/service-name=frontend -n web
sleep 5 # the Service change needs a moment to take effect
kubectl exec deploy/frontend -n web -- curl -s http://frontend | head -4
```{{copy}}

</details>
