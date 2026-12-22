
Work in namespace `rollout`.

1. The last update of Deployment `web` is stuck. Find out why and roll back to the previous working revision.
2. Scale `web` to 4 replicas.
3. Set the rolling update strategy so that at most 1 extra Pod is created and no Pod is unavailable during an update.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 1`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 1`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl rollout status`၊ `kubectl rollout history` နဲ့ `kubectl get pods` ကို ကြည့်ပါ။
- Strategy field နှစ်ခုက `maxSurge` နဲ့ `maxUnavailable` ပါ။

</details>

<details><summary>✅ Solution</summary>

Pod အသစ်က `ImagePullBackOff` ဖြစ်နေပါတယ်။ Image tag မှားနေလို့ပါ။

```bash
kubectl get pods -n rollout
kubectl rollout history deploy/web -n rollout
```{{copy}}

အရင် revision ကို ပြန်သွားပြီး scale လုပ်ပါ။

```bash
kubectl rollout undo deploy/web -n rollout
kubectl scale deploy/web --replicas=4 -n rollout
```{{copy}}

Strategy ကို ပြင်ပါ (`kubectl edit` နဲ့လည်း ရပါတယ်)။

```bash
kubectl patch deploy web -n rollout --patch '
spec:
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 0
'
kubectl rollout status deploy/web -n rollout
```{{copy}}

</details>
