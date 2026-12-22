
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Pod တစ်ခုထဲက container တွေက volume ကို မျှသုံးနိုင်ပါတယ်။ `emptyDir` ထဲ app က ရေး၊ sidecar က ဖတ်ပြီး stdout ကို ထုတ်ပေးလို့ `kubectl logs` နဲ့ မြင်ရတာပါ။

**📝 Exam tip**

- Container အများကြီးရှိရင် `kubectl logs <pod> -c <container>` နဲ့ ရွေးရပါတယ်။
- Native sidecar ဆိုရင် `initContainers` အောက်မှာ `restartPolicy: Always` နဲ့ ရေးပါတယ်။ ဒီ lab မှာ နှစ်နည်းလုံး မှန်ပါတယ်။

[Kubernetes docs: Sidecar containers](https://kubernetes.io/docs/concepts/workloads/pods/sidecar-containers/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
