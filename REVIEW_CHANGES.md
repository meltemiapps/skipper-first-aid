# Review changes: version 1.2 (4) to (12)

This lists how version 1.2 (build 4, content version 4, and build 5, content version 5, which completes FA-054) responds to the independent clinical review of build 3 (29 November 2026). The review had 21 items: findings FA-041 to FA-060, FA-036 (illustrations) and a recommendation for the CPR rhythm trainer.

Every content change below is in `SkipperFirstAid/Resources/content_en.json`. Lessons are referred to by id; `qr.*` are quick-reference cards and `q*` are quiz questions. Each correction was checked against the actual lesson, card and question text, not only against the change register.

Lesson content is in English only. The other 15 languages show the English lessons with a notice, so the content corrections need no translation in this version.

## Build 12 (content version 12): independent review of build 11

The independent clinical review of build 11 resolved both build 10 findings and accepted:
- the Category C medicines wording;
- the carbon monoxide emergency-call wording;
- A-1 to A-3 (the q59 wording, the "When it applies" sentence and the new carbon monoxide card point).

It raised one new major consistency finding, the heatstroke cooling time, and suggested two precision edits: the Q59 stem and the Category C definition. Build 12 makes them. **Every item in this section is awaiting reviewer acceptance; none is closed.**

| Item | Location | New text | Status |
|---|---|---|---|
| Heatstroke (major) | environment.heat, step "How long" | If you cannot measure core temperature, cool actively for up to 15 minutes, or until the neurological symptoms resolve if that happens sooner. Then reassess and continue cooling as needed during transfer. | Awaiting reviewer acceptance |
| Heatstroke, same rule | q55 explanation | If you cannot measure core temperature, cool actively for up to 15 minutes, or until the neurological symptoms resolve if that happens sooner. Then reassess and continue cooling as needed during transfer. Not in the sea. | Awaiting reviewer acceptance |
| Heatstroke, same rule | q55 option 2 (keyed answer) | Up to 15 minutes, or until confusion clears if sooner, then reassess | Awaiting reviewer acceptance |
| Heatstroke, same rule | q28 explanation | Confusion, a fit or collapse in a hot person means heatstroke, even if sweating. Cool first: up to 15 minutes, or until confusion clears if sooner, then reassess. | Awaiting reviewer acceptance |
| Heatstroke, same rule | scenarios.heatstroke, step "Casualty care" | Strip, soak continuously and fan, cold packs, nothing by mouth while confused; cool for up to 15 minutes, or until confusion clears if sooner, then reassess and keep cooling as needed during transfer. | Awaiting reviewer acceptance |
| Heatstroke, same rule | qr.heat, point 3 | Cool up to 15 minutes, or until confusion clears if sooner. Reassess; keep cooling as needed during transfer. | Awaiting reviewer acceptance |
| Q59 | q59 prompt | How does the MCA interpret very close to shore for Category C medical stores? | Awaiting reviewer acceptance |
| Q59 | q59 options (answer index unchanged) | (a) Within sight of land / (b) With 60 nautical miles from a safe haven as the outer limit; the owner or skipper still assesses / (c) Any voyage shorter than 24 hours / (d) Inland waters only | Awaiting reviewer acceptance |
| Category C definition | kit.category-c, step "When it applies" | In the UK, the MCA notice on ships' medical stores, MSN 1905 (M+F) Amendment 5, sets categories for vessels it applies to. Category C covers harbour vessels, boats and craft staying very close to shore or with no cabin accommodation other than a wheelhouse. For very close to shore, the MCA sets 60 nautical miles from a safe haven as the outer limit. Distance alone does not qualify a vessel: within that limit, the owner or skipper still assesses whether it counts as very close to shore. Survival craft also carry Category C kits. It is not a universal requirement: non-commercial pleasure vessels not manned by professional crews are excluded, and small commercial vessels working under a code of practice may have their own medical requirements. | Awaiting reviewer acceptance |

`tools/check.py` now also fails on "at least 15 minutes" or "cool at least 15" anywhere, and requires "up to 15 minutes" in every heatstroke item and the wheelhouse alternative in the Category C lesson.

## Build 11 (content version 11): independent review of build 10

The independent clinical review of build 10 accepted:
- B8-01 (crush), B8-02 with FA-014 (heart attack and stroke) and B8-04 (sources);
- B8-03 with FA-029, except for one medicines edit;
- A-1 (heart lesson call), A-2 (stroke clause) and A-4 (shortened FAST card point);
- the syllabus matrix rows 10a, 12, 13 and 14.

It asked for two edits before final acceptance: the Category C medicines wording (A-3), with the related Q59 clarification, and the carbon monoxide emergency-call instruction. Build 11 makes them. **Every item in this section is awaiting reviewer acceptance; none is closed.**

| Item | Location | New text | Status |
|---|---|---|---|
| A-3 Category C medicines | kit.category-c, step "Other medicines" | Examples from Annex 1 column C include paracetamol and either ibuprofen or naproxen for pain, loperamide for diarrhoea, and cinnarizine for seasickness. Aspirin 300 mg is marked RA in column C. For carriage, follow the vessel's applicable rules and documented risk assessment. For first aid use, see Heart attack and angina. Check allergies, medicines already taken and the product leaflet. Use Annex 7 and seek radio medical advice if unsure. Avoid taking ibuprofen and naproxen together. Both can upset the stomach and worsen asthma in some people. | Awaiting reviewer acceptance |
| Q59 | q59 prompt | Under MSN 1905 (M+F) Amendment 5, Category C medical stores can apply to commercial vessels: | Awaiting reviewer acceptance |
| Q59 | q59 option 2 (answer index unchanged) | Very close to shore, with 60 nautical miles from a safe haven as the outer limit | Awaiting reviewer acceptance |
| Q59 | q59 explanation | The MCA treats 60 nautical miles from a safe haven as the outer limit of very close to shore. Distance alone does not qualify a vessel; the owner or skipper still assesses it. Pleasure vessels not manned by professional crews are excluded; check your flag state and code for your vessel. | Awaiting reviewer acceptance |
| Q59, same pattern | kit.category-c, step "When it applies" | In the UK, the MCA notice on ships' medical stores, MSN 1905 (M+F) Amendment 5, sets categories for vessels it applies to. Category C covers harbour vessels and craft staying very close to shore, for which the MCA sets 60 nautical miles from a safe haven as the outer limit. Distance alone does not qualify a vessel: within that limit, the owner or skipper still assesses whether it counts as very close to shore. Survival craft also carry Category C kits. It is not a universal requirement: non-commercial pleasure vessels not manned by professional crews are excluded, and small commercial vessels working under a code of practice may have their own medical requirements. | Awaiting reviewer acceptance |
| CO scenario | scenarios.co, step "Communications" | Send a Mayday now. Report suspected carbon monoxide poisoning, how many people were exposed and that one crew member is newly confused. Give your position and follow the Coastguard's instructions. | Awaiting reviewer acceptance |
| CO lesson | medical.co, step "Get help" | Seek urgent medical advice for suspected CO exposure. Get emergency help immediately for sudden confusion, difficulty breathing, collapse or chest pain. At sea, send a Mayday when immediate assistance is needed. Anyone who collapsed, is confused, pregnant, a child or has chest pain needs urgent hospital care. | Awaiting reviewer acceptance |
| CO card | qr.co, point 5 | Seek urgent medical advice for suspected CO exposure. Get emergency help immediately for sudden confusion, difficulty breathing, collapse or chest pain. At sea, send a Mayday when immediate assistance is needed. | Awaiting reviewer acceptance |
| CO card | qr.co, new point 6 | Pregnant or a child: urgent medical care. | Awaiting reviewer acceptance |

`tools/check.py` now also fails on Pan-Pan anywhere in the carbon monoxide lesson, scenario or card, on "if anyone collapses" in the CO scenario, and on the old "interprets ... as within 60" wording, and requires the CO threshold sentence in the lesson and card, "Send a Mayday now" in the scenario, "Aspirin 300 mg is marked RA", and "outer limit" in the lesson and Q59.

## Build 10 (content version 10): independent review of build 9

The independent clinical review of build 9 accepted B8-04 (current notice amendments), A-2 (pocket mask), A-4 (risk-assessed additional items) and the aspirin principle. It asked for revisions to the items below, which build 10 applies. **Every item in this section is awaiting reviewer acceptance; none is closed.**

The reviewer withdrew the 15-minute crush rule from build 9: the crushing force is now released as soon as it is safe to do so, whatever the time trapped.

| Item | Location | New text | Status |
|---|---|---|---|
| B8-01 Crush injury | bleeding.trauma, step "Crush injuries" | Make the scene safe and stop or isolate machinery if safe. Send a Mayday for serious entrapment needing immediate assistance. Release the crushing force as soon as it is safe to do so, whatever the time trapped. If release would endanger anyone, wait for specialist rescue and follow Coastguard instructions. Control accessible severe bleeding, monitor response and breathing, and arrange urgent evacuation for suspected serious crush injury. Be ready for deterioration after release. | Awaiting reviewer acceptance |
| A-1 GTN spray | kit.category-c, step "GTN spray" | Category C stores include GTN spray. Help a person with known angina use their own prescribed GTN as directed, seated if possible. Use GTN from ship's stores only on medical advice. Suspected heart attack needs immediate emergency contact. GTN can cause headache, flushing, dizziness and low blood pressure, sometimes with fainting. If the casualty feels faint or has taken sildenafil, tadalafil or a similar medicine, withhold GTN pending medical advice and report the drug and when it was taken. | Awaiting reviewer acceptance |
| A-3 Records and checks | kit.category-c, step "Records and checks" | Store medicines securely, dry and at the temperatures specified on their labels. Keep the checklist on board and have a competent person review the stores at least annually. Record the medicine, dose and time in the vessel's medical record or logbook as applicable. Maintain the controlled-drugs register where required. Record restocking and replace expired items. Replace sealed liferaft kits as a unit at expiry if unused. | Awaiting reviewer acceptance |
| A-5 Stroke | medical.stroke, step "Care" | Suspected stroke is an emergency, even if symptoms improve. Contact the Coastguard immediately. At sea, send a Mayday for suspected acute stroke needing immediate assistance; ongoing FAST signs offshore need immediate assistance. Give your position and the time last known well. Support the casualty, monitor breathing and give nothing by mouth, including aspirin. | Awaiting reviewer acceptance |
| A-6 Decisions | help.decisions, step "Life-threatening now" | Not breathing, severe bleeding, anaphylaxis, severe head injury, heatstroke, sepsis: Mayday and evacuation. Suspected heart attack or acute stroke needs emergency help now. At sea, send a Mayday when immediate assistance is needed. Give your position, symptoms and time of onset or last known well, and follow the Coastguard's instructions. Ongoing crushing chest pain or ongoing FAST signs offshore need immediate assistance. | Awaiting reviewer acceptance |
| A-6 (same rule in the heart lesson) | medical.heart, step "Call now" | Suspected heart attack needs emergency help now. At sea, send a Mayday when immediate assistance is needed; ongoing crushing chest pain offshore needs immediate assistance. Give your position, symptoms and time of onset, and follow the Coastguard's instructions. | Awaiting reviewer acceptance |
| A-7 Skipper scenario | scenarios.skipper-heart, step "Communications" | Send a Mayday now. Give your position, the skipper's ongoing crushing chest pain and sweating, and request immediate assistance. Follow Coastguard instructions. | Awaiting reviewer acceptance |
| A-7 | scenarios.skipper-heart, step "Casualty care" | Half-sitting, aspirin if criteria met, their own spray, AED ready. Start CPR if unresponsive and not breathing normally. | Awaiting reviewer acceptance |
| A-8 Card: aspirin | qr.heart-stroke, point 2 | Suspected heart attack in an adult: help them chew 300 mg aspirin while help is being arranged if alert, able to swallow and with no known aspirin allergy. Tell the medical adviser about anticoagulants. Stroke: no aspirin and nothing by mouth. | Awaiting reviewer acceptance |
| A-8 Card: stroke | qr.heart-stroke, point 3 | Stroke FAST. Note time last known well. | Awaiting reviewer acceptance |
| A-9 Card: call | qr.heart-stroke, point 4 | Suspected heart attack or stroke: contact the Coastguard now. At sea, use Mayday if immediate assistance is needed. Give your position and symptoms. Have the AED ready if available. | Awaiting reviewer acceptance |
| A-10 Radio licence | help.calls, step "Radio first" | Use marine VHF/DSC for distress where available and in range. For routine UK marine VHF use, hold an appropriate operator certificate, such as the Short Range Certificate, or operate under the direct supervision of a qualified operator. Anyone may use the radio to summon help when life is at risk. A mobile phone is a backup. | Awaiting reviewer acceptance |
| A-11 q24 | q24, option 2 (answer index unchanged) | If they are alert, can swallow safely and have no known aspirin allergy | Awaiting reviewer acceptance |
| A-11 | q24 explanation | For an adult with suspected heart attack, help them chew 300 mg aspirin while emergency help is being arranged if these conditions are met. Tell the medical adviser about anticoagulants. Anticoagulant use alone need not delay aspirin. | Awaiting reviewer acceptance |
| CO editorial | medical.co, step "Act" | The earlier sentence "Ventilation alone does not establish that the compartment is safe." is deleted; the lesson keeps "Ventilation alone does not establish safety." once, at the end. | Awaiting reviewer acceptance |
| CO editorial | scenarios.co, step "The crew" | Ends: "Stay out until the source has been isolated safely and a competent person has confirmed the atmosphere is safe." | Awaiting reviewer acceptance |
| CO editorial | qr.co, new point 4 | Stay out until the source has been isolated safely and a competent person has confirmed the atmosphere is safe. | Awaiting reviewer acceptance |
| Other medicines (B8-03) | kit.category-c, new step "Other medicines" | Other basic-pack medicines listed in Annex 1, column C include pain relief (paracetamol, and ibuprofen or naproxen), loperamide for diarrhoea and a seasickness tablet; aspirin is covered in Heart attack and angina. Annex 7 of the notice gives each medicine's dose, use and common side effects. Check allergies and the casualty's own medicines first, follow Annex 7 and the label, and get radio medical advice if unsure. Paracetamol is dangerous in overdose. Ibuprofen and naproxen can upset the stomach and may worsen asthma. | Awaiting reviewer acceptance |
| Syllabus matrix (FA-029) | Review pack syllabus matrix | Official RYA numbering: 12 medical assistance by VHF (help.calls, help.medical-advice); 13 preparation for helicopter evacuation (help.helicopter); 14 Category C stores for coded-vessel skippers (kit.category-c). Row 10a keeps hyperventilation. | Awaiting reviewer acceptance |

`tools/check.py` now also fails on a fixed crush time cutoff, on the two-branch call wording ("otherwise contact the Coastguard"), on "CPR if they collapse", and on the deleted CO sentence in medical.co, and requires "whatever the time trapped", "at least annually", "controlled-drugs register", "Annex 7", GTN from ship's stores only on medical advice, the competent-person re-entry line in the CO lesson, scenario and card, and the q24 anticoagulant sentence.

## Build 9 (content version 9): independent review of build 8

The independent clinical review of build 8 gave a conditional pass. It accepted 65 of FA-001 to FA-067 and all of A1 to A8 (73 of 75 register items), 15 of the 16 quick-reference cards, 72 of the 73 quiz questions and all 13 illustrations. Three major findings (B8-01 to B8-03) and one minor finding (B8-04) remain before final sign-off. Build 9 applies the corrections below. **Every item in this section is awaiting reviewer acceptance; none is closed.**

FA-014 (heart attack and stroke) is reopened and linked to B8-02. FA-029 (syllabus coverage) is reopened and linked to B8-03.

| Finding | Severity | Location | New text | Status |
|---|---|---|---|---|
| B8-01 Crush injury | Major | bleeding.trauma, step "Crush injuries" | Crush injury: do not put yourself at risk or move machinery you cannot control safely. If the casualty has been trapped for less than 15 minutes and safe release is straightforward, free them as quickly as possible. If they have been trapped for 15 minutes or more, or release is not immediately safe, leave them in position, send a Mayday and obtain rescue and medical advice before release. Control any accessible bleeding, treat for shock and monitor continuously. Expect sudden deterioration after release. | Awaiting reviewer acceptance |
| B8-02 Cardiac escalation and aspirin (reopens FA-014) | Major | medical.heart, step "Call now" | Suspected heart attack is time-critical. Send a Mayday if the symptoms represent grave and imminent danger or immediate assistance is needed; otherwise contact the Coastguard immediately for medical advice and an urgent evacuation plan. Do not wait for collapse. | Awaiting reviewer acceptance |
| B8-02 | Major | medical.heart, step "Aspirin" | Help an adult with cardiac-sounding chest pain chew 300 mg aspirin as soon as possible while help is being arranged, provided they are alert, able to swallow and have no known aspirin allergy. Do not delay solely because they take an anticoagulant; tell the medical adviser what medicines they take. | Awaiting reviewer acceptance |
| B8-02 | Major | medical.stroke, step "Care" | Stroke is time-critical: call now. Send a Mayday if the symptoms represent grave and imminent danger or immediate assistance is needed; otherwise contact the Coastguard immediately for medical advice and an urgent evacuation plan. Do not wait for collapse. Keep them comfortable and supported. Nothing to eat or drink, including aspirin. | Awaiting reviewer acceptance |
| B8-02 | Major | help.decisions, step "Life-threatening now" | Not breathing, severe bleeding, anaphylaxis, severe head injury, heatstroke, sepsis: Mayday and evacuation. Suspected heart attack or stroke: call immediately. Send a Mayday if the symptoms represent grave and imminent danger or immediate assistance is needed; otherwise contact the Coastguard immediately for medical advice and an urgent evacuation plan. Do not wait for collapse. | Awaiting reviewer acceptance |
| B8-02 | Major | scenarios.skipper-heart, step "Communications" | Call now with position. Mayday if immediate assistance is needed; otherwise the Coastguard immediately for medical advice and an urgent evacuation plan. Do not wait for collapse. | Awaiting reviewer acceptance |
| B8-02 | Major | qr.heart-stroke, point 2 | Half-sitting. Adult: chew 300 mg aspirin as soon as possible if alert, can swallow, no known aspirin allergy. On anticoagulants: tell the doctor, do not delay. | Awaiting reviewer acceptance |
| B8-02 | Major | qr.heart-stroke, point 4 | Call now, do not wait for collapse: Mayday if immediate help is needed, otherwise the Coastguard at once. AED ready. | Awaiting reviewer acceptance |
| B8-02 | Major | q24 explanation (answer key unchanged) | Aspirin to chew only if 16 or over, fully alert, able to swallow and not allergic. Tell the medical adviser about anticoagulants, but do not delay aspirin solely for that reason. | Awaiting reviewer acceptance |
| B8-03 Syllabus coverage (reopens FA-029) | Major | medical.breathing, new step "Hyperventilation" | First check for serious causes of breathlessness. Reassure the casualty and encourage slow, regular breathing. Do not use a paper bag. Seek medical advice if this is a first episode, symptoms persist, or the cause is uncertain. | Awaiting reviewer acceptance |
| B8-03 | Major | help.calls, new step "Radio first" | Use marine VHF / DSC as the primary distress route afloat where available. In the UK, a Short Range Certificate is required to operate marine VHF without supervision, except that anyone may use it in an emergency. A mobile phone is a backup and does not replace marine distress alerting. | Awaiting reviewer acceptance |
| B8-03 | Major | kit.category-c, step "When it applies" | Now cites "MSN 1905 (M+F) Amendment 5". | Awaiting reviewer acceptance |
| B8-03 | Major | kit.category-c, new step "GTN spray" | The current Category C kit includes a GTN (glyceryl trinitrate) spray for cardiac chest pain. Use it only if the casualty already uses GTN for angina, or when the radio doctor advises. Sit them down first. Common side effects are headache, flushing, dizziness and fainting from low blood pressure. Do not give it if they feel faint, or if they have recently taken a medicine for erectile dysfunction such as sildenafil or tadalafil; tell the doctor. | Awaiting reviewer acceptance |
| B8-03 | Major | kit.category-c, new step "Pocket mask" | The pocket mask has a one-way valve for rescue breaths. It can be used from beside the casualty or from above their head (over-the-head CPR), which can help in a cockpit or narrow cabin. Practise it on a manikin on a practical course: an app cannot teach the skill. | Awaiting reviewer acceptance |
| B8-03 | Major | kit.category-c, step "Records and checks" | Store the kit dry, secure and protected from heat. Keep the checklist with the kit and have a competent person review it at least once a year. Record medicines given and restocking, and replace items by expiry date. Where controlled drugs are carried, keep the controlled drugs register. Survival-craft kits are usually replaced as a sealed unit. | Awaiting reviewer acceptance |
| B8-03 | Major | kit.category-c, new step "Additional items" | Items marked RA in the notice, such as a trauma tourniquet and some stronger painkillers, are carried only where a risk assessment justifies them. Keep a copy of that risk assessment on board. | Awaiting reviewer acceptance |
| B8-04 Current notice amendments | Minor | Every source line, and the assessment.confined "Commercial vessels" callout | MGN 659 (M+F) Amendment 3; MSN 1905 (M+F) Amendment 5; "HM Coastguard / MCA current distress procedures". | Awaiting reviewer acceptance |

`tools/check.py` now also fails on unconditional crush release, on delaying aspirin "on blood thinners or unsure", on "Pan-Pan" in medical.heart, medical.stroke, scenarios.skipper-heart or qr.heart-stroke, on any missing build 9 syllabus phrase, and on any source that cites MSN 1905 or MGN 659 without its current amendment.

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

| Item | Severity | What build 6 did | Where |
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

| Item | Severity | What builds 4 and 5 did |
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

This version still needs the reviewer to accept build 12 before it is submitted for App Review.
