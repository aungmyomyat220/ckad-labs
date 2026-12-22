
# Task 3 ခုလုံး ပြီးပါပြီ 🎉

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။ နောက် domain မစခင် ဒီ tab ကို ပိတ်ပါ။

## 1. Use a ConfigMap and a Secret

**ဘာကြောင့်လဲ**

ConfigMap က လျှို့ဝှက်စရာမလိုတဲ့ setting၊ Secret က password လို data အတွက်ပါ။ နှစ်ခုလုံးကို env ဒါမှမဟုတ် volume နဲ့ Pod ထဲ ထည့်လို့ရပါတယ်။

**📝 Exam tip**

- Key အားလုံး လိုရင် `envFrom`၊ key တစ်ခုပဲ လိုရင် `valueFrom` ကို သုံးပါ။
- Volume မှာ `secretName` လို့ ရေးရပြီး env မှာတော့ `secretKeyRef.name` လို့ ရေးရပါတယ်။
- Secret က base64 encode ပဲ လုပ်ထားတာပါ။ Encrypt လုပ်ထားတာ မဟုတ်ပါဘူး။

[Kubernetes docs: Secrets](https://kubernetes.io/docs/concepts/configuration/secret/)

## 2. Harden a Pod and set resources

**ဘာကြောင့်လဲ**

Root မဟုတ်တဲ့ user နဲ့ run ပြီး မလိုတဲ့ capability တွေ ဖြုတ်ထားရင် container ထိုးဖောက်ခံရလည်း ထိခိုက်မှု နည်းပါတယ်။ Request က scheduler အတွက်၊ limit က အများဆုံး သုံးခွင့်ပါ။

**📝 Exam tip**

- နှစ်နေရာလုံးမှာ `runAsUser` ရှိရင် container level က အနိုင်ရပါတယ်။
- Memory limit ကျော်ရင် `OOMKilled` ဖြစ်ပါတယ်။ CPU limit ကျော်ရင်တော့ နှေးသွားရုံပါ။

[Kubernetes docs: Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)

## 3. Fix ServiceAccount permissions

**ဘာကြောင့်လဲ**

Role က "ဘာလုပ်ခွင့်ရှိလဲ"၊ RoleBinding က "ဘယ်သူ့ကို ပေးလဲ" ဖြစ်ပါတယ်။ Pod က `serviceAccountName` မသတ်မှတ်ရင် `default` ကို သုံးပါတယ်။

**📝 Exam tip**

- `--serviceaccount` မှာ `<namespace>:<name>` ပုံစံနဲ့ ရေးရပါတယ်။
- ပြင်ပြီးတိုင်း `kubectl auth can-i ... --as=...` နဲ့ စစ်ပါ။ စာမေးပွဲမှာလည်း သုံးလို့ရပါတယ်။

[Kubernetes docs: RBAC authorization](https://kubernetes.io/docs/reference/access-authn-authz/rbac/)
