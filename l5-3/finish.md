
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Ingress က HTTP request ကို host နဲ့ path အလိုက် Service ဆီ ခွဲပို့ပါတယ်။ Traffic တကယ်စီးဖို့ Ingress controller လိုပါတယ်။ ဒီ lab က Ingress ရဲ့ rule တွေကိုပဲ စစ်လို့ controller သွင်းစရာ မလိုပါဘူး။

**📝 Exam tip**

- `Prefix` က `/shop` ရော `/shop/cart` ရော ကိုက်ပါတယ်။ `Exact` က `/shop` တစ်ခုတည်းပါ။
- Ingress နဲ့ Service က namespace တူရပါမယ်။

[Kubernetes docs: Ingress](https://kubernetes.io/docs/concepts/services-networking/ingress/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
