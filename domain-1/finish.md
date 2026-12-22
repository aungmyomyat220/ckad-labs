
# Task 3 ခုလုံး ပြီးပါပြီ 🎉

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။ နောက် domain မစခင် ဒီ tab ကို ပိတ်ပါ။

## 1. Run a Job and a CronJob

**ဘာကြောင့်လဲ**

Job က အလုပ်ပြီးတဲ့အထိ Pod ကို run ပေးပြီး CronJob က အချိန်ဇယားအတိုင်း Job အသစ် ဆောက်ပေးပါတယ်။ `completions` က စုစုပေါင်း ပြီးရမယ့် အကြိမ်၊ `parallelism` က တစ်ပြိုင်နက် run မယ့် Pod အရေအတွက် ဖြစ်ပါတယ်။

**📝 Exam tip**

- Job မှာ `restartPolicy` က `Never` ဒါမှမဟုတ် `OnFailure` ပဲ ရပါတယ်။ `Always` ထားရင် error တက်ပါတယ်။
- Field နာမည် မမှတ်မိရင် `kubectl explain cronjob.spec` ကို သုံးပါ။

[Kubernetes docs: Jobs](https://kubernetes.io/docs/concepts/workloads/controllers/job/)

## 2. Add a log sidecar container

**ဘာကြောင့်လဲ**

Pod တစ်ခုထဲက container တွေက volume ကို မျှသုံးနိုင်ပါတယ်။ `emptyDir` ထဲ app က ရေး၊ sidecar က ဖတ်ပြီး stdout ကို ထုတ်ပေးလို့ `kubectl logs` နဲ့ မြင်ရတာပါ။

**📝 Exam tip**

- Container အများကြီးရှိရင် `kubectl logs <pod> -c <container>` နဲ့ ရွေးရပါတယ်။
- Native sidecar ဆိုရင် `initContainers` အောက်မှာ `restartPolicy: Always` နဲ့ ရေးပါတယ်။ ဒီ lab မှာ နှစ်နည်းလုံး မှန်ပါတယ်။

[Kubernetes docs: Sidecar containers](https://kubernetes.io/docs/concepts/workloads/pods/sidecar-containers/)

## 3. Fix a Pod stuck on its volume

**ဘာကြောင့်လဲ**

PVC က PV နဲ့ bind ဖြစ်ဖို့ `storageClassName` တူရမယ်၊ `accessModes` ကိုက်ရမယ်၊ PV size က PVC တောင်းတာထက် မငယ်ရပါဘူး။ PVC က `Pending` ဆိုရင် Pod လည်း `Pending` ဖြစ်နေပါမယ်။

**📝 Exam tip**

- Pod `Pending` ဆိုရင် `kubectl describe` ရဲ့ Events ကို အရင်ကြည့်ပါ။ Container မစသေးလို့ `kubectl logs` က အသုံးမဝင်ပါဘူး။
- Pod ကို ပြင်လို့မရရင် `kubectl get pod web -o yaml > web.yaml` နဲ့ သိမ်း၊ ပြင်၊ `kubectl replace --force -f web.yaml` လုပ်ပါ။

[Kubernetes docs: Persistent Volumes](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)
