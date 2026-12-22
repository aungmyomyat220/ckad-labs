
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Role က "ဘာလုပ်ခွင့်ရှိလဲ"၊ RoleBinding က "ဘယ်သူ့ကို ပေးလဲ" ဖြစ်ပါတယ်။ Pod က `serviceAccountName` မသတ်မှတ်ရင် `default` ကို သုံးပါတယ်။

**📝 Exam tip**

- `--serviceaccount` မှာ `<namespace>:<name>` ပုံစံနဲ့ ရေးရပါတယ်။
- ပြင်ပြီးတိုင်း `kubectl auth can-i ... --as=...` နဲ့ စစ်ပါ။ စာမေးပွဲမှာလည်း သုံးလို့ရပါတယ်။

[Kubernetes docs: RBAC authorization](https://kubernetes.io/docs/reference/access-authn-authz/rbac/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
