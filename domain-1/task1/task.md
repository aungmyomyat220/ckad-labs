
Work in namespace `batch`.

1. Create a Job named `import` with image `busybox:1.37` that runs `echo imported`. It must complete 3 times, run 3 Pods in parallel and have a backoff limit of 2.
2. Create a CronJob named `cleanup` with image `busybox:1.37` that runs `date` every 15 minutes. Runs must never overlap, and only 1 successful Job is kept.
3. Start one run of the CronJob now, as a Job named `cleanup-now`.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 1`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 1`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl create job` နဲ့ `kubectl create cronjob` ကို `--dry-run=client -o yaml` နဲ့ ထုတ်ပြီး field တွေ ထပ်ထည့်ပါ။
- Task 3 အတွက် `kubectl create job ... --from=cronjob/...` ကို သုံးပါ။

</details>

<details><summary>✅ Solution</summary>

Job ကို `completions`၊ `parallelism`၊ `backoffLimit` နဲ့ ဆောက်ပါ။

```bash
kubectl apply -f - <<'YAML'
apiVersion: batch/v1
kind: Job
metadata:
  name: import
  namespace: batch
spec:
  completions: 3
  parallelism: 3
  backoffLimit: 2
  template:
    spec:
      restartPolicy: Never
      containers:
      - name: import
        image: busybox:1.37
        command: ["echo", "imported"]
YAML
```{{copy}}

CronJob မှာ `concurrencyPolicy: Forbid` က run တွေ ထပ်မသွားအောင် တားပေးပါတယ်။

```bash
kubectl apply -f - <<'YAML'
apiVersion: batch/v1
kind: CronJob
metadata:
  name: cleanup
  namespace: batch
spec:
  schedule: "*/15 * * * *"
  concurrencyPolicy: Forbid
  successfulJobsHistoryLimit: 1
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: OnFailure
          containers:
          - name: cleanup
            image: busybox:1.37
            command: ["date"]
YAML
```{{copy}}

CronJob ရဲ့ template နဲ့ Job တစ်ခုကို ချက်ချင်း run ပါ။

```bash
kubectl create job cleanup-now --from=cronjob/cleanup -n batch
kubectl get jobs -n batch
```{{copy}}

</details>
