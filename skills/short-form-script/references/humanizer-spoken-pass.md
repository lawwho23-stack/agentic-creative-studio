# Spoken Script Humanizer Pass (Adapted from `blader/humanizer` v4.0.0)

Source: [github.com/blader/humanizer](https://github.com/blader/humanizer) (MIT, v4.0.0) — adapted for **spoken Myanmar Unicode + English short-form tech scripts** for `{{PRIMARY_HANDLE}}`.

Core rule: **Every spoken line must add a new fact, step, example, or consequence.** If a line only stages importance, repeats the previous beat, or sounds like translated chatbot prose, cut or rewrite it.

---

## High-Priority Tells (Fix on First Sighting)

### 1. Not X, but Y (`X မဟုတ်ဘူး... Y ပါ`)
- **Watch for:** `...မဟုတ်ဘူး၊ ...ပါ`, `...တစ်ခုတည်းမဟုတ်ဘူး`, `it's not X, it's Y`, `not just X, but Y`, or the same contrast split across two sentences.
- **Why it sounds AI:** The negative half invents a strawman so the second half sounds deeper.
- **Fix:** State Y directly. Keep a contrast only when X is a real habit/belief the viewer holds right now and you immediately prove it wrong.
  - *Bad:* "AI video editing မှာ အရေးကြီးတာ Claude Code subscription မဟုတ်ဘူး — မိတ်ဆွေ သုံးတဲ့ workflow ပါ။"
  - *Good:* "Claude Code sub မဝယ်ဘဲ Antigravity workflow နဲ့တင် ဒီ video ကို edit ထုတ်ထားတာပါ။"

### 2. One-Line Dramatic Closers & Stacked Fragments
- **Watch for:** A punchy restatement right after you already made the point (`ဒါက တကယ့် win ပါ`, `အဲဒါကြောင့် အရေးကြီးတာပါ`, `That distinction matters`, `No guessing. No friction.`).
- **Fix:** Cut any closer that just echoes the previous sentence. Keep a short line only when it introduces a new fact or payoff.

### 3. Fake-Deep Sayings & Aphorisms
- **Watch for:** `တကယ်တမ်း အရေးကြီးတာက`, `အဓိကအနှစ်ချုပ်က`, `at its core`, `what really matters`, `the real question is`, `X is the Y of Z`.
- **Fix:** Drop the philosophical framing and say the exact engineering point.

### 4. Staged Run-Ups Before the Point
- **Watch for:** `ဒီနေ့ ကျွန်တော် ပြောပြမယ့်...`, `တစ်ချက် ကြည့်လိုက်ရအောင်`, `ပွင့်ပွင့်လင်းလင်းပြောရရင်`, `Let's dive in`, `Here's the thing`, `Honestly?`, `Real talk`.
- **Fix:** Delete the warm-up completely. Start straight on the concrete action, command, or result.

### 5. Arguing With No One
- **Watch for:** `ကျွန်တော် X မကောင်းဘူး ပြောနေတာ မဟုတ်ဘူး`, `Don't get me wrong`, `To be clear`, `Some might say...`.
- **Fix:** Don't defend against imaginary objections. State the honest tradeoff in one direct sentence, or delete it.

---

## Rhythm & Cadence Tells

### 6. Forced Triads
- **Watch for:** Always forcing `တစ်... နှစ်... သုံး...` or 3 parallel examples when the topic naturally has 2 points or 1 deep mechanism.
- **Fix:** Match the structure to the real idea (1 mechanism, 2 tradeoffs, 4 steps, etc.). Keep 3 items only when there are genuinely 3 distinct things.

### 7. Repeated Sentence Openings & Metronome Cadence
- **Watch for:** 3+ consecutive lines starting with the same word (`ကျွန်တော်...`, `ဒါက...`, `မိတ်ဆွေ...`) or every sentence being the exact same length and ending with `ဗျာ` / `ပါ`.
- **Fix:** Vary sentence length (mix a 5-word punch with a 12-word explanation) and vary natural Burmese endings (`တယ်`, `လိုက်`, `နော်`, `ဗျာ`, `ပါ`).

### 8. Em Dashes (`—`) & En Dashes (`–`) in Spoken Lines
- **Rule:** Do **not** use `—` or `–` in spoken script lines or ElevenLabs VO copy.
- **Fix:** Replace with a period (`။`), comma (`၊`), or a natural spoken pause (`...`) where the speaker actually breathes.

### 9. Stacked Qualifiers & Hedging
- **Watch for:** `ဖြစ်နိုင်ချေရှိတယ်`, `တချို့အခြေအနေတွေမှာ ဖြစ်ကောင်းဖြစ်နိုင်တယ်`, `could potentially`, `might arguably`.
- **Fix:** State what actually happens in real usage, or give the exact condition (`repo ကြီးရင်`, `budget ချွေတာချင်ရင်`).

---

## Inflation & AI Vocabulary Tells

### 10. Banned AI Buzzwords & Sales Fluff
- **Never use:** `game-changer`, `revolutionary`, `crucial`, `pivotal`, `robust` (figurative), `seamless`, `delve`, `landscape`, `tapestry`, `testament`, `unlock`, `supercharge`, `next-level`, `exciting times ahead`, `AI က အလုပ်တွေအကုန်သိမ်းတော့မယ်`.
- **Fix:** Use plain spoken words (`ပိုမြန်တယ်`, `အချိန်ကုန်သက်သာတယ်`, `error တန်းတားပေးတယ်`) backed by a real terminal/tool detail.

### 11. Borrowed Authority & Vague Claims
- **Watch for:** `experts say`, `industry reports`, `လူတိုင်းပြောနေကြတဲ့`, `အရမ်းကောင်းတဲ့` without saying *why*.
- **Fix:** Name the actual repo, benchmark, command, or your own direct test (`ကျွန်တော် Antigravity မှာ စမ်း run ကြည့်တော့...`).

### 12. Chatbot Residue & Self-Narration
- **Watch for:** `Here is a script...`, `In this video we will explore...`, `As we can see above...`.
- **Fix:** Cut all meta-narration. Speak directly to `မိတ်ဆွေ`.

---

## 2-Pass Humanizer Workflow (Run Before Finalizing Every Script)

1. **Draft Pass:** Write the beat-by-beat script with the 2-second hook and concrete technical proof.
2. **Audit Pass:** Scan every spoken line for Tells #1–#12 above. Pay extra attention to the survivors that sneak back in: **Not X but Y (#1)**, **staged run-ups (#4)**, **forced triads (#6)**, and **em dashes (#8)**.
3. **Read-Aloud Test:** Speak the entire script out loud at real TikTok pace:
   - Does the hook land cleanly in **<= 2.0 seconds**?
   - Does every line sound like **{{CREATOR_NAME}}** talking peer-to-peer to `မိတ်ဆွေ`?
   - Are there any lines a real Myanmar developer would never say out loud? Rewrite them.
