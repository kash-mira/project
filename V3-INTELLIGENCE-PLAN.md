# Revision Ready AI v3.0: intelligence plan (research only)

Research done 2026-11-17. Nothing was built, installed or bought. Version 2.1 Pilot Edition and its backup are untouched.
**Verified** = read on the provider's or project's own page during this research. **Reported** = found in a search summary or article I did not open. **Assumption** = my estimate.

## 1. Verdict in plain words
1. **The AI itself is cheap. Getting it right is the hard part.** At today's prices a learner using every AI feature costs roughly **₹1 to ₹5 a month** on the cheapest paid models (1,000 learners: about ₹900 to ₹4,500 a month). The real costs are checking quality, keeping children's data safe, and your time.
2. **Do not run AI models on the pilot computer.** It is an Intel Core i3-1005G1 (2 cores) with 7.7 GB memory and no graphics card. Only tiny models fit, and they would take about **4 to 11 minutes** to write one chapter's questions (assumption from reported speeds of 3 to 8 words a second). That is too slow and too weak.
3. **Best first step costs nothing:** keep the rules, and test a **tiny local "meaning matcher"** (about 23 MB, runs in milliseconds on this computer) for answers like "rain" versus "rainfall". Also use a free open-source **review scheduler** for retests.
4. **Then add a paid cheap-tier cloud AI for three jobs only**: writing understanding questions, explaining misses in simple words, and suggesting misconceptions. Every AI output must quote the book, be checked by a program, and be approved by the parent. Off by default, switched on per upload with the parent's consent.
5. **Never use a free tier for children's material.** Google's own pricing page says free-tier content may be used to improve Google's products; paid tiers do not.
6. **First prove it with people.** The pilot you prepared decides whether more intelligence is worth building. This plan is for after the pilot.

## 2. What constrains the choice
| Constraint | Facts | Status |
|---|---|---|
| Your computer | Windows 11 Home, Intel Core i3-1005G1 (2 cores, 4 threads), 7.7 GB RAM, integrated graphics, 292 GB free disk, no NVIDIA GPU | Verified (read from this computer) |
| Running a model locally | Ollama on Windows needs Windows 10 22H2 or newer, no administrator rights, at least 4 GB disk plus the models, and serves on `http://localhost:11434` | Verified ([docs.ollama.com](https://docs.ollama.com/windows)) |
| Speed without a GPU | Reported: about 3 to 8 tokens a second for a 7B model on a minimum CPU; "painfully slow" at 3 to 5; comfortable is 15 to 30 | Reported ([It's FOSS test](https://itsfoss.com/testing-local-llms-without-gpu), a Windows laptop review, and guides found by search). No test of small models on this exact CPU. |
| Children's data in India | The DPDP Act treats anyone under 18 as a child: verifiable parental consent, no behavioural tracking or targeted advertising aimed at children. Child-data provisions are reported to apply from about 13 May 2027 (18 months after the November 2025 rules) | Reported, from law-firm and policy commentary, not the gazette text ([DSCI brief](https://www.dsci.in/files/content/knowledge-centre/2025/Insight-Brief-on-DPDP-Rules.pdf), [Biometric Update](https://www.biometricupdate.com/202511/india-notifies-its-sweeping-digital-personal-data-protection-rules)). **Get a lawyer's view before offering this publicly.** |
| Today's app promise | "Nothing is sent online." Any cloud AI changes this promise and must be opt-in and explained | Fact about v2.1 |

## 3. The six jobs, and the practical answer for each
| Job | What rules do now | What AI could add | Practical recommendation |
|---|---|---|---|
| **1. Question generation** | Hides one word in a book sentence; meaning, matching, true/false and "which reason" from patterns | Real "why/how" questions, rewording, questions from several sentences | **Cloud AI, cheap tier, with guardrails.** Must return the sentence numbers it used; a program checks the quoted text exists; parent approves (already built: check, remove, replace). |
| **2. Meaning-based marking** | Exact word, plurals, spelling slips; parent approves alternatives | Accepts "rain" for "rainfall", flags wrong-but-close | **Step 1: local embeddings** (free, instant) to score closeness of the child's word in the book sentence; **step 2: cloud AI only for answers the rules and embeddings are unsure about.** The parent keeps the last word. |
| **3. Age-appropriate explanations** | Quotes the book's sentence | A simpler restatement for a 9-year-old | **Cloud AI, only for misses**, told to use the book's sentence and nothing else; shown labelled "in simpler words" beside the exact quote (already the design). |
| **4. Misconception detection** | Labels: spelling, recognised, not known | "She thinks leaves take in water through the stomata" | **Use sparingly.** Research shows this is hard (see below). Offer as a *suggestion to the parent*, never as a label on the child. Needs several wrong answers on one topic. |
| **5. Adaptive practice and retesting** | Practice covers every miss; retest after 2+ days | Spacing that adapts to each fact | **No AI needed.** Use an open-source review scheduler (FSRS) for *when* to retest and a simple rule for *what*. Free and explainable. |
| **6. Better textbook understanding** | Reads typed and photographed pages; finds topics from layout | Tables, diagrams, maps, multi-column pages; chapter structure | **Small steps first:** the weak spot is photo reading, not meaning. Improve capture advice and the parent check. A document-understanding tool exists (below) but is Python and heavy; try only if the pilot shows layout errors dominate. |

### What the research says about the risky ones (all reported, not opened in full)
- **Marking free-text answers with AI:** a 2025 study found GPT-class marking agreed only moderately with human markers (reported kappa about 0.43 to 0.44 on medical school answers). Another study of embedding similarity plus a few human-graded examples is a promising cheap method ([EDM 2025 paper](https://educationaldatamining.org/EDM2025/proceedings/2025.EDM.short-papers.124/)); a 2026 meta-analysis exists ([arXiv 2603.04820](https://arxiv.org/pdf/2603.04820v2)). **Conclusion: AI marking should assist the parent, not replace them.**
- **Misconceptions:** Eedi's Kaggle competition showed misconception labelling is hard (a public silver-medal solution scored about 0.50 to 0.54). Reported by Eedi: specialised student-modelling methods beat general LLMs at predicting student responses ([Eedi write-up](https://www.eedi.com/news/we-benchmarked-llms-against-purpose-built-models-it-wasnt-close), not opened). LLM-made wrong options did not match human-written ones for reflecting real mistakes. **Conclusion: label as "possible", always show the evidence, require several answers.**
- **I found no study comparing the cheapest models on Class 5 textbook content.** The right answer for *your* books can only come from testing them on your pilot data (Phase 0 below).

## 4. The four approaches compared
| | **A. Free local models** | **B. Free-tier cloud APIs** | **C. Cheap paid cloud APIs** | **D. Hybrid: rules + local matcher + paid cloud for the hard parts** |
|---|---|---|---|---|
| Examples | Ollama with Gemma 4 (e2b/e4b), Qwen3.5 (0.8b/2b/4b), Qwen3, Gemma 3; or llama.cpp | Google Gemini free tier | Claude Haiku 5.5, GPT-5 nano/mini, Gemini Flash-Lite (paid) | Today's rules + embeddings in the app + one cloud model |
| Works on your computer | Only tiny models; slow | Yes (needs internet) | Yes (needs internet) | Yes |
| Hardware needed | 16 GB RAM or a GPU for a pleasant experience (assumption); yours has 7.7 GB and no GPU | None | None | None (embedding model about 23 MB) |
| Speed | Minutes per chapter on this computer (assumption from reported tokens/second) | Seconds | Seconds | Seconds, and instant for matching |
| Educational accuracy | Weakest; small models invent and drift; unproven for this use | Mid; the best free models change often | Best affordable; still needs checking | Best control: rules guard the facts, AI adds wording |
| **Privacy for children** | Best: nothing leaves the computer | **Poor: free-tier content may be used to improve Google's products** (Google pricing page); not suitable | Good if paid tier: Google says paid-tier content is not used; Anthropic says retained data is not used for training without permission and prompts/outputs are not kept by default for ordinary models (Fable/Mythos models need 30-day retention); OpenAI's API is reported not to train on API data and to keep abuse-monitoring logs for 30 days (reported, not verified on OpenAI's page) | Same as C, plus only the parts that need AI are sent |
| Cost | ₹0 per learner; you bear the computer's limits | ₹0, with limits and the privacy problem | About ₹1 to ₹5 per learner per month (section 7) | About ₹1 to ₹3 |
| Founder effort | Install and tune models: high, and fragile | Low | Low (one key, one monthly limit) | Medium |
| **Fit for you now** | **No** | **No (privacy)** | **Yes, after Phase 0** | **Yes: this is the recommendation** |

## 5. Current prices and model availability (verified 2026-11-17)
Prices are US dollars per 1 million tokens (about 750,000 English words). A chapter of 3,000 words is about 4,000 tokens.

| Provider and model | Input | Output | Notes | Source |
|---|---|---|---|---|
| **Claude Haiku 5.5** | $0.10 | $0.50 | Batch half price ($0.05 / $0.25); cached input $0.01; prompts over 100,000 tokens cost more | [Anthropic pricing](https://platform.claude.com/docs/en/about-claude/pricing) |
| Claude Sonnet 5.5 | $2 | $10 | The mid model | same |
| Claude Opus 5.5 / Fable 5.2 | $4 / $8 | $20 / $40 | Far more than this product needs | same |
| **GPT-5 nano** | $0.05 | $0.40 | Cheapest OpenAI listed; batch is 50% of standard; no free usage listed | [OpenAI pricing](https://developers.openai.com/api/docs/pricing) |
| GPT-6 luna | $0.10 | $0.50 | | same |
| GPT-5 mini | $0.25 | $2.00 | | same |
| **Gemini 2.5 Flash-Lite** | $0.10 | $0.40 | Has a free tier (do not use for children's content). Batch $0.05 / $0.20 | [Google AI Studio pricing](https://aistudio.google.com/docs/pricing) |
| Gemini 3.1 Flash-Lite | $0.25 | $1.50 | Free tier yes | same |
| Gemini 3.6 / 3.8 Flash | $0.75 until 31 Dec 2026, then $1.50 | $3.75, then $7.50 | **Price doubles on 1 Jan 2027** | same |

**Lesson:** prices and model names change fast (a Gemini 2.5 model is already marked deprecated; one Gemini price doubles in six weeks). Build behind a small adapter, never tie the product to one model, and set a monthly spending limit with the provider.

**Local models listed in the official Ollama library (verified):** gemma4 (e2b, e4b), qwen3.5 (0.8b, 2b, 4b), qwen3 (0.6b, 1.7b, 4b), gemma3 (270m, 1b, 4b), llama3.2 (1b, 3b), phi4-mini (3.8b), plus embedding models all-minilm and embeddinggemma. Source: [ollama.com/library](https://ollama.com/library). File sizes: reported only roughly (a 4-bit 3 to 4 billion parameter model is about 2 to 2.5 GB, a rule of thumb from several guides).

## 6. Real open-source projects checked
Stars and licences read from each project's GitHub page on 2026-11-17 (llama.cpp and transformers.js also from GitHub's public API).

| Project | Licence | Stars | What it is | Use for us? |
|---|---|---|---|---|
| [ollama/ollama](https://github.com/ollama/ollama) | MIT | 187.4k | Runs local models on Windows with a local web address | **Optional later**, for a PC with 16 GB+ RAM or a GPU. Not on the pilot computer. |
| [ggml-org/llama.cpp](https://github.com/ggml-org/llama.cpp) | MIT | 135.6k, active this week | The engine under most local runners | Same; too technical for a non-technical founder to manage directly. |
| [huggingface/transformers.js](https://github.com/huggingface/transformers.js) | Apache-2.0 | 16.4k, active | Runs small models (embeddings) inside Node.js, no Python | **Yes, Phase 0:** the 23 MB MiniLM embedding model for "is this answer close in meaning?". Fits our Node app. |
| [UKPLab/sentence-transformers](https://github.com/UKPLab/sentence-transformers) | Apache-2.0 | 19.3k | The standard Python library behind those embedding models | Reference only; use the Node version above. |
| [open-spaced-repetition/ts-fsrs](https://github.com/open-spaced-repetition/ts-fsrs) | MIT | 877 | FSRS review scheduler in TypeScript | **Yes, Phase 0/1:** decides when each fact should be retested. Free, explainable, no AI. |
| [CAHLR/pyBKT](https://github.com/CAHLR/pyBKT) | MIT | 292 | Bayesian Knowledge Tracing (estimating skill from answer histories) | **Not yet:** needs Python and many answers per learner. Revisit with real data. |
| [docling-project/docling](https://github.com/docling-project/docling) | MIT | 70.7k | Turns PDFs into structured text with layout, tables and reading order | **Maybe later** if the pilot shows layout errors dominate. Python 3.10+ and heavy models; not for this computer. |

Found by search but **not opened or verified:** the code for the EDM 2025 short-answer paper (the paper says it is public), `pyt243/ASAG`, `ManikeshK1/Explainable_Summary_Score`. Treat as leads only.

## 7. Costs for 10, 100 and 1,000 learners
**Assumptions (mine; change them and the numbers change):** one learner is one child. Each month: 4 chapters uploaded, 8 quizzes, 4 typed answers and 4 missed answers per quiz. Tokens are estimated at 1.33 per word. Exchange rate ₹94 per dollar (the rupee was about 93.8 to 94.1 in mid-November 2026, reported). Prices are the standard (not batch, not cached) rates above, which is cautious.

| Job | Times a month | Tokens in / out each |
|---|---|---|
| Write questions from a chapter | 4 | 4,600 / 2,000 |
| Judge typed answers by meaning | 32 | 300 / 80 |
| Explain a miss in simple words | 32 | 400 / 150 |
| Look for a misconception | 8 | 1,200 / 300 |
| **Total per learner per month (Full AI)** | | **50,400 in + 17,760 out = 68,160** |

**Full AI (every feature on):**
| Model | Per learner / month | 10 learners | 100 learners | 1,000 learners |
|---|---|---|---|---|
| GPT-5 nano | $0.010 (₹0.9) | $0.10 (₹9) | $0.96 (₹90) | $9.62 (₹905) |
| Gemini 2.5 Flash-Lite (paid tier) | $0.012 (₹1.1) | $0.12 (₹11) | $1.21 (₹114) | $12.14 (₹1,142) |
| **Claude Haiku 5.5** | **$0.014 (₹1.3)** | **$0.14 (₹13)** | **$1.39 (₹131)** | **$13.92 (₹1,308)** |
| GPT-5 mini | $0.048 (₹4.5) | $0.48 (₹45) | $4.81 (₹452) | $48.12 (₹4,523) |
| Claude Sonnet 5.5 | $0.278 (₹26) | $2.78 (₹262) | $27.84 (₹2,617) | $278.40 (₹26,170) |

**Hybrid (AI only where rules cannot):** judge only the ~25% of answers the rules are unsure about, explain the first 2 misses, one misconception check a week. 44,240 tokens a learner.
| Model | Per learner / month | 10 | 100 | 1,000 |
|---|---|---|---|---|
| GPT-5 nano | $0.006 (₹0.6) | $0.06 (₹6) | $0.65 (₹61) | $6.50 (₹611) |
| Gemini 2.5 Flash-Lite | $0.008 (₹0.8) | $0.08 (₹8) | $0.81 (₹76) | $8.10 (₹761) |
| **Claude Haiku 5.5** | **$0.009 (₹0.9)** | **$0.09 (₹9)** | **$0.93 (₹88)** | **$9.32 (₹876)** |
| GPT-5 mini | $0.032 (₹3.1) | $0.32 (₹31) | $3.25 (₹305) | $32.48 (₹3,053) |
| Claude Sonnet 5.5 | $0.186 (₹17.5) | $1.86 (₹175) | $18.64 (₹1,752) | $186.40 (₹17,522) |

**Heavy use (3 times Full AI), 1,000 learners:** nano $29 (₹2,714); Flash-Lite $36 (₹3,425); Haiku $42 (₹3,925); mini $144 (₹13,570); Sonnet $835 (₹78,509).
**Warning:** some models "think" before answering and bill those hidden tokens as output. This can multiply output costs several times. Test with real calls and read the usage figure the provider returns before promising any price.
**Pilot evaluation budget:** generating 10 chapters three ways and grading 300 answers three ways uses about 408,000 tokens in and 132,000 out: **₹7 to ₹10 on a cheap model, about ₹200 on Sonnet.** Treat ₹500 of prepaid credit as ample for the whole research phase.
**Local models:** ₹0 per learner but about 4 to 11 minutes per chapter on this computer, 10 to 27 seconds per answer judged, 19 to 50 seconds per explanation (assumption, at 3 to 8 tokens a second).

**Costs that are not tokens (all assumptions, and much larger than the AI bill):** a teacher's time to review outputs; your time; if you ever host the product for others, servers, backups, support, accounts, parental-consent handling and a lawyer's advice on DPDP and similar rules. At ₹1 to ₹5 per learner per month in AI, the cost of AI is not what decides a price; the cost of trust is.

## 8. Recommended path for a non-technical founder with limited capital
### Phase 0: prove the value at almost no cost (no cloud, no spending)
1. Run the pilot. Collect the teacher checklists. Keep every question a teacher marked wrong (×) and every answer a parent overruled. **These become your test set.**
2. Build a **tiny local meaning matcher** with transformers.js and the MiniLM embedding model, and measure it on the parent overrides: does it accept "rain" for "rainfall" without accepting "Arabian" for "Arabic"? *Accept the idea only if it agrees with parents at least 90% on the overrides and never accepts a wrong answer the teacher marked wrong.* (Build is a later task, not part of this research.)
3. Add FSRS to schedule retests. No spending.
4. **Decision gate:** if the pilot shows parents trust the questions and use the app, go to Phase 1. If not, fix the basics first.

### Phase 1: cheap paid AI behind guardrails (about ₹500 of credit for research)
1. **One adapter** (a small module with one entry point) so the model can be swapped; pick Claude Haiku 5.5 or Gemini 2.5 Flash-Lite **paid tier** first (about the same price; choose by quality on your test set).
2. **Grounding rules:** every question the AI writes must list the sentence numbers it used and quote the answer from them. A program rejects anything whose quote is not found in the book. Explanations may only restate the quoted sentence.
3. **Parent stays in control:** AI questions appear in the existing "Check the quiz" screen marked "AI-written", and are never given to a child until the parent keeps them.
4. **Consent and privacy:** off by default; a clear switch before each upload ("This sends the chapter text, with no names, to <provider> to write questions. It is not kept by default, and is not used to train models, according to the provider."). Send no names, learner codes or file names. Keep no logs of the text.
5. **Budget cap:** set a monthly spending limit with the provider (₹500 at the start), and show an "AI is paused" message instead of failing.
6. **Measure:** teacher checklist on AI-written questions against rule-written ones. *Go on only if at least 95% are accurate and unambiguous, and at least 80% suitable for the class (the same thresholds as the pilot).* Otherwise stay with rules.

### Phase 2: decide on scale (only after Phases 0 and 1)
- Do you want to sell this? Then the question is **hosting, parental consent under India's DPDP rules, accounts and support**, not AI. Get a lawyer's advice, and consider a school or tuition-centre partnership where consent and devices are handled for you.
- A local model on a better computer (16 GB+ RAM or a GPU) can be added later as an **offline option** for families who never want data to leave.

### What not to do
- Do not use free-tier APIs for children's text.
- Do not install local models on the pilot computer.
- Do not let AI alone mark, label a child's misconception, or write facts not in the book.
- Do not pick one provider forever.
- Do not add AI before the pilot says what parents actually need.

## 9. Decisions only you can make
1. Is the next step the pilot (recommended) or building Phase 0 first?
2. May a future version send **chapter text (no names)** to a paid cloud AI, with a parent's switch each time? Or must it stay fully offline?
3. Is the plan a **home tool for your own use and a few families**, or a **product for sale**? (The legal and cost answers differ enormously.)
4. Who will be the **teacher reviewer** whose judgement decides quality?

## 10. What was and was not checked
**Verified this session:** this computer's hardware; official pricing pages for Anthropic, Google and OpenAI; Anthropic's data-retention page; Google's free-tier data-use statement; the official Ollama library and Windows documentation; GitHub pages for seven projects.
**Reported only (search summaries, secondary articles):** CPU-only speeds; DPDP details and dates; the research results on marking and misconceptions; OpenAI's retention period; model file sizes; the exchange rate.
**Not checked:** the quality of any model on your books; actual speed of any model on this CPU; whether any provider's terms allow a product for children's study without extra agreements (read each provider's usage policy for under-18 users before launch); legal compliance.
**Note on tools:** two GitHub lookups I ran through `curl` triggered repeated antivirus prompts; they were stopped in favour of the built-in fetch tool, and no further `curl` requests were made for this research.

## 11. Sources
- Anthropic pricing: https://platform.claude.com/docs/en/about-claude/pricing and data retention: https://platform.claude.com/docs/en/manage-claude/api-and-data-retention
- Google Gemini pricing (redirected from ai.google.dev): https://aistudio.google.com/docs/pricing
- OpenAI pricing: https://developers.openai.com/api/docs/pricing
- Ollama library: https://ollama.com/library; Windows docs: https://docs.ollama.com/windows
- Projects: https://github.com/ollama/ollama · https://github.com/ggml-org/llama.cpp · https://github.com/huggingface/transformers.js · https://github.com/UKPLab/sentence-transformers · https://github.com/open-spaced-repetition/ts-fsrs · https://github.com/CAHLR/pyBKT · https://github.com/docling-project/docling
- Research: https://educationaldatamining.org/EDM2025/proceedings/2025.EDM.short-papers.124/ · https://arxiv.org/pdf/2603.04820v2 · https://www.eedi.com/news/we-benchmarked-llms-against-purpose-built-models-it-wasnt-close
- CPU-only local model test: https://itsfoss.com/testing-local-llms-without-gpu
- India DPDP: https://www.dsci.in/files/content/knowledge-centre/2025/Insight-Brief-on-DPDP-Rules.pdf · https://www.biometricupdate.com/202511/india-notifies-its-sweeping-digital-personal-data-protection-rules
- Rupee rate (mid-November 2026): https://hdfcsky.com/news/rupee-rises-7-paise-to-94-05-against-us-dollar-in-early-trade
