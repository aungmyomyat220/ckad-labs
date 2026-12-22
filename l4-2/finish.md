
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Root မဟုတ်တဲ့ user နဲ့ run ပြီး မလိုတဲ့ capability တွေ ဖြုတ်ထားရင် container ထိုးဖောက်ခံရလည်း ထိခိုက်မှု နည်းပါတယ်။ Request က scheduler အတွက်၊ limit က အများဆုံး သုံးခွင့်ပါ။

**📝 Exam tip**

- နှစ်နေရာလုံးမှာ `runAsUser` ရှိရင် container level က အနိုင်ရပါတယ်။
- Memory limit ကျော်ရင် `OOMKilled` ဖြစ်ပါတယ်။ CPU limit ကျော်ရင်တော့ နှေးသွားရုံပါ။

[Kubernetes docs: Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)

App ကို ပြန်သွားပြီး **Mark as done** နှိပ်ပါ။
