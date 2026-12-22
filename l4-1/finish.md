
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

ConfigMap က လျှို့ဝှက်စရာမလိုတဲ့ setting၊ Secret က password လို data အတွက်ပါ။ နှစ်ခုလုံးကို env ဒါမှမဟုတ် volume နဲ့ Pod ထဲ ထည့်လို့ရပါတယ်။

**📝 Exam tip**

- Key အားလုံး လိုရင် `envFrom`၊ key တစ်ခုပဲ လိုရင် `valueFrom` ကို သုံးပါ။
- Volume မှာ `secretName` လို့ ရေးရပြီး env မှာတော့ `secretKeyRef.name` လို့ ရေးရပါတယ်။
- Secret က base64 encode ပဲ လုပ်ထားတာပါ။ Encrypt လုပ်ထားတာ မဟုတ်ပါဘူး။

[Kubernetes docs: Secrets](https://kubernetes.io/docs/concepts/configuration/secret/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
