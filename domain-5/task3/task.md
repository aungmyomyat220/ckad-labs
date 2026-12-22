
Work in namespace `ingress`.

1. Create an Ingress named `site` with ingress class `nginx` for host `lab.example.com`.
2. Send path `/shop` to Service `shop` on port `80`, and path `/blog` to Service `blog` on port `80`. Both paths use path type `Prefix`.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 3`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 3`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- `kubectl create ingress` က `--rule="host/path*=service:port"` ပုံစံကို လက်ခံပါတယ်။ `*` ပါရင် `Prefix` ဖြစ်ပါတယ်။

</details>

<details><summary>✅ Solution</summary>

Command တစ်ကြောင်းနဲ့ ဆောက်လို့ရပါတယ်။ `*` ကို shell က မဖြန့်အောင် quote ထည့်ပါ။

```bash
kubectl create ingress site --class=nginx --rule="lab.example.com/shop*=shop:80" --rule="lab.example.com/blog*=blog:80" -n ingress
```{{copy}}

Rule တွေ မှန်လား စစ်ပါ။

```bash
kubectl describe ingress site -n ingress
```{{copy}}

</details>
