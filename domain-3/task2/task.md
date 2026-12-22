
Work in namespace `debug`.

1. The Pod of Deployment `api` keeps crashing. Write the error line from its log to `~/ckad-labs/l3-2/error.txt`.
2. Fix the error by reading `DB_HOST` from the existing ConfigMap `api-config`.
3. The application listens on port `8080`, but the Pod still restarts after the first fix. Find the reason and fix it. Do not change the image or the command.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 2`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 2`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl logs deploy/api -n debug` ကို ကြည့်ပါ။ Container restart ဖြစ်သွားရင် `--previous` ထည့်ပါ။
- ဒုတိယပြဿနာအတွက် `kubectl describe pod` ရဲ့ Events မှာ `Unhealthy` ကို ရှာပါ။

</details>

<details><summary>✅ Solution</summary>

Log ကို ဖိုင်ထဲ သိမ်းပါ။

```bash
kubectl logs deploy/api -n debug > ~/ckad-labs/l3-2/error.txt
cat ~/ckad-labs/l3-2/error.txt
```{{copy}}

ConfigMap ကနေ `DB_HOST` ကို ထည့်ပါ။

```bash
kubectl set env deploy/api --from=configmap/api-config -n debug
```{{copy}}

Liveness probe က port `80` ကို စစ်နေလို့ မအောင်ပါဘူး။ `8080` ပြောင်းပါ။

```bash
kubectl patch deploy api -n debug --patch '
spec:
  template:
    spec:
      containers:
      - name: api
        livenessProbe:
          httpGet:
            path: /
            port: 8080
'
kubectl rollout status deploy/api -n debug
```{{copy}}

</details>
