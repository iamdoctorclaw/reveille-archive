# REVEILLE — The Alarm That Judges You

*Product Planning Doc — February 3, 2026*

---

## What Makes CARROT Work (And How We Beat It)

### The CARROT Formula

Brian Mueller nailed these things:

1. **Two Apps in One** — Entertainment + best-in-class utility
   - "There are basically two apps here. One is an entertainment app. The other is a professional weather app. I wanted both."
   - Lesson: **Personality is not a substitute for function. It's a multiplier.**

2. **Personality from Real Life** — His jokes come from his mom, sister, and wife constantly roasting each other
   - "Every time my wife says something funny, I write it down"
   - Lesson: **Write from real relationships, not sitcom tropes**

3. **Customizable Intensity** — Professional → Friendly → Snarky → Overkill slider
   - Users control how much abuse they want
   - Lesson: **Let users dial it up/down — not everyone wants MAX SNARK**

4. **Timely Updates** — Mueller updates jokes for current events, cultural moments
   - Keeps app feeling alive and aware
   - Lesson: **Content updates = retention**

5. **Simple Visual = Memorable** — The red HAL-like eye wasn't genius, it was "the extent of what I could do in Core Animation"
   - Constraint bred iconic design
   - Lesson: **Simple, distinctive visual identity beats complex**

6. **Discovery/Unlock System** — Achievements, Easter eggs, secret locations
   - Gives reasons to keep exploring
   - Lesson: **Hidden content creates delight and word-of-mouth**

### CARROT's Weaknesses (From Reddit)

- Android version sucks (iOS-first, Android afterthought)
- Weather accuracy complaints (data source issues)
- Some features buggy
- Subscription fatigue — some users hate recurring cost

### Our Edge Over CARROT

| CARROT | REVEILLE |
|--------|----------|
| Weather = checked once/day | Alarm = GUARANTEED daily use |
| Passive viewing | Active engagement (challenges) |
| Mood depends on weather | Mood depends on YOUR behavior |
| Static at open | Dynamic interaction every morning |

---

## The Competition: Alarmy

**The numbers:**
- 65M+ downloads
- $11.21M revenue (2021)
- $500K/month currently
- 292% growth over 3 years

**What Alarmy does right:**
- Wake-up challenges (math, photo, shake, barcode)
- Forces you to actually get up
- Freemium + ads + premium works

**What Alarmy lacks:**
- Zero personality
- No character or story
- Purely functional
- No emotional connection
- No reason to ENJOY it

**The gap:** Alarmy proved the market. We add the soul.

---

## Psychology of Waking Up

From NIH research on wake-up tasks:

1. **Sleep Inertia** — The groggy fog after waking limits motivation and ability
   - Wake-up tasks help ESCAPE this state
   - The challenge isn't punishment — it's a brain boot sequence

2. **Key Factors for Morning Behavior Change:**
   - Waking up on time (obvious)
   - Escaping sleep inertia (the challenge)
   - Quickly starting desired behavior (the momentum)

3. **Theory of Planned Behavior** — Intent + ability + trigger = action
   - Our app IS the trigger
   - Challenge provides the activation energy

4. **Morning emotions affect the whole day**
   - Starting with accomplishment (beat the alarm) sets positive tone
   - Starting with humor/engagement beats dread

---

## Product Design: REVEILLE

### Core Concept

**An AI drill sergeant (or other character) that roasts you for snoozing, celebrates when you rise, and tracks your "discipline score" over time.**

The alarm isn't an enemy — it's a tough-love coach.

### Character Design

**Primary: The Sergeant**
- Harsh but fair military motivation
- "RISE AND SHINE, RECRUIT. The enemy called, they're already at the gym."
- "SNOOZE BUTTON?! In MY unit?! That's 10 verbal pushups."
- "0600. You're vertical. Acceptable. Don't let it go to your head."

**Unlockable/Premium Characters:**
- **Passive-Aggressive Mom** — "No, it's fine. Sleep in. I'll just sit here in the dark."
- **Disappointed Teacher** — "I expected more from you. We all did."
- **Unhinged Cheerleader** — "OH MY GOD YOU'RE AWAKE!!! THIS IS THE BEST DAY!!!"
- **Robot Overlord** — HAL/GLaDOS vibes, cold and calculating
- **Chill Surfer** — "Duuude... the waves are waiting... or whatever, sleep more I guess"

### Personality Slider

| Level | Style |
|-------|-------|
| 1 - Gentle | Encouraging, light teasing |
| 2 - Moderate | Standard snark, mild roasts |
| 3 - Savage | No mercy, brutal honesty |
| 4 - Unhinged | Chaotic, absurdist, dark humor |

### Wake-Up Challenges

Steal what works from Alarmy, add personality:

| Challenge | Difficulty | Personality Hook |
|-----------|------------|------------------|
| Math problems | Easy-Hard | "Solve this or remain in ignorance" |
| Shake phone | Medium | "Shake like your dignity depends on it" |
| Photo match | Hard | Sergeant demands photo of coffee maker/bathroom |
| QR code scan | Hard | "Report to checkpoint BRAVO (your bathroom)" |
| Walk steps | Variable | "20 steps. That's basically a marathon for you." |
| Memory game | Medium | "Let's see if your brain survived the night" |

### The Discipline Score

Track user behavior over time:

- **On-time wake-ups** = +points
- **First-alarm success** = bonus
- **Snooze hits** = -points
- **Challenge completion speed** = bonus

Weekly/monthly reports with commentary:
- "Week 3: 4 snoozes. We're not mad, just disappointed."
- "You've achieved 'Functional Human' status. Don't celebrate yet."

### Achievements System

| Achievement | Unlock |
|-------------|--------|
| **Early Bird** | Wake before 6am 7 days straight |
| **Snooze Addict Recovery** | 2 weeks no snooze |
| **The Machine** | 30-day first-alarm streak |
| **Weekend Warrior** | Wake same time Sat/Sun as weekdays |
| **Math Wizard** | 100 math challenges completed |
| **Disappointment** | Hit snooze 5x in one morning |

Achievements unlock new quips, characters, sounds.

---

## Content Strategy

### Writing Guidelines

1. **Punch UP, not down** — Roast the behavior (snoozing), not the person
2. **Absurdist > mean** — "The sun filed a complaint. You're making it wait."
3. **Vary the energy** — Some days gentle, some days savage (based on streak)
4. **Timely hooks** — Monday jokes, Friday energy, seasonal content
5. **Short and snappy** — Max 2 sentences per quip

### Content Volume

**MVP Launch:**
- 50 wake-up quips (success)
- 30 snooze roasts
- 20 challenge intros
- 10 achievement unlocks
- = 110 pieces of content minimum

**Post-Launch Cadence:**
- 10-20 new lines monthly
- Seasonal packs (Halloween, holidays)
- Topical updates for major events

---

## Monetization

### Pricing Strategy (CARROT Model)

**Free Tier:**
- 3 alarms
- 1 character (Sergeant)
- Basic challenges (math, shake)
- Limited quips (20)
- Ads between sessions (non-intrusive)

**Premium ($4.99 one-time):**
- Unlimited alarms
- All characters
- All challenges
- Full quip library (200+)
- No ads
- Stats & streaks
- Personality slider

**Premium+ ($9.99/year subscription):**
- Quarterly content packs
- Custom alarm sounds
- Widget support
- Apple Watch app
- Priority feature requests
- Early access to new characters

### Revenue Projections

**Conservative Year 1:**
| Metric | Number |
|--------|--------|
| Downloads | 50,000 |
| Premium conversion | 15% (7,500) |
| Premium revenue | $37,425 |
| Subscription conversion | 10% of premium (750) |
| Subscription revenue | $7,493 |
| **Total Year 1** | **~$45,000** |

**If Viral (CARROT-style PR):**
- 200K+ downloads
- $150K-$300K Year 1

---

## Technical Architecture

### Platform
- **iOS first** (higher ARPU, better notification reliability)
- **SwiftUI** for modern, clean implementation
- **Swift 6** with strict concurrency

### Key Components

```
┌─────────────────────────────────────────┐
│              REVEILLE                   │
├─────────────────────────────────────────┤
│  UI Layer (SwiftUI)                     │
│  - Alarm list view                      │
│  - Challenge views                      │
│  - Character animations                 │
│  - Stats dashboard                      │
├─────────────────────────────────────────┤
│  Content Engine                         │
│  - Quip selection (context-aware)       │
│  - Character voice/tone                 │
│  - Achievement tracking                 │
├─────────────────────────────────────────┤
│  Alarm Manager                          │
│  - Local notifications                  │
│  - Snooze handling                      │
│  - Challenge routing                    │
├─────────────────────────────────────────┤
│  Data Layer (SwiftData)                 │
│  - User stats                           │
│  - Alarm configs                        │
│  - Unlocks/achievements                 │
├─────────────────────────────────────────┤
│  StoreKit 2                             │
│  - IAP                                  │
│  - Subscription management              │
└─────────────────────────────────────────┘
```

### Challenges Implementation

| Challenge | Tech Required |
|-----------|---------------|
| Math | Simple random generation |
| Shake | Core Motion |
| Photo match | Camera + basic image comparison |
| QR scan | AVFoundation |
| Walk steps | Core Motion pedometer |
| Memory | Custom UI game |

---

## Development Timeline

### Phase 1: Foundation (Week 1-2)
- [ ] Project setup, architecture
- [ ] Basic alarm functionality
- [ ] Local notifications working
- [ ] Simple UI skeleton
- [ ] Snooze tracking

### Phase 2: Personality (Week 3-4)
- [ ] Sergeant character integration
- [ ] Quip engine (context-aware selection)
- [ ] Challenge system (math + shake)
- [ ] Basic animations
- [ ] Sound design

### Phase 3: Polish (Week 5-6)
- [ ] All MVP challenges
- [ ] Achievement system
- [ ] Stats dashboard
- [ ] In-app purchase integration
- [ ] TestFlight beta

### Phase 4: Launch (Week 7)
- [ ] App Store optimization
- [ ] Press kit / screenshots
- [ ] Launch day PR push
- [ ] Monitor & hotfix

---

## Launch Strategy

### App Store Optimization
- **Name:** REVEILLE - Alarm Clock
- **Subtitle:** "The Alarm That Judges You"
- **Keywords:** alarm, wake up, morning, funny, sarcastic, challenge

### PR Angle
- "The CARROT Weather of alarm clocks"
- "An alarm clock that roasts you for hitting snooze"
- Targets: Cult of Mac, 9to5Mac, The Verge, Product Hunt

### Social
- TikTok clips of morning roasts (huge potential)
- Twitter/X one-liners from the Sergeant
- Reddit seeding in r/apps, r/productivity, r/GetOutOfBed

---

## Success Metrics

### Week 1
- 5,000+ downloads
- 4.5+ star rating
- < 2% crash rate

### Month 1
- 20,000+ downloads
- 10% premium conversion
- Press coverage (1+ major outlet)

### Month 3
- 50,000+ downloads
- Stable 15% conversion
- Feature request pipeline active

---

## Open Questions

1. **Name:** Is "REVEILLE" too military/obscure? Alternatives?
   - SERGEANT (too generic?)
   - RISE (too bland?)
   - WAKEUP CALL (too long?)
   
2. **Character first:** Stick with Sergeant or offer character choice from start?

3. **Profanity:** Allow opt-in swearing for adults? (CARROT has this toggle)

4. **Android timeline:** How soon after iOS launch?

---

## Next Steps

1. **Lock the name**
2. **Write 50 quips** — personality is the product
3. **Design the character** — simple, iconic, memorable
4. **Start building** — Week 1 tasks

---

*Let's make mornings hurt so good.* 🎺
