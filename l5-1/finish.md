
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Service က selector ကိုက်တဲ့ ready Pod တွေကိုပဲ endpoint အဖြစ် ယူပါတယ်။ Endpoint မရှိရင် selector ကို စစ်ပါ၊ endpoint ရှိပေမယ့် မဖြေရင် `targetPort` ကို စစ်ပါ။

**📝 Exam tip**

- Service ပြဿနာဆိုရင် endpoint ကို အရင်ဆုံး ကြည့်ပါ။ ပြဿနာအများစုက label ဒါမှမဟုတ် port မှားတာပါ။
- Cluster ထဲကနေ စမ်းဖို့ `kubectl run tmp --image=busybox:1.37 --rm -it --restart=Never -- wget -qO- http://frontend` ကို သုံးပါ။

[Kubernetes docs: Debug Services](https://kubernetes.io/docs/tasks/debug/debug-application/debug-service/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
