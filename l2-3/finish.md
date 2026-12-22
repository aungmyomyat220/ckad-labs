
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Kustomize က base YAML ကို မပြင်ဘဲ environment အလိုက် ကွာတာတွေကိုပဲ overlay မှာ ရေးပါတယ်။ Template မလိုဘဲ `kubectl` ထဲမှာ ပါပြီးသားပါ။

**📝 Exam tip**

- `kubectl kustomize <dir>` က output ကို ပြရုံပါ။ `kubectl apply -k <dir>` က cluster မှာ တကယ်လုပ်ပါတယ်။
- `newTag: "1.27"` မှာ quote ထည့်ပါ။ မထည့်ရင် number လို့ ဖတ်ပြီး error တက်နိုင်ပါတယ်။

[Kubernetes docs: Kustomize](https://kubernetes.io/docs/tasks/manage-kubernetes-objects/kustomization/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
