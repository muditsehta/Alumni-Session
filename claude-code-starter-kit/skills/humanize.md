---
description: Humanize AI-generated text to pass as naturally human-written
---

# Humanize Text

Transform AI-generated or AI-sounding text into natural human writing. Eliminates detectable AI patterns while preserving meaning and improving voice.

## Process

**If user provided text directly (e.g., `/humanize [pasted text]`):**
- Humanize the provided text immediately

**If user says `/humanize` with no text:**
- Ask: "Paste the text you want me to humanize."

**If user says `/humanize` and references a file:**
- Read the file, humanize its contents, present the result

## How Detection Works (Know What You're Fighting)

AI detectors measure two things:

1. **Perplexity** — How predictable each word choice is
   - Low perplexity (predictable) = likely AI
   - High perplexity (unexpected choices) = likely human

2. **Burstiness** — How much sentence length and structure varies
   - Low burstiness (uniform) = likely AI
   - High burstiness (varied) = likely human

The goal: increase both perplexity and burstiness while keeping the text clear and readable.

## Step 1: Scan and Flag

Read the text and identify every instance of:

### BANNED Vocabulary

**Verbs:** delve, dive into, leverage, harness, unlock, unleash, navigate, streamline, optimize, foster, cultivate, spearhead, elevate, amplify, supercharge, empower, facilitate, enhance, underscore, underpin, bolster, embark, unravel, utilize

**Adjectives:** crucial, vital, pivotal, essential, robust, seamless, cutting-edge, state-of-the-art, vibrant, dynamic, innovative, groundbreaking, transformative, game-changing, revolutionary, comprehensive, holistic, synergistic, meticulous, unwavering, unparalleled, nuanced, multifaceted, intricate, daunting, poised, exciting

**Nouns (as metaphors):** landscape, realm, tapestry, paradigm, beacon, cornerstone, linchpin, synergy, alignment, ecosystem, journey (non-literal), catalyst, hallmark, testament

**Opening phrases (near-universal AI tells):**
- "In today's [digital age/fast-paced world/competitive environment/rapidly evolving market]"
- "In the realm of..." / "In the world of..."
- "When it comes to..."
- "It's important to note that..." / "It's worth noting that..."
- "Here's the thing..." / "Let me explain..."
- "The reality is..." / "At the end of the day..."
- "Based on the information provided..."
- "Navigating the complexities of..." / "At the forefront of..."

**Transitions (AI overuses these, humans use them sparingly):**
Furthermore, Moreover, Additionally, Consequently, Subsequently, Accordingly, Nevertheless, Nonetheless, Henceforth, Whereby, Thereof, "In conclusion", "In summary", "To wrap up", "First and foremost", "Last but not least", "Moving forward", Indeed, Notably, Therefore, Significantly, Thus

**Filler phrases:**
"It goes without saying", "Needless to say", "As we all know", "It's no secret that", "The fact of the matter is", "At its core", "Simply put", "In essence", "Undoubtedly"

**Business cliches:**
"Take it to the next level", "Think outside the box", "Low-hanging fruit", "Move the needle", "Deep dive", "Synergize", "Best practices", "Value proposition"

### BANNED Structures

- **"Not X, but Y"** — "It's not about working harder. It's about working smarter." AI loves binary contrasts. Humans make direct statements.
- **Strict rule of three** — AI mechanically groups into threes. Use 2, 4, or 5 items instead.
- **Broetry** — Every line is one sentence for artificial drama. Mix single lines with actual paragraphs.
- **Arrow bullets** — Humans almost never write with arrow symbols in natural text.
- **Participial phrase endings** — "-ing" endings appear 2-5x more in AI text. "The tool analyzes data, revealing key insights" should be two sentences.
- **"From X to Y" ranges** — "From startups to enterprises" is formulaic. Be specific about who you mean.
- **Colon-heavy titles** — AI uses colons in titles ~100% of the time vs ~30% for humans.
- **Uniform paragraph length** — Every paragraph being 3-4 sentences is an AI signature. Vary from 1 to 6.
- **Uniform sentence length** — AI averages 18-22 words per sentence with consistent SVO structure. Humans mix 4-word fragments with 30-word run-ons.
- **Overly long conclusions** — AI conclusions repeat what was already said. End decisively.

### BANNED Punctuation Patterns

- **Em dashes** — "The ChatGPT dash." GPT-4 uses them 10x more than GPT-3.5. Maximum 1 per piece. Zero is often better. Use commas, parentheses, or periods.
- **Excessive colons** — Max 1 per section. Use other constructions.
- **Semicolon strings** — "Research matters; citations build trust; credibility compounds." Use periods or conjunctions.
- **Bold overload** — Bold nothing, or bold ONE key phrase. AI bolds randomly and excessively.
- **Perfect Oxford comma** — AI uses it every time. Humans vary.

## Step 2: Rewrite

Replace every flagged element. But don't just swap words mechanically. Rewrite for genuine human voice:

### REQUIRED Human Elements (Every Output Must Include)

1. **Contractions** — don't, won't, can't, we've, I'm, you're, they're, it's, that's, isn't, aren't. Humans use these constantly. AI often doesn't.

2. **"And" or "But" sentence starters** — Humans do this all the time. AI avoids it. Start some sentences with "And" or "But."

3. **Sentence fragments** — For emphasis. Like this. Or this one. AI writes complete grammatical sentences. Humans don't always.

4. **Dramatic sentence length variation** — Mix 4-word sentences with 25-word ones. AI stays uniform at 15-20 words. The contrast between a short punch and a longer, more flowing explanation creates natural rhythm that detectors can't flag.

5. **Paragraph length variation** — Some 1-sentence paragraphs. Some 5-sentence paragraphs. Based on content, not template.

6. **Specific details** — Real names, exact numbers, particular dates, concrete contexts. AI defaults to generic examples. "Emily" and "Sarah" appear in 60-70% of AI-generated names.

7. **Direct opinions** — State positions without hedging. Drop "generally," "typically," "in most cases," "it depends." When warranted, just say what you mean.

8. **Rhetorical questions** — Natural in human writing, underused in AI. "But does it actually work?" "Why does this matter?"

9. **Intentional informality** — Conversational asides, casual phrasing, the occasional rule broken for effect. AI produces "too perfect" grammar.

10. **Break the rule of three** — If there are exactly three items in a list, add a fourth or remove one.

## Step 3: Verify

### Self-Check Checklist

Vocabulary:
- [ ] Zero words from any banned list
- [ ] No "In today's..." opening
- [ ] No formal transitions overused by AI

Structure:
- [ ] No "Not X, but Y" constructions
- [ ] Rule of three broken (no list of exactly 3)
- [ ] No arrow bullets
- [ ] No pure broetry
- [ ] No participial phrase endings

Punctuation:
- [ ] Em dashes: 0-1 total
- [ ] Colons: 0-1 per section
- [ ] No semicolon strings
- [ ] Minimal or no bold

Human elements:
- [ ] Contractions used naturally throughout
- [ ] At least one "And" or "But" starter
- [ ] Sentence lengths vary 3x+ (shortest to longest)
- [ ] Paragraph lengths vary
- [ ] Specific details present
- [ ] Direct opinion expressed
- [ ] Some intentional informality

### The Ultimate Test

> "Will someone reading this think 'a human wrote this' without any doubt?"

Read it out loud. Does it flow like speech? Or does it flow like a document?

## Step 4: Output

Present the humanized text in a clean code block, ready to copy-paste.

If the original text had significant issues, briefly note what was changed (2-3 sentences max, not a detailed changelog).

## Platform-Specific Notes

If the user mentions the platform, apply additional rules:

**LinkedIn:**
- No "I'm humbled/excited to announce"
- No ending with lone "Agree?" or "Thoughts?"
- No pure broetry structure
- Write in mixed paragraphs, not all single lines

**X/Twitter:**
- No engagement bait ("Like if you agree!")
- No hashtag stuffing
- No formulaic thread hooks
- Allow personality and rough edges

**Email/Blog:**
- Avoid "I hope this email finds you well"
- No "In conclusion" summaries
- Cut filler ruthlessly
- Keep the writer's actual voice
