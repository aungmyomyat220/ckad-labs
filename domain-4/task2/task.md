
Work in namespace `secure`.

1. Change Deployment `runner` so that its container runs as user `1000` and group `3000`.
2. For the container: turn off privilege escalation, make the root filesystem read-only and drop `ALL` capabilities.
3. Set requests of `100m` CPU and `64Mi` memory, and limits of `200m` CPU and `128Mi` memory.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 2`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 2`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `securityContext` က Pod level နဲ့ container level နှစ်နေရာ ရှိပါတယ်။ Capabilities က container level မှာပဲ ရပါတယ်။
- Resources အတွက် `kubectl set resources` က အမြန်ဆုံးပါ။

</details>

<details><summary>✅ Solution</summary>

`securityContext` ကို `kubectl edit` ဒါမှမဟုတ် patch နဲ့ ထည့်ပါ။

```bash
kubectl patch deploy runner -n secure --patch '
spec:
  template:
    spec:
      securityContext:
        runAsUser: 1000
        runAsGroup: 3000
      containers:
      - name: runner
        securityContext:
          allowPrivilegeEscalation: false
          readOnlyRootFilesystem: true
          capabilities:
            drop: ["ALL"]
'
```{{copy}}

Requests နဲ့ limits ထည့်ပါ။

```bash
kubectl set resources deploy runner -n secure --requests=cpu=100m,memory=64Mi --limits=cpu=200m,memory=128Mi
kubectl rollout status deploy/runner -n secure
sleep 5 # the old Pod needs a moment to stop
kubectl exec deploy/runner -n secure -- id
```{{copy}}

</details>
