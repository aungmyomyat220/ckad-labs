
Work in namespace `staging`.

1. A base is in `~/ckad-labs/l2-3/base`. Without changing it, create an overlay in `~/ckad-labs/l2-3/overlays/staging`.
2. The overlay must use namespace `staging`, add the name prefix `staging-`, set 3 replicas for `web` and change the `nginx` image tag to `1.27`.
3. Apply the overlay to the cluster.

<br>

ပြီးရင် **CHECK** နှိပ်ပါ။ မအောင်ရင် terminal မှာ `check 3`{{exec}} ကို run ပြီး ဘာကျန်သေးလဲ ကြည့်ပါ။

ဒီ task ကို အစကနေ ပြန်လုပ်ချင်ရင် `reset-task 3`{{exec}} ကို run ပါ။ ဒီ task မှာ လုပ်ထားတာတွေ ပျက်သွားပါမယ်။

<br>

<details><summary>💡 Hint</summary>

- Overlay ထဲမှာ `kustomization.yaml` ဖိုင်တစ်ခုပဲ လိုပါတယ်။ `resources` မှာ `../../base` ကို ညွှန်ပါ။
- Patch မလိုပါဘူး။ `namespace`၊ `namePrefix`၊ `replicas`၊ `images` field တွေ ရှိပါတယ်။

</details>

<details><summary>✅ Solution</summary>

Overlay ရဲ့ `kustomization.yaml` ကို ရေးပါ။ `replicas` နဲ့ `images` မှာ base ထဲက မူရင်းနာမည်ကို သုံးပါ။

```bash
mkdir -p ~/ckad-labs/l2-3/overlays/staging
cat > ~/ckad-labs/l2-3/overlays/staging/kustomization.yaml <<'YAML'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
- ../../base
namespace: staging
namePrefix: staging-
replicas:
- name: web
  count: 3
images:
- name: nginx
  newTag: "1.27"
YAML
```{{copy}}

Output ကို အရင်ကြည့်ပြီးမှ `-k` နဲ့ apply လုပ်ပါ။

```bash
kubectl kustomize ~/ckad-labs/l2-3/overlays/staging
kubectl apply -k ~/ckad-labs/l2-3/overlays/staging
```{{copy}}

</details>
