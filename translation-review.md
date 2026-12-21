# Cook – Localisation review (es, fr, de, it, pt-BR, ja, zh-Hans)

Reviewed: `Cook/Localizable.xcstrings` (239 keys, 7 languages). Placeholders (`%@`), `\n` line breaks, emoji (🤗) and the brand/badge keys (`Cook Pro`, `PRO`) are intact in every language. Leaving "Cook Pro" and "PRO" in English is correct.

## Verdict per language

| Lang | Quality | Rationale |
|---|---|---|
| es (Spain) | 4/5 | Natural, correctly Spain-flavoured (nata, zumo, patata, azúcar glas). A few LatAm or odd terms (frijoles, grosellas pasas) and a cake/pastry flour collision. |
| fr (France) | 4/5 | Good, with accurate ingredient terms (babeurre, lait concentré sucré / non sucré, coulis de tomates). One real error (sucre en poudre = caster sugar in France) and a few weak flour, cheese and unit terms. |
| de (Germany) | 4/5 | Fluent, du-register, Apple wording used correctly. One mistranslation (Steel cut oats), "Brotmehl" is the wrong flour, and Clear and Delete share a label. |
| it (Italy) | 4/5 | Idiomatic and friendly. Instant yeast is mislabelled (it reads as baking powder), the Pro explanation sentence is ungrammatical, and cream cheese and caster sugar need tightening. |
| pt-BR | 4/5 | Very good Brazilian usage (fubá, leitelho, molho inglês, polenta). Pine nuts (pinhões) and molasses (melado) are wrong for Brazil. |
| ja | 4/5 | Clean です/ます register, correct ingredient terms (薄力粉/強力粉, 片栗粉, エバミルク). Theme names are meaningless transliterations, and "くず" for crumbs sounds unappetising. |
| zh-Hans | 3/5 | Readable and mostly right, but several mainland-usage errors (香醋 for balsamic, 芥末酱 for mustard, 番茄糊/番茄酱 collisions, 苹果酱, 奶油) and inconsistent Latin glosses in brackets. |

## Issues

Severity: **error** = wrong or misleading, **should-fix** = unnatural or ambiguous, **nit** = polish.

| Key | Language | Current | Suggested | Severity | Why |
|---|---|---|---|---|---|
| Preview what's new | all 7 | (no localizations) | es "Vista previa de las novedades"; fr "Aperçu des nouveautés"; de "Vorschau auf Neuigkeiten"; it "Anteprima delle novità"; pt-BR "Prévia das novidades"; ja "新機能をプレビュー"; zh-Hans "预览新功能" | error | Key is untranslated and falls back to English. This is the only fully missing key. |
| Black beans, dry | es | Frijoles negros, secos | Judías negras, secas | should-fix | "Frijoles" is Latin American. Spain says judías or alubias. |
| Currants, dried | es | Grosellas pasas | Pasas de Corinto | should-fix | "Grosellas" are redcurrants. Dried currants are "pasas de Corinto" (as in fr, it and pt-BR). |
| Cake flour / Pastry flour | es | Harina para repostería / Harina para pastelería | Cake: Harina para bizcochos. Pastry: Harina de repostería | should-fix | Repostería and pastelería are synonyms, so the two entries are indistinguishable. |
| Rebuilt for iOS 26 | es | Reconstruida para iOS 26 | Reconstruido para iOS 26 | nit | Gender clashes with "está listo" in the neighbouring string (Cook is masculine). |
| Mushrooms, sliced / Strawberries, sliced | es | Champiñones, laminados / Fresas, laminadas | …, en láminas | nit | "Laminar" is for almonds. For other foods use "en láminas". |
| Upgrade to Cook | es | Mejora a Cook | Pásate a Cook | nit | "Mejora a" is a calque. |
| Powdered sugar | fr | Sucre en poudre | Sucre impalpable (icing stays "Sucre glace") | error | In France "sucre en poudre" is granulated or caster sugar. It contradicts "Sucre semoule" (the caster entry) and misleads for icing-type sugar. |
| Bread flour | fr | Farine de gruau | Farine à pain (T65) | should-fix | "Farine de gruau" is a professional or Québec term. Home cooks in France say "farine à pain" or "de force". |
| Cream cheese | fr | Fromage frais à tartiner | Fromage à la crème (type Philadelphia) | should-fix | The current wording is vague. It could mean any spreadable fresh cheese. |
| quarts | fr | quarts | quarts de gallon | should-fix | "quarts" alone reads as "quarters". |
| Steel cut oats | fr | Flocons d'avoine coupés | Avoine concassée (steel cut) | should-fix | Steel-cut oats are chopped grains, not flakes. This overlaps with "Flocons d'avoine" (Oats). |
| Rebuilt for iOS 26 | fr | Repensée pour iOS 26 | Repensé pour iOS 26 (or Reconstruit) | nit | Gender mismatch with "prêt" in the neighbouring string, and it is the same verb as "repensé" in that string. |
| Equals | fr | Égal | Égale | nit | VoiceOver on Apple's calculator says "égale". |
| Cornmeal | fr | Semoule de maïs | Farine de maïs | nit | "Semoule de maïs" is close to the Polenta entry. |
| Steel cut oats | de | Schnittfeste Haferkörner | Haferkerne, geschnitten (Steel Cut) | error | "Schnittfest" means "firm enough to slice". It is a false friend and meaningless here. |
| Bread flour | de | Brotmehl | Weizenmehl Type 550 | should-fix | German "Brotmehl" is rye or mixed bread flour. US bread flour is wheat Type 550 or 812. |
| Bright | de | Hell | Leuchtend (or Farbenfroh) | should-fix | "Hell" means "light" (as in light mode), which is the opposite of a colourful theme. |
| Clear / Delete | de | Löschen / Löschen | Clear: Alles löschen. Delete: Löschen | should-fix | The two VoiceOver actions are identical and indistinguishable. |
| A calculator built in | de | Ein Rechner ist eingebaut | Integrierter Rechner | nit | Sounds stiff. |
| Rebuilt for iOS 26 | de | Neu gebaut für iOS 26 | Neu entwickelt für iOS 26 | nit | "Gebaut" is colloquial. |
| Powdered sugar | de | Staubzucker | Puderzucker (merge or footnote with Icing sugar) | nit | Staubzucker is the Austrian/Bavarian word for the same product as Puderzucker. For a Germany locale it reads as a duplicate. |
| Cake flour | de | Kuchenmehl | Weizenmehl Type 405 | nit | "Kuchenmehl" is not a standard category. Type 405 is the cake flour. |
| Corn starch | de | Speisestärke | Maisstärke | nit | "Speisestärke" is generic, and the potato and tapioca entries name their source. |
| Instant yeast | it | Lievito istantaneo | Lievito di birra secco istantaneo | error | In Italy "lievito istantaneo" is chemical leavening (baking powder), not yeast. |
| Ingredients and pounds-and-ounces now need Cook Pro… | it | Gli ingredienti e libbre e once ora richiedono Cook Pro. Se lo hai già acquistato, lo conservi. | Ingredienti e libbre/once ora richiedono Cook Pro. Se lo hai già acquistato, continuerai ad averlo. | should-fix | The article is dropped inconsistently, and "lo conservi" is a literal calque. |
| Caster sugar | it | Zucchero semolato | Zucchero extrafine | should-fix | "Semolato" is ordinary granulated sugar, so the caster/granulated distinction is lost. |
| Cream cheese | it | Formaggio spalmabile | Formaggio cremoso (tipo Philadelphia) | should-fix | "Spalmabile" is any spreadable cheese. |
| Rebuilt for iOS 26 | it | Ricostruita per iOS 26 | Ricostruito per iOS 26 | nit | Gender clashes with "pronto" in the neighbouring string. |
| Self-raising flour | it | Farina con lievito | Farina autolievitante | nit | This is the on-pack Italian term. |
| Cake flour / Pastry flour | it | Farina per dolci / Farina per pasticceria | Cake: Farina per torte. Pastry: Farina per pasticceria | nit | The two entries are near-synonyms. |
| Allspice, ground | it | Pimento, macinato | Pepe della Giamaica, macinato | nit | Pimento is rarer. |
| Lifetime access | it | Accesso per sempre | Accesso a vita | nit | Idiomatic phrasing. |
| Pine nuts | pt-BR | Pinhões | Pinoli | error | In Brazil a pinhão is the araucaria seed, which is a different product. Pine nuts are "pinoli". |
| Molasses | pt-BR | Melado | Melaço | should-fix | "Melado" is lighter cane syrup. Molasses is "melaço". |
| Thank you 🤗 | pt-BR | Obrigado 🤗 | Valeu 🤗 or Muito obrigado(a) | nit | Gendered. The app may be read by any user, though this is the developer speaking. |
| Graham cracker crumbs | pt-BR | Farelo de biscoito Graham | Biscoito Graham triturado | nit | "Farelo" is bran. |
| Cashews | pt-BR | Castanha-de-caju | Castanhas-de-caju | nit | Plural for consistency with the other nuts. |
| Reduce haptics | pt-BR | Reduzir vibrações | Reduzir resposta tátil | nit | Apple's pt-BR wording is "resposta tátil". |
| Graham cracker crumbs | ja | グラハムクラッカーのくず | グラハムクラッカー(砕いたもの) | should-fix | "くず" means scraps or waste. |
| Bright | ja | ブライト | あざやか (or ビビッド) | should-fix | Katakana transliteration with no meaning for most users. |
| Subtle | ja | サトル | ひかえめ (or シック) | should-fix | Reads as the name "Satoru". |
| Egg, beaten | ja | 卵(溶き卵) | 溶き卵 | nit | Redundant. |
| Self-raising flour | ja | セルフレイジングフラワー | セルフレイジングフラワー(ベーキングパウダー入り小麦粉) | nit | Not a common Japanese product, so it needs a gloss. |
| Made by David Stribling | ja | 制作：David Stribling | 制作:David Stribling (or full-width brackets elsewhere) | nit | Full-width colon next to half-width brackets in the ingredient names is inconsistent. |
| Balsamic vinegar | zh-Hans | 香醋 | 巴萨米克醋 (意大利香醋) | error | 香醋 is Chinese Zhenjiang vinegar, a different product. |
| Mustard | zh-Hans | 芥末酱 | 黄芥末酱 | should-fix | 芥末 is wasabi-type mustard. Western mustard is 黄芥末. |
| Passata | zh-Hans | 番茄糊(passata) | 番茄泥(passata) | should-fix | 番茄糊 is tomato paste, which collides with the Tomato paste entry. |
| Tomato paste | zh-Hans | 番茄酱(浓缩) | 番茄膏 | should-fix | Collides with Ketchup (番茄酱). |
| Applesauce | zh-Hans | 苹果酱 | 苹果泥 | should-fix | 苹果酱 reads as apple jam. |
| Dates, chopped | zh-Hans | 枣椰碎 | 椰枣碎 | should-fix | 椰枣 is the mainland term. |
| Cream | zh-Hans | 奶油 | 淡奶油 | should-fix | 奶油 is ambiguous between butter-type cream and fresh cream. |
| Masa harina | zh-Hans | 玛莎粉(玉米面) | 玉米饼专用玉米面(masa harina) | should-fix | "玛莎粉" is an invented name. |
| Icing sugar | zh-Hans | 糖霜 | 糖霜粉 | should-fix | 糖霜 is ready-made frosting, not a powder ingredient. |
| Pastry flour | zh-Hans | 糕点粉 | 中低筋面粉(糕点用) | nit | Close to 低筋面粉 (Cake flour). |
| Cayenne pepper | zh-Hans | 辣椒粉(卡宴) | 卡宴辣椒粉 | nit | Matches the Chilli powder entry pattern. |
| (various) | zh-Hans | Half-width brackets and Latin glosses (passata, polenta, semolina) | Full-width （） and a consistent policy on glosses | nit | The mix is inconsistent. |

## Systemic issues

1. **Register is consistent and appropriate in every language.** es/de/it/zh use informal address (tú/du/tu/你), fr uses vous, pt-BR uses você, and ja uses です/ます. Menus and titles use Apple-style infinitives (es "Elegir", fr "Choisir", pt "Escolher"), and descriptive sentences use imperatives. No fixes are needed.
2. **Gender agreement for "Cook".** es, fr and it use a feminine "rebuilt" in one string and a masculine "ready" in the next. Pick the masculine to match the app name.
3. **Flour categories don't map 1:1 across countries.** Bread, cake and pastry flour are not standard categories in es, de or it, and the translations collide with each other. Consider adding the local grade in brackets (de Type 550/405, fr T65, it 00/Manitoba), or accept the approximation.
4. **Sugar family.** Icing and powdered sugar are the same product in fr, de, it and es, so the pairs read as duplicates (fr is actively wrong). Either keep them as-is and accept the overlap, or merge them in the source.
5. **Latin or Chinese glosses in zh-Hans.** Decide on one policy for brackets and glosses (see the last table row).
6. **Length risks on unit cards.** Check the longest strings on the real card: de "Flüssigunzen"; es "cuartos de galón" and "barras de mantequilla"; it "quarti di gallone"; pt-BR "onças fluidas"; fr "bâtonnets de beurre" and "quarts de gallon" (if adopted). They need `lineLimit`/`minimumScaleFactor` or abbreviations. Ingredient rows are lists and have room.
7. **Calculator VoiceOver labels.** "Add/Subtract/Multiply/Divide" as verbs is fine and consistent. Apple's own calculator reads "plus/minus/times/divided by". It is a legitimate alternative, so no change is needed.
8. **Source nit.** The English key "Maple Syrup" is capitalised unlike the others.

## Recommendation: how to show "cups"

Keep the language's normal word for the unit and let the flag carry the US/UK distinction. The current choices are right:

- es "tazas"
- fr "tasses"
- de "Cups" (German recipe sites use the loanword "Cups" for US cups, and "Tassen" would imply roughly 150 ml)
- it "tazze"
- pt-BR "xícaras"
- zh-Hans "杯"
- ja "カップ"

Japan is the one trap: a Japanese "カップ" is 200 ml, but this card is a US cup (240 ml), and the flag is the only signal. Consider adding the volume (for example "240 ml") in the card's subtitle or the accessibility label, at least for ja, rather than changing the noun.

Confirmed OK: "sticks of butter" (es "barras", fr "bâtonnets", de "Stangen", it "stick", pt "tabletes", ja "バタースティック", zh "条装黄油"), "fluid ounces", "quarts" (except fr).
