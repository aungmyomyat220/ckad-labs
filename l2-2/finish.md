
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Service က selector ကိုက်တဲ့ Pod အားလုံးကို traffic ခွဲပေးပါတယ်။ Stable ၄ ခု၊ canary ၁ ခု ဆိုရင် traffic ရဲ့ ၂၀% လောက်က version အသစ်ကို ရောက်ပါမယ်။

**📝 Exam tip**

- Canary မှာ ratio ကို replica အရေအတွက်နဲ့ ထိန်းပါတယ်။ Blue/green မှာတော့ Service selector ကို တစ်ခါတည်း ပြောင်းပါတယ်။
- Deployment နှစ်ခုရဲ့ `matchLabels` က မတူရပါဘူး။ ဒါကြောင့် `track` label လိုပါတယ်။

[Kubernetes docs: Canary deployments](https://kubernetes.io/docs/concepts/workloads/management/#canary-deployments)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
