
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Deployment က revision တစ်ခုစီကို ReplicaSet အနေနဲ့ သိမ်းထားလို့ `rollout undo` နဲ့ ချက်ချင်း ပြန်သွားလို့ရပါတယ်။ `maxUnavailable: 0` ဆိုရင် Pod အသစ် ready ဖြစ်မှ အဟောင်းကို ပိတ်ပါတယ်။

**📝 Exam tip**

- Revision တစ်ခုကို ရွေးချင်ရင် `kubectl rollout undo deploy/web --to-revision=1` ကို သုံးပါ။
- Scale လုပ်တာနဲ့ strategy ပြင်တာက revision အသစ် မဖြစ်ပါဘူး။ Pod template ပြောင်းမှ ဖြစ်ပါတယ်။

[Kubernetes docs: Rolling back a Deployment](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#rolling-back-a-deployment)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
