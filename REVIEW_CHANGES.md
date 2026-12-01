# Review changes: version 1.2 (4) to (8)

This lists how version 1.2 (build 4, content version 4, and build 5, content version 5, which completes FA-054) responds to the independent clinical review of build 3 (29 November 2026). The review had 21 items: findings FA-041 to FA-060, FA-036 (illustrations) and a recommendation for the CPR rhythm trainer.

Every content change below is in `SkipperFirstAid/Resources/content_en.json`. Lessons are referred to by id; `qr.*` are quick-reference cards and `q*` are quiz questions. Each correction was checked against the actual lesson, card and question text, not only against the change register.

Lesson content is in English only. The other 15 languages show the English lessons with a notice, so the content corrections need no translation in this version.

## Build 8 (content version 8): technical review of build 7

The independent clinical review of build 7 gave a conditional pass. Build 8 makes the corrections below by pattern. Every changed item awaits the reviewer's acceptance, and the reviewer's independent audit of all illustrations, quiz answers and findings is still outstanding.

| Item | Severity | Build 8 | Where |
|---|---|---|---|
| FA-061 Re-entry after carbon monoxide | Critical | Do not re-enter until the source has been isolated safely and the atmosphere confirmed safe by a competent person using appropriate equipment; ventilation alone does not establish safety. Hatches opened and sources stopped only from a safe position or without entering | medical.co, scenarios.co, qr.co, q53 |
| FA-062 Rescuer protection | Major | Protect yourself from chemical exposure; ventilate from a safe position; do not enter a potentially hazardous atmosphere without training and protective equipment. Irrigation unchanged (accepted) | burns.chemical, medical.co, scenarios.co, qr.co |
| A1 Emergency numbers | Major | In the UK, 999 or 112 and ask for the Coastguard; elsewhere, local maritime rescue; VHF 16 first where available | cpr.adult, help.calls, qr.radio, emergency banner and home screen (16 languages) |
| FA-064, FA-067 Illustrations | | Adult CPR redrawn with the rescuer kneeling; new child CPR and wound-packing illustrations (13 in total) | cpr.adult, children.cpr, bleeding.control |

`tools/check.py` now requires every 999 or 112 to mention both the Coastguard and the UK, and exactly 13 illustrations, all used.

## Build 7 (content version 7): technical review of build 6

The independent clinical review of build 6 gave a conditional pass with targeted corrections. Build 7 makes them across all content, by pattern rather than only at the locations listed. Developer corrections are not acceptance: every changed item awaits the reviewer's acceptance.

| Item | Severity | Build 7 | Where |
|---|---|---|---|
| FA-061 Confined spaces | Critical | Never enter a suspected toxic or oxygen-deficient compartment to rescue; ventilation alone does not establish safety; rescue from outside; entry only by trained, equipped rescuers; ignition sources; load-rated lifting, no "take your time" | assessment.confined, medical.co, scenarios.co, qr.co, q73 |
| FA-062 Chemical burns | Major | Skin and eye separated: about an hour of running water on skin, at least 20 minutes for eyes and keep going; pain is not the endpoint; dry powder; unknown chemicals; hydrofluoric acid | burns.chemical, qr.burns, q43 |
| A1 Calling 999 or 112 | Clarification | Ask for the Coastguard every time | cpr.adult, help.calls, qr.radio, home screen (16 languages) |
| A5 to A8 Drowsy is not unresponsive | Clarification | Drowsy but responding: watch airway and breathing, nothing by mouth unless fully alert, urgent advice. Unresponsive: check breathing, CPR or recovery position | medical.diabetes, qr.hypo, medical.stroke, scenarios.co, medical.poisoning, q33 |
| FA-066 Temperature | Major | "Warm and calm" is now "Temperature and calm" | bleeding.shock |
| FA-064, FA-067 Illustrations | Minor | Each image checked against the reviewer's criteria; adult CPR redrawn with the hands on the centre of the chest | Adult CPR illustration |
| Quiz | | All 73 questions traced to a supporting sentence; q50 narrowed to "fully alert and able to swallow" | q50 |

`tools/check.py` and a unit test now also fail on "until the space is ventilated", "until the boat is ventilated", "while pain", "if still painful", "recovery position if drowsy", "drowsy: recovery", "take your time" in the confined-spaces lesson, and any 112 or 999 without the Coastguard.

## Build 6 (content version 6): independent clinical review, round 4

The review of build 5 found that some earlier findings were still open in places the report had not listed. In build 6 every finding is fixed by pattern across all content (lessons, steps, callouts, key facts, quiz prompts, options and explanations, cards, scenarios and illustrations), not only at the listed locations. FA-001 to FA-060 were re-verified the same way. `tools/check.py` and a unit test now fail on wording that makes CPR wait for a call, on "larger than a coin", and on "two fingers" in the choking lesson or card.

| Item | Severity | Status | Where |
|---|---|---|---|
| FA-041 CPR never waits for a call | Critical | Applied by pattern | q4, q32, q36, cpr.adult, cpr.choking-adult, medical.poisoning, qr.choking |
| FA-046 Breathing check before the recovery position | Critical | Same pattern fixed in four more places | medical.diabetes, qr.hypo, medical.stroke, scenarios.co |
| FA-061 Collapse in an enclosed compartment: do not go in | Critical | Applied | assessment.confined (step and "Commercial vessels" callout), medical.co, scenarios.co, qr.co, new question q73 |
| FA-062 Chemical burns: irrigation and escalation | Major | Applied | burns.chemical, qr.burns, q43 |
| FA-063 Choking card: adult and paediatric sequences separate | Major | Applied | qr.choking (six points) |
| FA-064 Infant choking: two-thumb encircling chest thrusts | Major | Applied | children.choking, q61, choking illustration redrawn |
| FA-065 Persistent obstruction: emergency help at once | Major | Applied | cpr.choking-adult, children.choking, scenarios.child-choking |
| FA-066 Keep warm, unless overheated | Major | Applied | assessment.secondary, bleeding.shock, qr.bleeding, medical.sepsis-abdomen, scenarios.wave-impact |
| FA-067 Illustration detail and positioning | Minor | Awaiting itemised list | Only the choking baby panel changed in this build (FA-064) |

The full register (FA-001 to FA-067, with the before and after text of every change) and the open questions for the reviewer are in the build 6 review pack. Wording that had to be composed from approved sentences, rather than given, is marked there for confirmation.

## Build 4 and 5 summary

| Item | Severity | Status |
|---|---|---|
| FA-036 Illustrations | Recommendation | Applied |
| FA-041 Lone responder and the call for help | Critical | Applied |
| FA-042 Structured ABCDE for a responsive casualty | Major | Applied |
| FA-043 Recovery position after trauma | Major | Applied |
| FA-044 Open chest wound | Critical | Applied |
| FA-045 Poisoning: no "trivial amount" | Major | Applied |
| FA-046 Alcohol and drowsiness | Critical | Applied |
| FA-047 Secondary survey must not delay care | Major | Applied |
| FA-048 Mayday and Pan-Pan criteria | Major | Applied |
| FA-049 Sepsis red flags | Critical | Applied |
| FA-050 Abdominal pain in possible pregnancy | Enhancement | Applied |
| FA-051 Seasickness and skipper incapacitation | Major | Applied |
| FA-052 Serious bleeding equipment | Major | Applied |
| FA-053 AED carriage | Improvement | Applied |
| FA-054 Category C medical stores | Verification | Applied (verified against MSN 1905 on GOV.UK, 1 Dec 2026) |
| FA-055 Seriously ill child | Major | Applied |
| FA-056 Ibuprofen and dehydrated children | Major | Applied |
| FA-057 Lifejackets for children | Major | Applied |
| FA-058 Infant compressions and AED | Major | Applied |
| FA-059 Tourniquet on the bleeding card | Major | Applied |
| FA-060 One-minute breathing check | Major | Applied |
| CPR rhythm trainer | Recommendation | Applied |

## Items

### FA-036 Illustrations
**Asked:** accurate illustrations for the primary survey, airway opening, recovery position (including confined spaces), adult and infant CPR, AED pad placement, choking, bleeding control, tourniquets, auto-injectors and casualty insulation.
**Applied:** 11 illustrations (1200 × 800) in `SkipperFirstAid/Resources/Assets.xcassets/Illustrations`: `primary-survey`, `airway`, `recovery-position`, `cpr-adult`, `cpr-infant`, `aed-pads`, `choking`, `bleeding`, `tourniquet`, `auto-injector`, `insulation`. Lessons name them in a new optional `images` field (`Models/Content.swift`). They appear under the lesson intro (`Views/LearnViews.swift`), and tapping one opens it full screen with pinch zoom. The lessons that use them are assessment.primary, assessment.recovery, cpr.adult, cpr.aed, cpr.choking-adult, cold.recovery, cold.hypothermia, bleeding.control, medical.anaphylaxis, children.cpr and children.choking. `tools/check.py` and a unit test check that every image named in the content exists.
**Not applied:** the illustrations contain English text, including in the other 15 languages. The reviewer has not yet validated each image.

### FA-041 Lone responder and the call for help
**Asked:** do not put radio distress before CPR without a limit. Delegate communications where possible, raise the alarm promptly with whatever is to hand, use hands-free, and avoid delaying lifesaving care. Align the card and quizzes.
**Applied:** assessment.scene (new lesson, "Call early" and the "Alone or short-handed" callout), assessment.primary ("Unresponsive: get help moving"), cpr.adult ("Call for help"), children.cpr ("Call early"), qr.unresponsive, qr.child-cpr, q32.

### FA-042 Structured ABCDE for a responsive casualty
**Asked:** teach ABCDE after immediate threats, treat problems as they are found and reassess. Keep the separate cardiac arrest branch.
**Applied:** assessment.primary (new step "Responsive: ABCDE"; the unresponsive and not-breathing steps are unchanged in order), the primary survey illustration, q64.

### FA-043 Recovery position after trauma
**Asked:** an explicit trauma exception. Do not routinely roll trauma casualties who are breathing normally. Make the 30-minute turning advice conditional.
**Applied:** assessment.recovery ("Trauma: do not roll routinely", "If you must roll an injured casualty", and "Long periods on their side" now applies only when it is safe to move them and never to an injured casualty), assessment.primary ("Breathing normally"), q3, q65.

### FA-044 Open chest wound
**Asked:** leave the wound exposed by default; a vented or non-occlusive dressing is only for trained responders. Control bleeding without blocking airflow, and seek emergency help.
**Applied:** injuries.chest-abdomen ("Open chest wound"), q48.

### FA-045 Poisoning: no "trivial amount"
**Asked:** remove the "trivial amount" threshold. Get prompt advice for suspected harmful swallowing or overdose, even without symptoms. Nothing to make them sick, and no food or drink unless advised.
**Applied:** medical.poisoning ("Get advice promptly"), q66.

### FA-046 Alcohol and drowsiness
**Asked:** drowsiness after alcohol is not an automatic reason for the recovery position. Check response and breathing first, start CPR if breathing is not normal, and consider head injury, low blood sugar and other causes.
**Applied:** medical.poisoning ("Alcohol"), q67.

### FA-047 Secondary survey must not delay care
**Asked:** the secondary survey and scheduled observations must not delay treatment or evacuation. Reassess unstable casualties continuously, and do not move a suspected spinal casualty just to check the back.
**Applied:** assessment.secondary ("Never delay treatment", "Head-to-toe", "Observations").

### FA-048 Mayday and Pan-Pan criteria
**Asked:** replace ambiguous wording with criteria. Mayday for grave and imminent danger needing immediate help, Pan-Pan for urgent situations that are not immediately life-threatening, and escalate if the casualty gets worse.
**Applied:** help.calls (Mayday and Pan-Pan defined by these criteria), injuries.spinal, injuries.fractures, medical.heart, medical.stroke, help.incapacitation, qr.heart-stroke, and the scenarios scenarios.skipper-heart and scenarios.wave-impact.

### FA-049 Sepsis red flags
**Asked:** sepsis red flags need immediate emergency assistance, not just radio advice or considering a diversion. Make the difference explicit.
**Applied:** medical.sepsis-abdomen ("Red flags: Mayday" separated from "Possible infection without red flags"), q68.

### FA-050 Abdominal pain in possible pregnancy
**Asked:** severe abdominal pain in someone who could be pregnant, especially with bleeding, faintness or collapse, triggers emergency assistance.
**Applied:** medical.sepsis-abdomen ("Possible pregnancy"), q69.

### FA-051 Seasickness and skipper incapacitation
**Asked:** add inability to keep fluids down, reduced responsiveness and the risk of inhaling vomit. Link skipper incapacitation to handing over command and a safe diversion. Keep removal from safety-critical duties.
**Applied:** environment.seasickness ("When it becomes serious", "If the skipper is affected", "Off duty" kept).

### FA-052 Serious bleeding equipment
**Asked:** choose serious bleeding equipment by onboard hazards and rescue delay, not just distance offshore, and include training.
**Applied:** kit.contents ("Serious bleeding equipment").

### FA-053 AED carriage
**Asked:** base the decision to carry an AED on crew risk, remoteness and time to defibrillation, not vessel size or age.
**Applied:** kit.contents ("AED").

### FA-054 Category C medical stores
**Asked:** check the exact current MCA notice, category boundaries, exceptions and how it applies to coded vessels. Do not present Category C as a universal statutory requirement.
**Applied:** verified against MSN 1905 on GOV.UK, 1 Dec 2026. kit.category-c and q59 cite the notice as MSN 1905 (M+F), with no amendment number, also in the lesson sources. Category C is "very close to shore", which the MCA interprets as within 60 nautical miles of a safe haven, and the owner or skipper assesses voyages under 60 miles. The lesson keeps "not a universal requirement": non-commercial pleasure vessels not manned by professional crews are excluded, leisure boats are not required to carry these stores, and vessels under a code of practice may have their own requirements. The content gives no Category B distance; it says only "a set distance of a port with adequate medical facilities" and points to the current notice. Shipped in 1.2 (5), content version 5.

### FA-055 Seriously ill child
**Asked:** separate emergency red flags from urgent advice. Add a fever of 39 °C or more at 3 to 6 months as an urgent assessment trigger. Keep the non-blanching rash and breathing red flags.
**Applied:** children.ill ("Emergency: Mayday", "Urgent advice", "Babies"), qr.child-ill.

### FA-056 Ibuprofen and dehydrated children
**Asked:** avoid ibuprofen in dehydrated children, check age, weight, formulation and contraindications, and do not imply all products have the same dose.
**Applied:** children.ill ("Fever"), children.safety ("Medicines"), q71.

### FA-057 Lifejackets for children
**Asked:** a buoyancy aid is not a lifejacket. Specify a correctly fitted lifejacket for children, with a crotch strap where designed, and continuous supervision.
**Applied:** children.safety ("Lifejackets"), q72.

### FA-058 Infant compressions and AED
**Asked:** prefer the two-thumb encircling technique for infants where feasible (the card said two fingers only), and add the adult-mode AED fallback to the card.
**Applied:** children.cpr ("Compressions", "AED"), qr.child-cpr, q70, and the infant CPR illustration.

### FA-059 Tourniquet on the bleeding card
**Asked:** the card should say to place the tourniquet above the wound and not over a joint, tighten until bleeding stops, record the time and never loosen it, matching the lesson.
**Applied:** qr.bleeding, and the tourniquet illustration.

### FA-060 One-minute breathing check
**Asked:** restrict the one-minute breathing check to suspected severe hypothermia, not ordinary unresponsiveness or drowning, and do not delay CPR otherwise.
**Applied:** cold.hypothermia ("Severe hypothermia"), qr.cold, q2, q38.

### CPR rhythm trainer
**Asked:** keep 110 a minute; the breath pause should allow two effective 1-second breaths without unnecessary interruption; the trainer must not imply the adult sequence applies unchanged to drowning or children.
**Applied:** the timing is unchanged at 110 a minute and 30 compressions, with a 6-beat breath pause of about 3.3 seconds. It is now defined in `RhythmPlan` (`Views/InfoViews.swift`) and measured by `RhythmTrainerTests`. A note under the trainer reads: "Adult rhythm. After drowning, start with 5 rescue breaths. For children and babies, see the Children module." It is the `trainer.note` string in all 16 languages (`tools/ui_strings`).
**Not applied:** the 15 non-English translations of the note are machine-assisted and marked `NEEDS NATIVE REVIEW` in their files.

## Also changed in this version

- The hidden `sources` field on each lesson no longer names training organisations. It is metadata for the review and is not shown in the app.
- Tests cover the new content counts (12 modules, 68 lessons, 72 questions, 16 cards, content version 4), the illustrations, the trainer timing, and a UI journey in English, Greek, German and Arabic. The journey opens the primary survey illustration, Children › CPR and the Choking card on iPhone and iPad.

This version still needs the reviewer to accept build 8 before it is submitted for App Review.
