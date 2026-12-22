
# ပြီးပါပြီ 🎉

**ဘာကြောင့်လဲ**

`CrashLoopBackOff` က အကြောင်းရင်း မဟုတ်ဘဲ လက္ခဏာပါ။ App ကိုယ်တိုင် ထွက်တာလား (log မှာ မြင်ရမယ်)၊ liveness probe က သတ်တာလား (Events မှာ မြင်ရမယ်) ခွဲကြည့်ပါ။

**📝 Exam tip**

- Debug အစီအစဉ်: `get pods` → `describe pod` → `logs` → `logs --previous`။
- စာမေးပွဲမှာ output ကို ဖိုင်ထဲ သိမ်းခိုင်းတတ်ပါတယ်။ Path ကို task ထဲက copy ကူးပါ။

[Kubernetes docs: Debug Pods](https://kubernetes.io/docs/tasks/debug/debug-application/debug-pods/)

App မှာ Done ဖြစ်မဖြစ် ကြည့်ပါ။ မဖြစ်သေးရင် app ထဲက `connect ...` command ကို ဒီ terminal မှာ run ပါ။
