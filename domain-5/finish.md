
# Task 3 ခုလုံး ပြီးပါပြီ 🎉

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။ နောက် domain မစခင် ဒီ tab ကို ပိတ်ပါ။

## 1. Fix a Service with no endpoints

**ဘာကြောင့်လဲ**

Service က selector ကိုက်တဲ့ ready Pod တွေကိုပဲ endpoint အဖြစ် ယူပါတယ်။ Endpoint မရှိရင် selector ကို စစ်ပါ၊ endpoint ရှိပေမယ့် မဖြေရင် `targetPort` ကို စစ်ပါ။

**📝 Exam tip**

- Service ပြဿနာဆိုရင် endpoint ကို အရင်ဆုံး ကြည့်ပါ။ ပြဿနာအများစုက label ဒါမှမဟုတ် port မှားတာပါ။
- Cluster ထဲကနေ စမ်းဖို့ `kubectl run tmp --image=busybox:1.37 --rm -it --restart=Never -- wget -qO- http://frontend` ကို သုံးပါ။

[Kubernetes docs: Debug Services](https://kubernetes.io/docs/tasks/debug/debug-application/debug-service/)

## 2. Limit traffic with a NetworkPolicy

**ဘာကြောင့်လဲ**

Pod ကို NetworkPolicy တစ်ခု ရွေးလိုက်တာနဲ့ ခွင့်ပြုမထားတဲ့ ingress အားလုံး ပိတ်သွားပါတယ်။ ဒါကြောင့် "deny" rule သီးသန့် မလိုပါဘူး။

**📝 Exam tip**

- `from` အောက်က `-` နှစ်ခု ခွဲရေးရင် OR၊ `-` တစ်ခုထဲမှာ `namespaceSelector` နဲ့ `podSelector` တွဲရေးရင် AND ပါ။
- NetworkPolicy က CNI ပေါ် မူတည်ပါတယ်။ Calico လို policy ကို ထောက်ပံ့တဲ့ CNI မရှိရင် policy ရေးထားလည်း ဘာမှ မပိတ်ပါဘူး။

[Kubernetes docs: Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)

## 3. Route two paths with an Ingress

**ဘာကြောင့်လဲ**

Ingress က HTTP request ကို host နဲ့ path အလိုက် Service ဆီ ခွဲပို့ပါတယ်။ Traffic တကယ်စီးဖို့ Ingress controller လိုပါတယ်။ ဒီ lab က Ingress ရဲ့ rule တွေကိုပဲ စစ်လို့ controller သွင်းစရာ မလိုပါဘူး။

**📝 Exam tip**

- `Prefix` က `/shop` ရော `/shop/cart` ရော ကိုက်ပါတယ်။ `Exact` က `/shop` တစ်ခုတည်းပါ။
- Ingress နဲ့ Service က namespace တူရပါမယ်။

[Kubernetes docs: Ingress](https://kubernetes.io/docs/concepts/services-networking/ingress/)
