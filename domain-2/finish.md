
# Task 3 ခုလုံး ပြီးပါပြီ 🎉

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။ နောက် domain မစခင် ဒီ tab ကို ပိတ်ပါ။

## 1. Roll back a broken update

**ဘာကြောင့်လဲ**

Deployment က revision တစ်ခုစီကို ReplicaSet အနေနဲ့ သိမ်းထားလို့ `rollout undo` နဲ့ ချက်ချင်း ပြန်သွားလို့ရပါတယ်။ `maxUnavailable: 0` ဆိုရင် Pod အသစ် ready ဖြစ်မှ အဟောင်းကို ပိတ်ပါတယ်။

**📝 Exam tip**

- Revision တစ်ခုကို ရွေးချင်ရင် `kubectl rollout undo deploy/web --to-revision=1` ကို သုံးပါ။
- Scale လုပ်တာနဲ့ strategy ပြင်တာက revision အသစ် မဖြစ်ပါဘူး။ Pod template ပြောင်းမှ ဖြစ်ပါတယ်။

[Kubernetes docs: Rolling back a Deployment](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#rolling-back-a-deployment)

## 2. Release a canary version

**ဘာကြောင့်လဲ**

Service က selector ကိုက်တဲ့ Pod အားလုံးကို traffic ခွဲပေးပါတယ်။ Stable ၄ ခု၊ canary ၁ ခု ဆိုရင် traffic ရဲ့ ၂၀% လောက်က version အသစ်ကို ရောက်ပါမယ်။

**📝 Exam tip**

- Canary မှာ ratio ကို replica အရေအတွက်နဲ့ ထိန်းပါတယ်။ Blue/green မှာတော့ Service selector ကို တစ်ခါတည်း ပြောင်းပါတယ်။
- Deployment နှစ်ခုရဲ့ `matchLabels` က မတူရပါဘူး။ ဒါကြောင့် `track` label လိုပါတယ်။

[Kubernetes docs: Canary deployments](https://kubernetes.io/docs/concepts/workloads/management/#canary-deployments)

## 3. Build a Kustomize overlay

**ဘာကြောင့်လဲ**

Kustomize က base YAML ကို မပြင်ဘဲ environment အလိုက် ကွာတာတွေကိုပဲ overlay မှာ ရေးပါတယ်။ Template မလိုဘဲ `kubectl` ထဲမှာ ပါပြီးသားပါ။

**📝 Exam tip**

- `kubectl kustomize <dir>` က output ကို ပြရုံပါ။ `kubectl apply -k <dir>` က cluster မှာ တကယ်လုပ်ပါတယ်။
- `newTag: "1.27"` မှာ quote ထည့်ပါ။ မထည့်ရင် number လို့ ဖတ်ပြီး error တက်နိုင်ပါတယ်။

[Kubernetes docs: Kustomize](https://kubernetes.io/docs/tasks/manage-kubernetes-objects/kustomization/)
