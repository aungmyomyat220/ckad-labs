
# Task 3 ခုလုံး ပြီးပါပြီ 🎉

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။ နောက် domain မစခင် ဒီ tab ကို ပိတ်ပါ။

## 1. Deployment with a readiness probe

**ဘာကြောင့်လဲ**

Readiness probe မအောင်သေးတဲ့ Pod ကို Service က traffic မပို့ပါဘူး။ Pod ကို restart လုပ်တာက liveness probe ရဲ့ အလုပ်ပါ။

**📝 Exam tip**

- YAML ကို အစကနေ မရေးပါနဲ့။ `kubectl create ... --dry-run=client -o yaml > web.yaml` နဲ့ ထုတ်ပြီး ပြင်တာ ပိုမြန်ပါတယ်။
- readiness = traffic ပို့/မပို့၊ liveness = restart လုပ်/မလုပ်၊ startup = စတာ နှေးတဲ့ app အတွက်။

[Kubernetes docs: Configure probes](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/)

## 2. Debug a crashing application

**ဘာကြောင့်လဲ**

`CrashLoopBackOff` က အကြောင်းရင်း မဟုတ်ဘဲ လက္ခဏာပါ။ App ကိုယ်တိုင် ထွက်တာလား (log မှာ မြင်ရမယ်)၊ liveness probe က သတ်တာလား (Events မှာ မြင်ရမယ်) ခွဲကြည့်ပါ။

**📝 Exam tip**

- Debug အစီအစဉ်: `get pods` → `describe pod` → `logs` → `logs --previous`။
- စာမေးပွဲမှာ output ကို ဖိုင်ထဲ သိမ်းခိုင်းတတ်ပါတယ်။ Path ကို task ထဲက copy ကူးပါ။

[Kubernetes docs: Debug Pods](https://kubernetes.io/docs/tasks/debug/debug-application/debug-pods/)

## 3. Update removed API versions

**ဘာကြောင့်လဲ**

Kubernetes က beta API တွေကို version အသစ်မှာ ဖယ်ရှားပါတယ်။ `apiVersion` ပြောင်းရုံနဲ့ မပြီးဘဲ မဖြစ်မနေလိုတဲ့ field အသစ်တွေ ရှိမရှိပါ စစ်ရပါမယ်။

**📝 Exam tip**

- `no matches for kind ... in version ...` ဆိုတဲ့ error က API version ဟောင်းနေတာကို ပြတာပါ။
- `kubectl explain deployment` ရဲ့ အပေါ်ဆုံးမှာ GROUP နဲ့ VERSION ကို မြင်ရပါတယ်။

[Kubernetes docs: API migration guide](https://kubernetes.io/docs/reference/using-api/deprecation-guide/)
