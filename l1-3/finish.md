
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

PVC က PV နဲ့ bind ဖြစ်ဖို့ `storageClassName` တူရမယ်၊ `accessModes` ကိုက်ရမယ်၊ PV size က PVC တောင်းတာထက် မငယ်ရပါဘူး။ PVC က `Pending` ဆိုရင် Pod လည်း `Pending` ဖြစ်နေပါမယ်။

**📝 Exam tip**

- Pod `Pending` ဆိုရင် `kubectl describe` ရဲ့ Events ကို အရင်ကြည့်ပါ။ Container မစသေးလို့ `kubectl logs` က အသုံးမဝင်ပါဘူး။
- Pod ကို ပြင်လို့မရရင် `kubectl get pod web -o yaml > web.yaml` နဲ့ သိမ်း၊ ပြင်၊ `kubectl replace --force -f web.yaml` လုပ်ပါ။

[Kubernetes docs: Persistent Volumes](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)

App ကို ပြန်သွားပြီး **Mark as done** နှိပ်ပါ။
