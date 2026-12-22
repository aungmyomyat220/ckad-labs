
Work in namespace `rbac`.

1. ServiceAccount `pod-viewer` must be able to `get`, `list` and `watch` Pods in this namespace, and nothing else. Fix the existing Role `pod-reader` and RoleBinding `pod-reader-binding`.
2. ServiceAccount `default` must no longer have this access.
3. Make Deployment `viewer` run with ServiceAccount `pod-viewer`.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 3`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 3`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl auth can-i list pods --as=system:serviceaccount:rbac:pod-viewer -n rbac` နဲ့ စစ်ပါ။
- Role မှာ verb လိုနေပြီး RoleBinding က ServiceAccount မှားကို ညွှန်နေပါတယ်။

</details>

<details><summary>✅ Solution</summary>

Role မှာ verb ၃ ခုလုံး ထည့်ပါ။

```bash
kubectl create role pod-reader --verb=get,list,watch --resource=pods -n rbac --dry-run=client -o yaml | kubectl apply -f -
```{{copy}}

RoleBinding ကို ဖျက်ပြီး `pod-viewer` နဲ့ ပြန်ဆောက်ပါ။

```bash
kubectl delete rolebinding pod-reader-binding -n rbac
kubectl create rolebinding pod-reader-binding --role=pod-reader --serviceaccount=rbac:pod-viewer -n rbac
```{{copy}}

Deployment မှာ ServiceAccount ပြောင်းပြီး စစ်ပါ။

```bash
kubectl set serviceaccount deploy viewer pod-viewer -n rbac
kubectl rollout status deploy/viewer -n rbac
kubectl auth can-i list pods --as=system:serviceaccount:rbac:pod-viewer -n rbac
```{{copy}}

</details>
