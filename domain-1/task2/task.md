
Work in namespace `logging`.

1. Deployment `app` writes its log to `/var/log/app/app.log` on a volume named `logs`. Add a second container named `log-reader` with image `busybox:1.37` that runs `tail -F /var/log/app/app.log`.
2. Share the existing `logs` volume with the new container. Do not change the `app` container.
3. Confirm that `kubectl logs` shows the log lines from the `log-reader` container.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 2`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 2`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl edit deploy app -n logging` နဲ့ `containers` အောက်မှာ container တစ်ခု ထပ်ထည့်ပါ။
- Container နှစ်ခုလုံးမှာ `volumeMounts` ရဲ့ `name` တူရပါမယ်။

</details>

<details><summary>✅ Solution</summary>

`kubectl edit` နဲ့ ပြင်လည်း ရပါတယ်။ Patch က container `name` အသစ်ကိုပဲ ထပ်ပေါင်းပေးပြီး `app` ကို မထိပါဘူး။

```bash
kubectl patch deploy app -n logging --patch '
spec:
  template:
    spec:
      containers:
      - name: log-reader
        image: busybox:1.37
        command: ["tail", "-F", "/var/log/app/app.log"]
        volumeMounts:
        - name: logs
          mountPath: /var/log/app
'
```{{copy}}

Pod အသစ် ready ဖြစ်ပြီး log ပေါ်လား စစ်ပါ။

```bash
kubectl rollout status deploy/app -n logging
sleep 5 # the old Pod needs a moment to stop
kubectl logs deploy/app -c log-reader -n logging --tail=5
```{{copy}}

</details>
