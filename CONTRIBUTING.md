# Contributing

Thanks for helping. Because this app teaches first aid, accuracy and independence matter more than speed.

## Ground rules

1. **Original wording only.** Do not copy text, images, diagrams or structure from any organisation's course materials, handbooks or websites. Write from general, publicly available first aid principles in your own words.
2. **No branding.** Do not add any organisation's name, logo, emblem or colours. Do not use a red cross, red crescent or similar emblem anywhere, because these are legally protected.
3. **Every content change needs a source.** For any medical change, link the current public guideline it is based on, such as [Resuscitation Council UK](https://www.resus.org.uk/library/2021-resuscitation-guidelines) or the [NHS](https://www.nhs.uk/conditions/first-aid/), in the pull request so reviewers can check it. Changes without a source will not be merged.
4. **Units as tokens.** Write temperatures and lengths as `{temp:N}`, `{cm:N}` or `{m:N}` so they convert automatically.
5. Run `python3 tools/check.py` and make sure it passes.

## Translating the interface

Interface translations also need review by a native speaker before they are merged; say in the pull request who reviewed them.

1. Edit or add `tools/ui_strings/<code>.txt` (one `key = value` per line, same keys as `en.txt`).
2. Keep placeholders: a key ending in `%lld %lld` needs `%1$lld` and `%2$lld` in the value.
3. Run `python3 tools/gen_strings.py` to regenerate the `.lproj` files.
4. For a new language, also add its code to `LANGS` in `tools/gen_xcodeproj.py` and re-run it.

## Translating lesson content

1. Copy `SkipperFirstAid/Resources/content_en.json` to `content_<code>.json`, using the same code as the `.lproj` folder (for example `content_pt-PT.json`, `content_nb.json`).
2. Translate the text values only. Keep every `id`, `module`, `answer`, `symbol` and unit token unchanged.
3. **Every content translation needs review by a native speaker with a first aid or medical background before it is merged.** State who reviewed it in the pull request.
4. Use the emergency numbers and terms that are correct for the language's main countries, and keep 112 as the general number.

## Status of translations

| Language | Interface | Lesson content |
|---|---|---|
| English | Done | Done |
| Greek, Spanish, Italian, French, Portuguese (PT), German, Dutch, Polish, Russian, Serbian, Danish, Swedish, Norwegian, Finnish, Arabic | Done (machine-assisted, needs native review) | Not started |
