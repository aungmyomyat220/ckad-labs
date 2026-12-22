
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

Job က အလုပ်ပြီးတဲ့အထိ Pod ကို run ပေးပြီး CronJob က အချိန်ဇယားအတိုင်း Job အသစ် ဆောက်ပေးပါတယ်။ `completions` က စုစုပေါင်း ပြီးရမယ့် အကြိမ်၊ `parallelism` က တစ်ပြိုင်နက် run မယ့် Pod အရေအတွက် ဖြစ်ပါတယ်။

**📝 Exam tip**

- Job မှာ `restartPolicy` က `Never` ဒါမှမဟုတ် `OnFailure` ပဲ ရပါတယ်။ `Always` ထားရင် error တက်ပါတယ်။
- Field နာမည် မမှတ်မိရင် `kubectl explain cronjob.spec` ကို သုံးပါ။

[Kubernetes docs: Jobs](https://kubernetes.io/docs/concepts/workloads/controllers/job/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
