
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Pod ကို NetworkPolicy တစ်ခု ရွေးလိုက်တာနဲ့ ခွင့်ပြုမထားတဲ့ ingress အားလုံး ပိတ်သွားပါတယ်။ ဒါကြောင့် "deny" rule သီးသန့် မလိုပါဘူး။

**📝 Exam tip**

- `from` အောက်က `-` နှစ်ခု ခွဲရေးရင် OR၊ `-` တစ်ခုထဲမှာ `namespaceSelector` နဲ့ `podSelector` တွဲရေးရင် AND ပါ။
- NetworkPolicy က CNI ပေါ် မူတည်ပါတယ်။ Policy မှန်ပေမယ့် `other` ကို မပိတ်ရင် `minikube start --cni=calico` နဲ့ ဆောက်ထားတဲ့ cluster မှာ စမ်းပါ။

[Kubernetes docs: Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

App ကို ပြန်သွားပြီး **Mark as done** နှိပ်ပါ။
