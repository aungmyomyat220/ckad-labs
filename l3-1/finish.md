
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Readiness probe မအောင်သေးတဲ့ Pod ကို Service က traffic မပို့ပါဘူး။ Pod ကို restart လုပ်တာက liveness probe ရဲ့ အလုပ်ပါ။

**📝 Exam tip**

- YAML ကို အစကနေ မရေးပါနဲ့။ `kubectl create ... --dry-run=client -o yaml > web.yaml` နဲ့ ထုတ်ပြီး ပြင်တာ ပိုမြန်ပါတယ်။
- readiness = traffic ပို့/မပို့၊ liveness = restart လုပ်/မလုပ်၊ startup = စတာ နှေးတဲ့ app အတွက်။

[Kubernetes docs: Configure probes](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/)

App ကို ပြန်သွားပြီး **Mark as done** နှိပ်ပါ။
