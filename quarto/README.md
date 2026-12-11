# Autorská dokumentace učebnice R101

## Přechod na R 4.6.2, 11. 12. 2026

Uživatel nainstaloval R 4.6.2; balíčky ze `scripts/00_instalace_balicku.R` byly nainstalovány
v nejnovějších verzích z CRAN (větev `codex/r-4.6`). GitHub Actions (`publish.yml`) a `docs/provoz.md`
nyní uvádějí R 4.6.2. Výstupy nového renderu byly porovnány s renderem v R 4.5.1 z 6. 12. 2026.

- **`rstandard()` u `glm` (R 4.6.0):** výchozí `type` se změnil z `"deviance"` na `"pearson"`
  (NEWS R 4.6.0: míry vlivu u `glm` používají Pearsonova rezidua). Nepovinný blok o druzích
  reziduí v `sec-logit-rezidua` volal `rstandard(model_3)` bez typu: sloupec „standardizovane“ pak
  obsahoval standardizovaná Pearsonova rezidua, za ±2 padlo 266 studentů (8,9 %) místo 239 (8,0 %),
  hodnoty se lišily od `.std.resid` z `augment()` (broom 1.0.13 počítá dál deviační) a
  `check-lesson-13.R` selhal. Kód nyní uvádí `type = "deviance"` a text vysvětluje rozdíl mezi
  verzemi R. Výsledky i citované hodnoty jsou stejné jako v R 4.5.1.
- **`summary()` (R 4.6.0):** řádek chybějících hodnot se jmenuje `NAs` místo `NA's`. Text lekce 7
  (`sec-testy-skor`) uvádí nový název a zmiňuje starší zápis.
- **ggthemes 7.0.0:** `scale_fill_colorblind()` vypisuje varování „was deprecated in ggthemes 5.2.0“
  (v renderu u `fig-hustoty-druhy`). `scale_fill_colourblind()` je tatáž funkce se stejným varováním
  a ggthemes jinou náhradu nenabízí; `scale_color_colorblind()` nevaruje. Podle rozhodnutí uživatele
  kód zůstává a lekce 2 za grafem vysvětluje, že jde o varování, nikoli o chybu.
- **Bez dopadu na text:** emmeans tiskne malé *p*-hodnoty jako `<0.0001` (dříve `<.0001`, u
  hraničních hodnot `0.0001`); rstatix `t_test()` uvádí metodu `Welch t-test` a v `glimpse()` *p*
  nezaokrouhlené, `cor_test()` má navíc sloupec `df`; zmizela upozornění na balíčky sestavené pod
  R 4.5.3. Všechny citované hodnoty zůstaly platné.

Ověřeno místně (Windows, R 4.6.2, Quarto 1.10.19, UTF-8 locale): render celé knihy, `check-r.R`
pro všechny kapitoly včetně 13 a `check-html.cjs` pro všech 13 kapitol bez chyb. Po opravě se textové
výstupy od renderu v R 4.5.1 liší jen v bodech uvedených výše; tabulky druhů reziduí v lekci 13 jsou
shodné. Grafy byly prohlédnuty v přehledech z kontroly HTML, česká diakritika je v pořádku. Opakovací
dokument a podklady k lekci 11 (úpravy se jich netýkají) se v R 4.6.2 vykreslily a jejich kontroly
prošly. Běh GitHub Actions s R 4.6.2 ověří až pull request.

## Třináctá kapitola: zkrácení hlavního textu nepovinnými bloky, 6. 12. 2026

Na žádost uživatele (větev `chapter-13`) jsou méně důležité pasáže, které `tests/test_13.txt` nezkouší
a na kterých hlavní výklad nestaví, převedeny do bloků `.callout-note collapse="true"` s titulem
„Nepovinně: …“. Výběr schválil uživatel; Tjurovo *R*² zůstalo v hlavním textu. Kód ani výsledky se
nemění (bloky se vykreslují a `check-lesson-13.R` je spouští), žádný objekt vytvořený v bloku hlavní text
nepoužívá. Hlavní text před každým blokem ponechává větu se závěrem, který potřebuje.

- `sec-logit-chybejici-souvislosti`: porovnání studentů s úplnými a neúplnými údaji (χ² test, obory);
  viditelně zůstává analýza úplných případů. Vysvětlení `mean(podmínka)` se přesunulo do `sec-logit-podily`.
- `sec-logit-podily`: podíly podle čtvrtin tepu a desítek tlaku (`cut_number()`, `round(digits = -1)`).
  První výklad `cut_number()` a zápisu intervalů je nově v `sec-logit-kalibrace`.
- `sec-logit-adjustovane`: smyšlený příklad podle Mood (2010) s `tbl-logit-mood`.
- `sec-logit-graf-or`: srovnání spojitých a dichotomických prediktorů na dvě směrodatné odchylky
  (Gelman, 2008); viditelné zůstávají jednotky a „vysoký OR ≠ důležitost pro vzorek“.
- `sec-logit-graf-predikci`: výstup emmeans bez argumentu `at`; viditelné zůstává pravidlo.
- `sec-logit-binned`: `performance::binned_residuals()`.
- Boxův–Tidwellův test: dřívější oddíl `sec-logit-box-tidwell` zrušen, blok je na konci
  `sec-logit-linearita-spline`.
- `sec-logit-vlivne`: ukázka separace; pojem a jeho poznávací znak zůstávají v hlavním textu.
- `sec-logit-citlivost`: výpočet na 4184 studentech a srovnání s hodnotou autorů; viditelný je závěr.

Upraveny jsou `docs/mapa_ucebnice.md`, `docs/terminologie.md` a `osnova/obsah_13.txt`. Test se nemění.

## Třináctá kapitola: jitter v grafu predikcí a druhy reziduí, 6. 12. 2026

Na žádost uživatele (větev `chapter-13`):

- **Jitter v `fig-logit-linearita-predikce`:** body jsou rozptýleny jen vodorovně,
  `position_jitter(width = 1, height = 0, seed = 2026)`; svislá poloha zůstává přesným predikovaným
  logitem, loess se počítá z původních hodnot. Šířka 1 byla zvolena podle vykresleného grafu: sloupce
  tlaku (téměř jen 50–80 mmHg po desítkách) se rozšíří do úzkých pruhů a rovnoběžné pásy u tepu zůstávají
  čitelné. Upraveny jsou `fig-cap`, `fig-alt` a věta u `geom_rug()` v oddílu o spline křivce, která
  jitter nově jen připomíná.
- **Nepovinný sbalený blok „Nepovinně: druhy reziduí v logistické regresi“** v `sec-logit-rezidua`
  (nahrazuje dřívější závorku o druzích reziduí). Podkladem je přehled, který uživatel dodal jako soubor
  Markdown (výstup konverzace s ChatGPT; odkaz na sdílenou konverzaci nešel bez přihlášení načíst).
  Převzata je struktura a vzorce; terminologie je sjednocena s knihou („deviační“ místo „devianční“,
  „odezvová (surová)“, „leverage“, značení $\hat{p}$). Doplněno: výpočet na smyšleném studentovi
  ($y = 1$, $\hat{p} = 0{,}1$), srovnání druhů na třech studentech modelu 3, kontrola součtů čtverců,
  podíl standardizovaných reziduí za ±2 (239 studentů, 8,0 %, všichni s depresivními symptomy),
  kvantilová rezidua přes `statmod::qresid()` se seedem 2026 a jejich Q-Q graf
  (`fig-logit-kvantilova-rezidua`), odkaz na parciální rezidua z L09. Tvrzení podkladu, že deviance ani
  $X^2$ nemají u individuálních binárních dat rozdělení χ² s $n - p$ stupni volnosti, je ilustrováno
  hodnotami modelu 3 ($X^2$ = 2989,9, deviance 2086,7, 2993 stupňů volnosti). Doplněny zdroje Dunn &
  Smyth (1996) a dokumentace `glm.summaries`, `influence.measures`, statmod a DHARMa (stav 200 dne
  6. 12. 2026).
- **Balíček statmod** je nově v `scripts/00_instalace_balicku.R` a `.github/workflows/publish.yml`.
- `quarto/_verification/check-html.cjs` počítá mezi sbalené bloky i ty s titulem začínajícím
  „Nepovinně“ a u nich nevyžaduje popisek „Ukázat řešení“; `check-lesson-13.R` ověřuje nové hodnoty.
- Navazující dokumentace: `docs/mapa_ucebnice.md`, `docs/terminologie.md` (odezvové, Pearsonovo,
  pracovní a kvantilové reziduum; poznámka u standardizovaného rezidua), `osnova/obsah_13.txt`
  (nepovinná rozšíření). Test `tests/test_13.txt` se nemění.

## Třináctá kapitola: redakce uživatele a připomínky, 6. 12. 2026

Uživatel kapitolu jazykově redigoval a poslal 17 připomínek (větev `chapter-13`). Jeho úpravy jsou
zachovány; opraveny v nich byly překlepy, gramatika a několik věcných nepřesností (viz níže).

- **Terminologie podle volby uživatele:** *likelihood-ratio test* je v celé knize „test poměru
  věrohodností“ (dříve „test poměrem věrohodností“, i v `docs/`); PPV a NPV jsou „prediktivní hodnota
  pozitivního / negativního testu“ (nikoli „pozitivní prediktivní hodnota“); „nepravidelný rytmus jídel“
  je „nepravidelné stravování“ („stravuje se nepravidelně“); poměr pravděpodobností se nově nazývá
  i „relativní riziko“. Slovník je doplněn.
- **Opravy v redakci uživatele:** překlepy a gramatika (například „vyzakoval“, „nárůků“, „porovat“,
  „konrétní“, „uvazřeným“, „straují“, „spatá“, „očekávný“, „jení … spolehlivošti“, „modely modely“,
  „Příklad zápis“, dvojí „protože“ u `cut_number()`, „by … vykazovat“ v kalibraci). Věcně: „souvisejí
  jinými prediktory“ měnilo smysl (správně „s tímto prediktorem i se závislou proměnnou“); „než
  předkládá náš binární logistický model“ → „než předpokládá logistický model“; popis hodnot tlaku
  zpřesněn (jednociferné hodnoty, po převodu téměř jen 50–90 mmHg); v Zápisu výsledků přepsány rozbité
  věty a věta o interakci, která podle uživatele zněla, jako by šance byla nejvyšší u studentů bez
  úzkostných symptomů. Nově je výslovně řečeno, že poměr šancí pro potíže se zapamatováním je vyšší
  u studentů bez úzkostných symptomů, ale nejvyšší pravděpodobnost (65,8 %) mají studenti s oběma
  potížemi. V Závěru „prostému součtu obou efektů“ → vynásobení poměrů šancí v modelu bez interakce
  a „většina žádnou ze sledovaných potíží nevykazuje“ → „nemá úzkostné symptomy ani potíže se
  zapamatováním“ (nepravidelně se stravuje třetina studentů, tvrzení tedy neplatilo).
- **Připomínky zapracované do textu:** podíly podle tlaku zaokrouhleného na desítky
  (`round(digits = -1)`, blok `l13-podily-tlak`); řádková procenta kontingenční tabulky (`l13-tabulka-procenta`,
  `adorn_*` z L07); `as.integer()` místo `as.numeric()` u `deprese_01`; přeformulováno „konstantní“
  u koeficientů; výpočet deviance po studentech (`l13-deviance-prispevky`, `l13-deviance-soucet`; součty
  se shodují s *Residual* a *Null deviance*, deviační reziduum jako odmocnina příspěvku); konkrétní
  vysvětlení „nečekaného“ směru u tepu; „vypovídací hodnota modelu“ nahrazena přírůstkem pseudo-*R*²;
  smyšlený příklad nekolabovatelnosti poměru šancí (tabulka `tbl-logit-mood`, Mood, 2010); odstavec
  o škálování na 2 SD (Gelman, 2008) jen v textu, graf beze změny; odkaz na výstup `emm_3`; průměr
  a medián v histogramu predikcí; prediktivní hodnoty obou testů v klasifikační tabulce a v `l13-ukazatele`;
  body hranic 0,1–0,5 v ROC křivce (`l13-roc-hranice`, `geom_text(check_overlap = TRUE)`, protože body
  0,2 a 0,3 splývají: predikci mezi 0,2 a 0,3 má jen 7 studentů); nový oddíl `sec-logit-nejistota`
  s intervaly `binom.test()` a `pROC::ci.auc()` (DeLong) a poznámkou o optimismu hodnocení na
  trénovacích datech.
- **Barevné skupiny (na žádost uživatele):** proměnná `kombinace` (čtyři kombinace úzkostných symptomů
  a potíží se zapamatováním, `case_when()`) a paleta Okabe–Ito se šedou pro největší skupinu
  (`barvy_kombinace`). Barví histogram predikcí, graf reziduí (místo barvy podle depresivních symptomů;
  pásy jsou rozlišitelné znaménkem rezidua) a graf predikovaných logitů (loess je černý a barva je jen
  ve vrstvě bodů, aby vznikla jediná křivka). Komentáře a alternativní texty jsou přepsány podle
  skutečných obrázků.
- **Připomínky bez změny kódu:** `show_dots = TRUE` v `binned_residuals()` ovlivňuje jen graf `plot()`
  z balíčku see (s 3001 body trvá asi 0,3 s), který kapitola záměrně nepoužívá (viz výše); jednotlivá
  rezidua (±1) by navíc stlačila osu průměrů (±0,05). Místo `geom_jitter()` u spline křivky je
  `geom_rug()` (z L12): body 0/1 by vyžadovaly osu 0–100 % a křivky by se slily.
- **Nový balíček pROC** (místně 1.19.1) jen pro `ci.auc()`: instalační blok kapitoly,
  `scripts/00_instalace_balicku.R` a `.github/workflows/publish.yml`.
- **Zdroje:** Gelman (2008), DeLong et al. (1988) a Robin et al. (2011) ověřeny ve scite 6. 12. 2026
  (scite uvádí u Gelmana rok online vydání 2007, kniha cituje ročník časopisu 2008); stránka pROC
  vrací stav 200.
- **Kontroly:** `check-lesson-13.R` ověřuje nově podíly podle tlaku v desítkách, řádková procenta,
  příspěvky k devianci a jejich součty, skupiny `kombinace`, prediktivní hodnoty, body hranic ROC
  (shoda se senzitivitou spočítanou přímo), intervaly spolehlivosti, polohu skupin v grafu reziduí
  a krajní hodnoty tepu pod spline křivkou; `l13-auc-ci` je mezi bloky, které poprvé načítají balíček.
  `check-html.cjs` snímá v lekci 13 navíc histogram predikcí, graf reziduí a graf predikovaných logitů.
  Ověřeno místně 6. 12. 2026: `check-lesson-13.R` a `check-dokumentace.R` prošly, celá kniha se
  vykreslila bez varování a `check-html.cjs` nehlásí chyby (lekce 13: 9 sbalených řešení, 132 bloků
  kódu s funkčním „Zkopírovat“, mobilní šířka 390 px); snímky nových grafů prohlédnuty.
- **Obsah pro interaktivní osnovu:** `osnova/obsah_13.txt` (13 odrážek) popisuje lekci v této verzi.
- **Test:** `tests/test_13.txt` má 10 otázek (srovnání modelů na různých datech, poměr šancí a relativní
  riziko, pořadí úrovní závislé proměnné, poměr šancí v z-skórech, test poměru věrohodností, predikce
  v logitech z `augment()`, interakce, podíl správně zařazených, AUC s intervalem, linearita v logitu).
  Čísla a chování kódu ověřena v čisté relaci R (mimo jiné chyba `anova()` u modelů s 4184 a 3001
  pozorováními, `.fitted` −2,32 bez `type.predict`), struktura zkontrolována skriptem. Rozložení
  správných odpovědí r1–r4: 2/3/3/2. Import do IS MUNI neověřen.

## Grafy z R ve formátu SVG, 3. 12. 2026

Na žádost uživatele kniha vykresluje grafy z R do SVG místo PNG (větev `codex/grafy-svg`). Text
a kód kapitol se nezměnil; snímky RStudia zůstávají v PNG.

- **Změna:** `fig-format: svg` v `_quarto.yml` a filtr `quarto/svg-plots.lua`.
- **Proč filtr:** R zapisuje SVG v měřítku 72 bodů na palec. Při samotném přepnutí formátu se graf
  v textu zmenšil ze 747 na 504 px a lightbox jej při šířce okna 1440 px nezvětšil (504 px místo
  1254 px). Filtr nastavuje šířku 120 px na palec v textu a dvojnásobnou vlastní velikost SVG, tedy
  stejné hodnoty, jaké mělo PNG (`fig-dpi: 120`, retina). Zachovává i rozdílné šířky podle
  `fig-width` a další zvětšení kliknutím v lightboxu. Řešení v CSS by vyžadovalo výjimky pro užší
  grafy a přišlo by o zvětšení kliknutím.
- **Zařízení:** `svg()` základního R ukládá písmo jako křivky, takže čeština vypadá všude stejně.
  Vyzkoušený `svglite` dává zhruba třetinové soubory, ale písmo závisí na fontech v počítači
  čtenáře a balíček by přibyl mezi závislosti.
- **Velikost:** 111 grafů zabírá 20,4 MB (PNG 3,3 MB), po kompresi gzip přibližně 2,8 MB. Největší je
  `fig-logit-linearita-predikce` (2,3 MB).
- **Beze změny:** `podklady/` a `opakovani/` mají vlastní nastavení a zůstávají u PNG.
- **Kontrola:** `check-html.cjs` nově ověřuje, že jsou všechny grafy v SVG, že jejich vlastní velikost
  je dvojnásobkem šířky v textu a že lightbox první graf kapitoly zvětší.

Ověřeno místně (Windows, R 4.5.1, Quarto 1.10.19): render celé knihy a kontroly `check-r.R`
a `check-html.cjs`. HTML kapitol 2 až 12 s grafy se od verze s PNG liší jen příponou obrázků; kapitola
13 navíc dvěma místy textu, protože předchozí místní render byl starší než poslední úprava lekce.
Všech 111 grafů má stejnou šířku jako PNG (výška se liší nejvýše o 2 px) a bylo porovnáno s PNG
i prohlédnuto; liší se jen metrika písma. Lightbox a jeho zvětšení byly vyzkoušeny na vysokém, užším
a hustém grafu při šířce 1440 px, zobrazení a lightbox i při 390 px.

Na GitHub Actions selhávala kontrola HTML už po sloučení lekce 13 (i na `main`): vložený kód
`Number of Fisher Scoring iterations: 4` se v odrážce nezalomil (`white-space: pre`) a s širším
písmem na Linuxu rozšířil mobilní stránku na 404 px z 390 px. Pravidlo v `quarto/lesson.css` vložený kód
v odstavcích a odrážkách na displejích do 768 px zalamuje; bloky kódu, výstupy a tabulky nemění.

## Třináctá kapitola: logistická regrese, 3. 12. 2026

Nová kapitola `quarto/lekce_13.qmd` (větev `codex/lekce-13`): jedna analýza krok za krokem na datech
o zdraví studentů univerzity v Nice. Má osm průběžných cvičení a samostatně spustitelnou závěrečnou
úlohu; všech 9 řešení je sbalených. Kapitola má 92 bloků kódu a 14 grafů.

### Podklady

Všechny podklady jsou místní soubory uživatele a v Gitu nejsou:

- `zdroje/logisticka_regrese_zadani.docx`: starší zadání seminárního úkolu pro JASP (osm úkolů), SHA-256
  `131208f42088f1da0d99b1dba7d7bacc6afb2084c107a15c25be7b0412a914d4`.
- `zdroje/Tran_et_al_2017.pdf`: článek, ze kterého data pocházejí, SHA-256
  `62856453830428d56021b3c1144126c0f6403c600647b8cbbb0a5ed10219a83a`.
- `scripts/lekce_13_logistická_regrese.R`: ukázky diagnostiky na jiných datech (odchody zaměstnanců),
  SHA-256 `e3f4a46184a796d3fbabc136a8d5fee3f45f73551d33ce32088720c541aeb327`. Z něj jsou převzaty jen
  postupy: podíly v intervalech, spline křivka přes `geom_smooth(method = "gam")`, kalibrace a rezidua
  po intervalech.
- `zdroje/erasmus.html`: export z JASP (rozchody během Erasmu), SHA-256
  `b080aaa92d79323c7339d219edd535cfc690aa662e688c2359d921d6a8fe47b5`. Inspirace pro podíly podle
  prediktorů před modelem, výklad přes predikované pravděpodobnosti, grafy podmíněných predikcí a graf
  reziduí se dvěma pásy.
- `data/raw/Data_French_students.xls` (4184 × 62). Veřejný výřez `data/clean/zdravi_studentu.rds`,
  jeho mapování, licenci (CC0) a kontrolní součty popisuje `data/README.md`; vytváří jej
  `scripts/prepare_lesson_13_data.R`.

### Rozhodnutí uživatele

- Připravený soubor je RDS s českými názvy a hotovými faktory. Základní příprava (názvy, překlad
  kategorií, výběr sloupců) není součástí kapitoly; kontrola jednotek tlaku, průzkum chybějících hodnot
  a tvorba analytického vzorku ano.
- Kapitola ukazuje načtení přímo z URL (pevný commit `e7e13d5` s daty).
- Explorační srovnání souvislostí u mužů a žen uživatel po úvaze vypustil. Pohlaví vystupuje jen jako
  běžný prediktor v závěrečné úloze.
- Graf logitu predikcí proti prediktoru, který k linearitě kreslí JASP, kapitola na dotaz uživatele
  obsahuje, ale s vysvětlením, proč linearitu sám neověřuje (viz níže).

### Analytická rozhodnutí a odchylky od zadání

- **Úplné případy pro všechno.** Tep chybí u 386 a diastolický tlak u 1073 studentů; oba údaje má 3001.
  Kontingenční tabulka, všechny tři modely i hodnocení predikcí proto pracují s týmiž 3001 studenty,
  jinak by vnořené modely nebyly srovnatelné. Zadání pro JASP počítalo šance z tabulky všech 4184
  studentů. Dopad: neadjustovaný poměr šancí pro potíže se zapamatováním je 12,3 místo 13,66; hodnotu
  13,66 (shodnou s tabulkou 4 článku) kapitola uvádí v analýze citlivosti jako kontrolu přípravy dat.
- **Chybění není zcela náhodné.** Úplné údaje má 13,2 % studentů s depresivními symptomy oproti 11,2 %
  u vyřazených (χ²(1) = 2,84, *p* = 0,092) a podíl úplných se liší podle oboru (63,8 až 82,6 %).
  Kapitola to ukazuje a ověřuje dopad modelem bez tepu a tlaku na všech 4184 studentech; závěry pro
  dichotomické prediktory se nemění. Vícenásobná imputace je jen zmíněna.
- **Jednotky tlaku.** Zdroj uvádí mmHg, hodnoty jsou v centimetrech. Kapitola násobí deseti jen
  diastolický tlak, který vstupuje do modelu; systolický je předmětem cvičení 1. Krajní hodnoty tepu
  a tlaku se neopravují ani nevyřazují.
- **Tep a tlak jako z-skóry** spočítané až na analytickém vzorku (*M* = 73,6, *SD* = 11,0; *M* = 67,3,
  *SD* = 9,4). Cvičení 4 ukazuje tentýž model s jednotkou deset tepů a deset mmHg.
- **Interakce zápisem `uzkost * potize_zapamatovani`** místo ručně vytvořené součinové proměnné ze
  zadání; jde o týž model.
- **Křehkost interakce je součástí výkladu.** Test přírůstku vychází χ²(1) = 5,04, *p* = 0,025, ale odhad
  stojí na 20 studentech s oběma potížemi. Bez šesti pozorování s nejvyšší Cookovou vzdáleností je
  poměr šancí interakce 0,36 [0,10; 1,50], *p* = 0,13; stejně dopadne, když se u dvou z nich odpověď
  obrátí (ověřuje `check-lesson-13.R`). Hlavní analýzou zůstává předem určený model se všemi studenty.
- **Predikce.** Kromě hranice 0,5 ze zadání kapitola ukazuje hranici pro senzitivitu 80 % (0,088) a ve
  cvičení 7 hranici rovnou podílu jevu (0,132), aby bylo vidět, že volba hranice není statistická otázka.
  Termín „podíl správně zařazených“ nahrazuje „přesnost“, která je v knize vyhrazena přesnosti odhadu.
- **Linearita v logitu ve třech krocích:** (1) graf predikovaných logitů proti prediktoru jako v JASP
  s vysvětlením, že je lineární z definice modelu a neobsahuje závislou proměnnou; (2) logity
  pozorovaných podílů v intervalech tepu proti logitu průměrné predikce; (3) spline křivka proti
  logistické křivce. Boxův–Tidwellův test ze zadání je nepovinný oddíl (*p* = 0,99 a 0,94). Tvrzení
  v kroku 1 bylo při plánování ověřeno na datech z podkladového skriptu, kde je vztah zřetelně
  nelineární: modelové logity po decilech dávají téměř přímku (*r* = −0,99), pozorované ne (*r* = −0,61).
- **Analýza citlivosti** má tři varianty téhož modelu s interakcí (model 3; bez tepu a tlaku na 3001;
  bez tepu a tlaku na 4184). Schválený plán počítal s jedním modelem bez interakce; tři varianty
  oddělují dopad vypuštění prediktorů od dopadu přidání studentů.
- **Závěrečná úloha** opakuje analýzu s úzkostnými symptomy jako závislou proměnnou a s pohlavím mezi
  prediktory (OR = 2,68 pro ženy; tep a tlak bez souvislosti).

### Odchylky od podkladového skriptu

- Data o odchodech zaměstnanců ani aditivní model (GAM) jako samostatný model kapitola nepřebírá.
- `stat_summary(fun.data = mean_cl_normal)` a `mean_cl_boot` vyžadují balíček Hmisc; nahrazuje je
  `summarise()` s ručně spočítanou směrodatnou chybou a `geom_pointrange()`.
- Kalibrace a rezidua po intervalech používají `cut_number()` místo `cut_interval()`: při intervalech
  stejné šířky by téměř všichni studenti skončili v prvním (predikce jsou většinou pod 0,2).
  U tepu a tlaku naopak `cut_number()` selže nebo dá nevhodné hranice, proto `cut()` s `breaks`.
- `performance::binned_residuals()` se volá s `residuals = "response"`. Deviační rezidua
  u vzácného jevu nemají nulový průměr a funkce pak u téhož modelu hlásí špatnou shodu (jen asi
  polovina intervalů uvnitř mezí). Výchozí byla do verze 0.18.0 balíčku performance; od ní jsou
  u dichotomické závislé proměnné výchozí rozdíly od predikované pravděpodobnosti. Místní prostředí
  má verzi 0.15.2, CI 0.20.0; první běh CI proto selhal na kontrole, která se spoléhala na staré
  výchozí chování, a kapitola i kontrola teď typ reziduí uvádějí výslovně. Graf z balíčku see má anglické popisky a u těchto dat je nepřehledný,
  proto kapitola rezidua po intervalech počítá a kreslí sama a funkci používá jen pro srovnání verdiktu.
- Klasifikační tabulka přes `count()` a ROC přes yardstick místo balíčku caret; 95% místo 99% intervalů;
  orientační hranice pro „malý“ a „velký“ poměr šancí kapitola neuvádí.

### Pasti, na které kapitola výslovně upozorňuje

`glm()` modeluje druhou úroveň faktoru; poměr šancí není poměr pravděpodobností (12,3 oproti 5,19);
`glm()` tiše vyřazuje neúplné řádky; interval pro pravděpodobnost se počítá v logitech (přímý výpočet
dá pro studenta se všemi potížemi horní mez 100,4 %); emmeans bez `at` průměruje přes úrovně faktorů
se stejnou vahou (45,7 % místo 8,9 %); yardstick bez `event_level = "second"` vrátí AUC 0,313; podíl
správně zařazených 87,5 % je jen o necelý bod nad 86,8 % při tvrzení „nikdo“; separace u interakce
finančních potíží a potíží se zapamatováním (koeficient 10,8, směrodatná chyba přes 300).

### Co kapitola ze zadání nepřevzala

Pokyny k protokolu a k ovládání JASP a ručně vytvořenou součinovou proměnnou. Všech osm okruhů zadání
(popis dat a jednotky tlaku, šance z tabulky, modely po blocích, interakce, klasifikace a ROC, predikce
pro konkrétního studenta, předpoklady) kapitola obsahuje.

### Zdroje

Popis studie (náhodný výběr studentů k prohlídce, období září 2012 až červen 2013, dotazník vyplňovaný
se sestrou, šest lékařů, definice pozitivního screeningu deprese a úzkosti) odpovídá oddílům *Study
population*, *Procedure* a *Measures* článku; četnosti souhlasí s jeho tabulkami. DOI všech článků
a knih v oddílu „Zdroje“ byly ověřeny ve scite 3. 12. 2026 (Tran et al., 2017; datová sada na Dryadu;
Hosmer et al., 2013; Gelman et al., 2020; Davies et al., 1998; Mood, 2010; Ai & Norton, 2003;
Nagelkerke, 1991; Tjur, 2009; Van Calster et al., 2019; Peduzzi et al., 1996; Albert & Anderson, 1984;
Box & Tidwell, 1962). Odkazy na dokumentaci balíčků a na R4DS vracely 3. 12. 2026 stav 200. Hranice
AUC 0,7 pro „přijatelné rozlišení“ je uvedena podle Hosmera et al. (2013); kniha sama čtena nebyla,
údaj je obecně citovaný. R4DS logistickou regresi neprobírá, cvičení jsou vlastní.

### Navazující soubory

`_quarto.yml` (kapitola a datový soubor), `index.qmd`, nový balíček yardstick
v `scripts/00_instalace_balicku.R` a `.github/workflows/publish.yml`, oddíl „Lekce 13“ a zpětné odkazy
v `docs/mapa_ucebnice.md`, oddíl „Logistická regrese“ v `docs/terminologie.md`, `docs/provoz.md`.
Mimo tuto změnu zůstávají `tests/test_13.txt`, `osnova/obsah_13.txt` a `podklady/podklady_13.qmd`
(test a obsah osnovy přibyly 6. 12. 2026, viz první oddíl; podklady zatím chybějí).

### Jazyková redakce, 3. 12. 2026

Redakce nemění kód, čísla ani osnovu. Nahrazeny jsou kalky z angličtiny a neobratné formulace („doklad není
silný“, „tiše vyřadí“, „předpoklad drží“), „šance na depresivní symptomy“ je sjednocena na „šance depresivních
symptomů“ a tři bloky kódu dostaly úvodní větu. Šest rovnic je vysázeno jako samostatné vycentrované
rovnice v LaTeXu a zkratka *OR* je kurzivou (i v `docs/terminologie.md`).

### Ověření

Nový `check-lesson-13.R` (zapojený do `check-r.R`) spouští všech 89 vykonávaných bloků včetně řešení
v čisté relaci bez neočekávaných varování a ověřuje čísla citovaná v textu: četnosti a jednotky,
počty a vzorce chybění, analytický vzorek, šance a poměry šancí z tabulky i z modelů, deviance a testy
poměru věrohodností, intervaly, pseudo-*R*², predikce s intervaly, výstupy emmeans, klasifikační
tabulky pro tři hranice, AUC, kalibraci, rezidua po intervalech, podíly v intervalech tepu a tlaku,
shodu spline a logistické křivky, VIF, vlivná pozorování, separaci, Boxův–Tidwellův test, analýzu
citlivosti a závěrečnou úlohu včetně samostatného spuštění. `check-lesson-13-downloads.R` ověřil, že
adresa připnutá na commit `e7e13d5` vrací soubor shodný s místním (MD5). Při kontrole výstupů proti
textu bylo opraveno několik formulací: popis studie podle článku, hranice standardizovaných reziduí
(2,5 místo 2), věta o hranici 0,088, rozsah tepu v grafu predikcí (41 až 123, ne 40 až 124), „přibližně
stejně velké“ skupiny u `cut_number()` (106 až 192 studentů kvůli shodným predikcím), dvě hlášení
v tabulce „Časté potíže“ podle skutečných zpráv R (*y values must be 0 <= y <= 1*, *Failed to fit
group*) a čtyři alternativní texty grafů podle skutečných obrázků. Všech 14 grafů bylo prohlédnuto;
u dvou grafů se spline křivkou byl popisek svislé osy rozdělen na dva řádky, protože se nevešel.

Render celé knihy (Quarto 1.10.19 dodávané s RStudiem, R 4.5.1, UTF-8 locale), `check-r.R` (všechny
kapitoly včetně `check-dokumentace.R`) a `check-html.cjs` prošly 3. 12. 2026; kontrola HTML běžela
v nainstalovaném Chromu přes `CHROME_PATH`. `check-html.cjs` je rozšířen na třináct kapitol (seznam
kapitol, názvů a cílů osnovy, výčet `_book/data/clean`, větev pro lekci 13 s jedním souborem ke stažení,
klávesnicově dostupnými tabulkami a vlastními snímky). Třináctá kapitola: 9 sbalených a rozbalitelných
řešení, kopírování 121 ukázek kódu, 14 grafů s lightboxem a alternativním textem, 842 místních cílů
odkazů, žádná chyba JavaScriptu, mobil 390/390 px.

Omezení: publikovaná stránka na GitHub Pages a běh GitHub Actions ověřeny nebyly (proběhnou až
u pull requestu). Balíček yardstick je v CI nový. Test, obsah pro interaktivní osnovu a podklady
k semináři k lekci 13 zatím neexistují.
## Dvanáctá kapitola: sazba rovnic, 3. 12. 2026

Obě rovnice modelu s interakcí (oddíl `sec-moderace-pojem`) jsou vysázeny jako samostatné vycentrované rovnice
v LaTeXu, stejně jako v kapitolách 6, 7 a 9; symboly v okolním výkladu mají týž řez písma.
Obsah rovnic, kód ani výsledky se nemění.

## Dvanáctá kapitola: různorodost hodnocení, popisky grafů a „rozdílné rozptyly“, 29. 11. 2026

Úpravy na podnět uživatele (větev `codex/lekce-12-variabilita`).

- **Nepovinný oddíl `sec-moderace-variabilita`** (za cvičením 8, před zápisem výsledků; bez cvičení
  a bez otázky v testu). Podnět uživatele: absence protestu může při vysokém vnímaném sexismu
  zvyšovat různorodost reakcí (soucit × odsouzení oběti, která mlčením udržuje diskriminaci) a efekt
  manipulace na variabilitu bývá přehlížen. Oddíl je výslovně explorační. Obsah: tercily
  `cut_number()` (SD v horním tercilu bez protestu 2,05, v protestních skupinách 0,61 a 0,51),
  výpis jedenácti hodnocení (5 ≥ 6, 4 ≤ 3,66; tři ze čtyř nejnižších od vrcholových manažerek, což
  text zmiňuje jako alternativu s upozorněním, že pozice je doplněná pro výuku), graf absolutních
  reziduí s loess (`se = FALSE`) a model `abs(.resid) ~ pozice + (k_protest + k_typ) * sexism_c`:
  `k_protest` −0,27 [−0,50; −0,03]; interakce se všemi −0,07 (*p* = 0,62), bez id 93 −0,33
  [−0,58; −0,07] (*p* = 0,012). Alternativy: efekt stropu, malé počty, post hoc volba. Modely polohy
  a měřítka (GAMLSS) jen zmíněny. Zdroje Bryk & Raudenbush (1988) a Rigby & Stasinopoulos (2005)
  ověřeny ve scite. Předběžně zkoušené `nlme::gls()` s `varIdent`/`varExp` ukázalo rozdíl rozptylů
  mezi skupinami (LR test *p* < 0,001), lineární závislost rozptylu na sexismu ne; do lekce
  nezařazeno (nový balíček, mimo úroveň kurzu). Krátké odkazy na oddíl přibyly v `sec-moderace-popis`
  a `sec-moderace-rozptyly`.
- **Graf `fig-moderace-predikce`:** svislé čáry mají popisky „−1 SD“, „M“, „+1 SD“ přes
  `annotate("text", y = Inf, ...)` (nová funkce, vysvětlena u grafu). Uživatel napsal „+2SD“; čáry
  jsou na M ± 1 SD, proto „+1 SD“.
- **Graf `fig-moderace-jn`:** `geom_rug()` s `position_jitter(width = 0.03, height = 0, seed = 2026)`
  a `alpha = 0.3`. Jitter vyžaduje estetiku y, proto `aes(x = sexism, y = 0)` a `sides = "b"`
  (vysvětleno v textu). Šířka 0,03 je menší než polovina kroku hodnot (0,12–0,13).
- **Terminologie:** „nestejné rozptyly“ → „rozdílné rozptyly“ (nadpis `sec-moderace-rozptyly`, věta
  v témže oddílu, mapa, `osnova/obsah_12.txt`, zpětná vazba v `tests/test_11.txt`, klíč beze změny);
  pravidlo zapsáno u homoskedasticity v `docs/terminologie.md`. „Nestejně velké skupiny“ a „nestejné
  zastoupení“ zůstávají, netýkají se rozptylů.
- **Obsah pro osnovu:** body o diagnostice a multikolinearitě sloučeny, přibyla odrážka „Nepovinná
  rozšíření“ (13 odrážek).
- **Kontroly:** `check-lesson-12.R` ověřuje tercily, SD, výpis hodnocení a koeficienty obou modelů
  absolutních reziduí.

## Dvanáctá kapitola: data csv2 a standardizované koeficienty, 29. 11. 2026

Úpravy na podnět uživatele po sloučení PR #55 a #56 (větev `codex/lekce-12-uprava`).

- **Data ve formátu csv2:** `data/raw/Garcia_v5_2026.csv` měl čárku mezi sloupci a desetinná
  čísla s čárkou v uvozovkách, takže lekce musela vysvětlovat `locale(decimal_mark = ",")`
  a ukázku tiché chyby (487 místo 4,87). Na žádost uživatele je soubor převeden na csv2
  (středník, desetinná čárka, UTF-8 bez BOM, LF; hodnoty `identical()`, podrobnosti
  v `data/README.md`) a lekce jej načítá `read_csv2()` známou z L05. Blok `l12-nacteni-chybne`
  a odstavec o `locale` vypadly; zůstala věta, že `read_csv()` by dal jediný sloupec. Pevná URL
  v `l12-url-nacteni` ukazuje na commit `80cfd7a` s novým souborem (dříve `b34ab67`). Upraveny
  řádky v „Rozhodnutí“ a „Časté potíže“, řešení závěrečné úlohy a odkaz v „Zdrojích“.
- **Standardizované koeficienty moderace** (nový oddíl `sec-moderace-beta` za cvičením 7 a cvičení 8):
  uživatel navrhl `stdmod::std_selected_boot()` se standardizací jen závislé proměnné
  a moderátoru. Po srovnání dokumentace zvolil `betaselectr::lm_betaselect()` (CRAN 0.2.4): stdmod
  se už aktivně nevyvíjí a sám odkazuje na betaselectr a jeho `Std. Error` a *p* jsou z OLS,
  kdežto interval z bootstrapu. betaselectr vypisuje bootstrapové SE, percentilový interval
  i asymetrickou bootstrapovou *p*-hodnotu (ověřeno: `Pr(Boot)` = 2 · podíl odhadů pod nulou).
  Bodové odhady se shodují s `lm()` na datech se `scale()` sympatií a vnímaného sexismu. Text
  zmiňuje, že `betaDelta::BetaDelta()` z L09 by pro interakci dala β 0,19 (standardizuje kódy
  kontrastů i součin). Hodnoty v textu: `k_protest` 0,36 [−0,04; 0,72], interakce 0,41
  [−0,08; 0,93], *p* = 0,099; ve cvičení 8 (jen sympatie) interakce 0,49 [−0,09; 1,16]. Vše při
  `bootstrap = 5000, iseed = 2026`. Doplněn zápis APA, „Co se naučíte“, „Rozhodnutí“, „Časté potíže“,
  „Co si odnést“ a dva zdroje (Cheung et al., 2022; Sun et al., 2026; oba ověřeny ve scite).
- **Test:** otázka „Desetinná čárka při importu“ vypadla; podle uživatele má test místo importu
  zkoušet analýzu. Nová otázka „Standardizovaný koeficient interakce“ (správně r1) je za otázkou
  o HC3. Rozložení správných odpovědí r1–r4: 3/3/2/2. Import do IS MUNI neověřen.
- **Kontroly:** `check-lesson-12.R` ověřuje import csv2, jeden sloupec u `read_csv()`, absenci
  `locale` v kapitole a všechny citované standardizované koeficienty; `check-lesson-12-downloads.R`
  čte `read_csv2()` a prošel proti nové pevné URL. betaselectr je doplněn do seznamu balíčků
  v `.github/workflows/publish.yml` a `scripts/00_instalace_balicku.R`; první běh CI selhal,
  protože tam chyběl.
- **Obsah pro interaktivní osnovu:** `osnova/obsah_12.txt` (13 odrážek) popisuje lekci v této
  verzi; pravidla pro obsahy přidává samostatný PR #58 do `AGENTS.md`.

## Dvanáctá kapitola: redakce uživatele a připomínky, 29. 11. 2026

Uživatel kapitolu jazykově redigoval (přibližně 70 vět) a poslal připomínky. Jeho úpravy jsou
zachovány; opraveny v nich byly jen překlepy a jedna věcná nepřesnost (viz níže).

- **Faktor `protest`:** podle volby uživatele se faktor experimentální podmínky jmenuje `protest`
  (dříve `skupina`) a má krátké úrovně „žádný“, „individuální“, „kolektivní“. Přepisuje číselný kód,
  proto kontrola přiřazení porovnává četnosti před převodem a po něm; text i tabulka potíží
  upozorňují, že opakované spuštění bloku dá samé `NA`. Názvy koeficientů jsou
  `protestindividuální`, `protestkolektivní`, …; názvy kontrastů („protest - bez protestu“)
  a volný text („skupina bez protestu“) se nezměnily. Panely bodového grafu používají
  `labeller = label_both` („protest: žádný“), legenda grafu predikcí má titulek „Protest“.
  Popisek bloku `l12-pozice-skupina` se změnil na `l12-pozice-protest` (nikde se na něj neodkazuje).
- **Pozice ve firmě:** obě místa s interpretací koeficientů pozice (model bez interakce,
  `model_moderace`) nyní uvádějí i `pozicestřední management` (0,22, 95% CI asi −0,34 až 0,78;
  jen 15 osob). Řešení závěrečné úlohy doplňuje oba koeficienty pozice pro `respappr`
  (−0,73 a −1,42, oba statisticky významné).
- **Průměrování přes pozice:** poznámka emmeans u `emtrends()` se nově vysvětluje jako obecné
  hlášení bez vlivu na směrnice (pozice v modelu neinteraguje). Nový graf
  `fig-moderace-predikce-pozice` ukazuje predikce zvlášť pro každou pozici: stejné přímky posunuté
  o koeficienty pozice, výslovně jako důsledek specifikace modelu, ne zjištění z dat.
- **Grafy:** do `fig-moderace-predikce` přibyly svislé tečkované čáry na hodnotách 4,28/5,11/5,93
  (`geom_vline()` se vysvětluje zde, v oddílu JN jen odkazem). V `fig-moderace-jn` je oblast
  významnosti zvýrazněna druhým `geom_ribbon()` s vlastním `data`; mřížka moderátoru se zjemnila
  z kroku 0,1 na 0,01, aby barevný pás začínal u hranice bez mezery. Hodnoty 5,0/5,2/4,4 v textu
  se tím nemění.
- **Rozptyly a odlehlé případy:** k tabulce reziduí přibylo IQR (1,32/1,03/1,23 proti SD
  1,26/0,66/0,92) a výpis pěti nejnižších standardizovaných reziduí (id 9, 93, 122, 99 ze skupiny
  bez protestu, 107 z kolektivního protestu). Kapitola nyní vysvětluje, že rozdílné rozptyly
  vytváří hlavně několik velmi nízkých hodnocení a že robustní chyby a analýza citlivosti nejsou
  nezávislé kontroly. Ověřeno mimo kapitolu: bez id 9 a 93 klesne SD skupiny bez protestu na 1,00
  a Levenův test na *p* = 0,06; robustní chyba směrnice bez id 93 klesne z 0,38 na 0,30
  (stále nad klasickou 0,19), proto text netvrdí, že ji způsobuje jen účastnice 93.
- **Formulace „žádný efekt/rozdíl“:** na dvanácti místech nahrazeny odhadem blízkým nule nebo
  rozdílem, který není statisticky významný; „signifikantní“ nahrazeno „statisticky významný“.
- **Multikolinearita:** doplněno, že vysoký VIF v necentrovaném modelu správně popisuje nepřesný
  efekt při moderátoru 0, že VIF centrovaného modelu ukazuje jen podstatnou multikolinearitu
  a proč kapitola nepoužívá `car::vif(type = "predictor")`. Tato volba spojuje prediktor
  s moderátorem do jedné skupiny a jejich souvislost neposuzuje: v modelu `y ~ x * z` dala při
  cor(x, z) = 0,94 GVIF = 1 (aditivní model VIF = 8,7); dokumentace `car` ji označuje za
  experimentální. Na to upozornil uživatel.
- **Jména autorky:** mimo závorky „Donny Garciové“ a „Garciová a její kolegové“; citace v závorkách
  a seznam zdrojů beze změny.
- **Opravy v redakci uživatele:** překlepy „prostestu“, „sugnifikantní“, „pozorávní“, „vnímaného
  sexismem“, „představuje směrnicí“, „Do argument `pred`“, zápis „vnímanému sexismu = 6“ a čárka
  před „pro každou úroveň“. Věcně opravena věta k analýze citlivosti: „i po odstranění … platí“
  naznačovalo, že záporná směrnice ve skupině bez protestu platila i se všemi osobami; s účastnicí
  93 ale interval nulu zahrnuje. Text nyní říká, že směr zůstává a bez ní je odhad téměř
  trojnásobný a statisticky významný. „Odhad závislé proměnné nezlepšují“ → „predikce …
  statisticky významně nezlepšují“.
- **Slovník a mapa:** „stropový efekt“ → „efekt stropu“ (tvar uživatele, shodný s L09, kde se
  pojem poprvé vysvětluje), nově „podstatná multikolinearita“; mapa doplňuje nové výstupy
  a předpoklady (L02 `sec-boxplot`, L07 `sec-testy-uvnitr`, L09 `sec-regrese-predpoklady`).
- **Kontroly:** `check-lesson-12.R` přejmenován na `protest` a rozšířen o oba koeficienty pozice,
  predikce podle pozice, oblast významnosti, IQR, nejnižší rezidua, robustní chybu bez id 93,
  VIF centrovaného modelu a koeficienty pozice v závěrečné úloze. `check-html.cjs` snímá navíc
  bodový graf a graf podle pozic.

## Dvanáctá kapitola: vyřazení druhé analýzy, 29. 11. 2026

Uživatel po sloučení kapitoly rozhodl, že je příliš rozsáhlá, a druhou analýzu (fiktivní data
o videohrách) z ní úplně vyřadil. Kapitola se zkrátila z 1494 na 1148 řádků zdroje a má sedm
průběžných cvičení a závěrečnou úlohu (8 sbalených řešení). Záznam z 28. 11. 2026 níže platí
dál pro hlavní analýzu; jeho části o druhé analýze, prahovém modelu, 3D grafu, balíčku plotly
a souboru `videohry.rds` už stavu knihy neodpovídají.

- **Odstraněno z kapitoly:** oddíly „Druhá analýza: dva spojité prediktory“
  (`sec-moderace-hry` a pododdíly včetně interaktivního 3D grafu) a „Mění se efekt postupně,
  nebo skokem?“ (`sec-moderace-skok`, `sec-moderace-prah`), cvičení 8 o jiném prahu, zmínky
  v cílech, v podtitulu, v tabulce souborů, v oddílu o balíčcích, v načtení z URL, tři řádky
  tabulky rozhodnutí, řádek tabulky potíží o trojrozměrné ploše, zdroj Field (2026) a odkazy na
  dokumentaci plotly, `cut_number()` a `expand_grid()`. Stejná věta vypadla z `index.qmd`.
- **Upraveno, aby text obstál samostatně:** odrážka o omezeních Johnsonova–Neymanova intervalu
  odkazovala na druhou analýzu. Nově jednou větou říká, že se efekt může měnit i skokem nebo
  jen v části rozsahu moderátoru a že to lze orientačně ověřit odhadem efektu ve skupinách
  moderátoru, s odkazem na Hainmueller et al. (2019); postup sám kapitola už nepředvádí.
  Ze shrnutí vypadlo doporučení uvádět vzorce nalezené při prohlížení dat jako explorační,
  protože se opíralo o prahový model. Věta o `mode = "wb"` zmiňuje RDS už jen obecně.
- **Odstraněno z repozitáře:** `data/clean/videohry.rds`, `scripts/prepare_lesson_12_data.R`,
  výjimka v `.gitignore`, položka v `project.resources`, balíček plotly v instalačním skriptu
  a v CI, pravidlo `.html-widget` v `quarto/lesson.css` a příslušné části `data/README.md`
  a `docs/provoz.md`. Místní `data/raw/video_games.jasp` a soubory ve `zdroje/` zůstávají
  uživateli a v Gitu nikdy nebyly. Soubor `videohry.rds` zůstává dostupný v historii (commit
  `b34ab67`, na který je připnuta i adresa souboru CSV v kapitole).
- **Kontroly:** z `check-lesson-12.R` vypadly kontroly druhé analýzy, widgetu a shody RDS
  se souborem JASP, z `check-lesson-12-downloads.R` soubor RDS, z `check-html.cjs` kontrola
  widgetu, snímky 3D grafu a grafu po kvintilech; kapitola má jeden soubor ke stažení
  a `_book/data/clean` čtyři soubory.
- **Slovník a mapa:** dvanáctá kapitola byla při této úpravě doplněna do
  `docs/terminologie.md` (oddíl „Moderace“) a `docs/mapa_ucebnice.md` (přehled, osnova,
  položky „Navazuje se na ni“ u lekcí 1, 4, 5, 7, 9 a 11). Seznam „Pojmy zavedené v kapitole“
  v záznamu níže je tím vyřízen; prahový model a funkce plotly, `cut_number()`
  a `expand_grid()` se nedoplňovaly, protože v kapitole už nejsou.
- **Ověření (29. 11. 2026):** `check-lesson-12.R` v čisté relaci, render celé knihy,
  `check-r.R` (všechny kapitoly včetně `check-dokumentace.R`: 298 id, mapa pokrývá lekce 1–12)
  a `check-html.cjs` prošly. Dvanáctá kapitola: 8 sbalených a rozbalitelných řešení, kopírování
  77 bloků, 5 grafů s lightboxem, 422 místních cílů odkazů, žádná chyba JavaScriptu, mobil
  390/390 px. Zbylé grafy se nezměnily, znovu byl prohlédnut jen snímek oddílu se souborem
  ke stažení. `check-lesson-12-downloads.R` ověřil adresu CSV připnutou na commit `b34ab67`.
  Běh CI na GitHubu tímto ověřen není.

## Dvanáctá kapitola: moderace v lineární regresi, 28. 11. 2026

Dvanáctá kapitola nemá podkladový skript. Hlavní analýza vychází ze staršího zadání
seminárního úkolu pro JASP (`zdroje/garcia_zadani.docx`, místní soubor, SHA-256
`5e293a7d6a214b5d83c106bd3f938e4b5e200e9666acb1a3de2ac34dbbe27c7a`) a z článku Garcia et al.
(2010; `zdroje/garcia2009.pdf`). Druhá analýza vychází z uživatelovy místní analýzy fiktivních
dat o videohrách v JASP (`zdroje/video_games.pdf`, `video_games_2d.png`, `video_games_3d.html`).
Kapitola má osm průběžných cvičení a samostatně spustitelnou závěrečnou úlohu; všech 9 řešení
je sbalených. Titulek „Moderace v lineární regresi“ navrhl Claude a uživatel jej schválil v plánu.

### Data a rozhodnutí uživatele

- **Vstupy:** `data/raw/Garcia_v5_2026.csv` (130 × 7, zveřejněn beze změny bajtů) a
  `data/clean/videohry.rds` (442 × 4), vytvořený generátorem `scripts/prepare_lesson_12_data.R`
  z místního `data/raw/video_games.jasp` (SHA-256
  `a3fbdf42d4c34c0b63d5b95634b5e62ba8390cddf095b7fe0243da3102608a24`) pomocí
  `scripts/read_jasp.R`. Kontrolní součty veřejných souborů a popis úprav jsou v `data/README.md`.
- **Rozhodnutí uživatele při plánování (28. 11. 2026):**
  - `level` zůstává v modelu jako kontrolní proměnná. Kapitola uvádí, že data jsou pro výuku
    upravena, že účastnicemi byly studentky a že si lze představit zaměstnankyně firmy na
    různých pozicích (formulace uživatele).
  - Soubor se zveřejňuje beze změny. Hodnotu `protest = 22` (id 38) má odhalit kontrola
    rozsahu, vlivný případ id 93 diagnostika a analýza citlivosti.
  - Pro 2D graf u videoher se dělí bezcitnost do kvintilů (zadání zmiňovalo dělení hraní
    videoher podle kvartilů; skokový efekt je vidět jen při dělení moderátoru).
  - Slovník pojmů a mapa učebnice vznikají jako samostatná změna v jiné větvi.
- **Chybná hodnota:** `protest = 22` se převádí na `NA` a účastnice se vyřazuje (*N* = 129,
  skupiny 42/43/44). Článek uvádí 41/43/45. Po převodu id 38 na skupinu 2 a vyřazení id 93
  vyjdou počty 41/43/45, kontrast protestu 0,50 (článek 0,49), směrnice ve skupině bez protestu
  −0,47 (článek −0,47) a interakce 0,90 (článek 0,84), bez proměnné `level`. Odpovídá to
  domněnce, že id 38 byla původně skupina 2 a id 93 je přidaný případ; kapitola to netvrdí
  a hodnotu odhadem neopravuje.
- **Výsledky se s článkem neshodují** (model s pozicí, *N* = 129): protest při průměrném
  vnímaném sexismu 0,39 (*p* = 0,052), interakce 0,54 (*p* = 0,023), společný test interakce
  *F*(2, 121) = 2,66, *p* = 0,074. Bez pozice by vyšlo 0,56 a 0,64. Pozice je mezi skupinami
  nevyvážená (vrcholový management 14/6/2) a souvisí se sympatiemi; kapitola to ukazuje jako
  důvod pro kontrolní proměnnou a jako varovný signál, který by ve skutečném experimentu
  vyžadoval prošetření.
- **Křehkost hlavního výsledku** je záměrně součástí výkladu: s chybami HC3 má rozdíl směrnic
  interval \[−0,22; 1,30\] (*p* = 0,165), bootstrapový percentilový interval \[−0,11; 1,29\],
  bez id 93 naopak 0,80 \[0,34; 1,26\]. Hlavní analýzou zůstává předem určený model se všemi
  platnými osobami a klasickými chybami; ostatní varianty jsou analýzou citlivosti. Zápis
  výsledků i závěr uvádějí všechny tři.
- **Kódování skupiny:** nejprve indikátorové proměnné (návaznost na lekci 11 a výklad významu
  koeficientů při necentrovaném a centrovaném moderátoru), potom dva plánované kontrasty jako
  číselné proměnné s kódy z článku (−2/3, 1/3, 1/3 a 0, −1/2, 1/2). Číselná podoba je nutná
  i pro `johnson_neyman()`, která faktor jako hlavní prediktor nepřijme. Kapitola výslovně
  rozlišuje kódy (hodnoty proměnné) a váhy v `emmeans::contrast()` (−1, 1/2, 1/2).
- **Nástroje:** podmíněné efekty počítá emmeans (`emtrends()`, `emmeans(at = )`,
  `contrast()`), protože jej studenti znají z lekce 11; z balíčku interactions se používá jen
  `johnson_neyman()` pro hranice. Graf oblasti významnosti je vlastní (ggplot2 z výstupu
  emmeans), protože graf z interactions má anglickou legendu. Balíček marginaleffects použit
  nebyl (třetí syntaxe, žádná funkce pro Johnsonův–Neymanův interval).
- **Robustní chyby:** `sandwich::vcovHC(type = "HC3")` předané emmeans argumentem `vcov.`
  (vzor z lekce 11) a funkci `johnson_neyman()` argumentem `vmat`; nepřibyl tím žádný balíček.
- **Druhá analýza:** data jsou v kapitole označena jako fiktivní. Proměnné mají české názvy
  `agresivita`, `videohry`, `bezcitnost`; popis škál (0–100 a 0–72) je převzat z dokumentace
  datové sady `video_games` v balíčku discovr. Práh 21 odpovídá uživatelově proměnné
  `callous_21` v souboru JASP. Prahový model v kapitole obsahuje i hlavní efekt indikátoru
  (`videohry_c * vysoka_bezcitnost + bezcitnost_c`); uživatelův model v JASP měl jen součin
  a oba centrované prediktory. *R*² obou variant je 0,384 a koeficient součinu 0,62.
- **Opatrná formulace skokového efektu:** směrnice v kvintilech jsou 0,04; −0,04; −0,06; 0,56
  a 0,62, ale předpovědi lineární interakce leží uvnitř všech pěti intervalů spolehlivosti,
  přidání prahových členů k lineárnímu modelu má *F*(2, 436) = 2,31, *p* = 0,10 a prahy 18 a 25
  dávají stejné *R*² jako práh 21. Kapitola proto říká, že data skok naznačují, ale mezi
  skokem a postupnou změnou jednoznačně nerozhodnou, a prahový model označuje za explorační.
- **3D graf** je interaktivní htmlwidget z plotly (body a plocha predikcí), označený jako
  nepovinný a umístěný mimo sbalená řešení. Nemá lightbox ani alternativní text; popis je
  v titulku a v textu pod grafem. Pro jistotu má `quarto/lesson.css` pravidlo, které widgetu
  nedovolí přesáhnout šířku sloupce.

### Odchylky od schváleného plánu

- Závěrečná úloha používá `respappr` místo `anger`: hněv má 72 ze 129 odpovědí na hodnotě 1,
  takže by diagnostika zjevně selhala a výklad by se musel věnovat jinému modelu.
- Cvičení: místo změny referenční kategorie pozice jsou zařazena cvičení na centrování jinou
  hodnotou, bootstrapový interval a korekci Johnsonova–Neymanova intervalu na počet testů.
  Referenční kategorií pozice zůstává juniorní (nejpočetnější); zadání pro JASP volilo
  střední management.
- Graf predikcí modelu pro tři hodnoty bezcitnosti (plánovaný „graf B“) kapitola nemá;
  nahrazuje jej graf srovnávající směrnice v kvintilech s předpovědí lineární interakce.

### Co kapitola ze zadání nepřevzala

Pokyny k protokolu, zmínky o JASP, dichotomizaci protestu jako hlavní postup (je cvičením 4),
postupné modely po blocích s Δ*R*² pro pozici a protest (kapitola uvádí Δ*R*² jen pro
interakci), standardizované koeficienty β, korelační matici a tabulku predikcí pro tři pozice.
Centrování, význam koeficientu skupiny při moderátoru rovném nule, predikce pro kombinace
skupiny a vnímaného sexismu a srovnání VIF před centrováním a po něm kapitola obsahuje.

### Pojmy zavedené v kapitole

K doplnění do `docs/terminologie.md` a `docs/mapa_ucebnice.md`, až budou v `main`: moderace,
moderátor, hlavní prediktor, plánovaný kontrast (zaveden už v lekci 11, zde kódy kontrastů
v modelu), kód kontrastu × váha kontrastu, podmíněná směrnice (`emtrends()`),
Johnsonův–Neymanův interval, oblast významnosti, stropový efekt, nepodstatná kolinearita,
prahový model. Nové funkce: `na_if()`, `emtrends()`, `interactions::johnson_neyman()`,
`sandwich::vcovHC()`, `cut_number()`, `geom_rug()`, `geom_hline()`, `expand_grid()`,
`plotly::plot_ly()`, `add_markers()`, `add_surface()`, `layout()` a `config()`.

### Zdroje

Garcia et al. (2010), Swim et al. (1995), Bauer & Curran (2005), Esarey & Sumner (2018),
Hainmueller et al. (2019) a Dalal & Zickar (2012) ověřeny přes scite 28. 11. 2026 (existence,
DOI, žádné editoriální poznámky); Zeileis (2004) byl ověřen už pro lekci 11. U knih Aiken &
West (1991) a Cohen et al. (2003) a u stati Johnson & Neyman (1936) scite dohledalo jen
záznamy recenzí, proto jsou citovány bez DOI. Z článku Garcia et al. pocházejí popis studie
a podmínek, směr hypotéz, kódy kontrastů a kontrola, že se skupiny neliší v moderátoru
(poznámka 2 článku). Kdy účastnice škálu vnímaného sexismu vyplňovaly, článek neuvádí,
a kapitola to proto netvrdí. Kniha Field (2026) je uvedena podle dokumentace datové sady
`video_games` v balíčku discovr (staženo 28. 11. 2026); kniha sama čtena nebyla. Tvrzení, že
Hainmueller et al. při opakování analýz z publikovaných politologických studií zjistili časté
porušení předpokladu lineární změny efektu, odpovídá abstraktu článku (46 interakcí z 22
publikací); plný text čten nebyl.

### Ověření

Nový `check-lesson-12.R` (zapojený do `check-r.R`) spouští všechny bloky a řešení v čisté
relaci bez neočekávaných varování a ověřuje čísla citovaná v textu, mimo jiné: tichou chybu
importu bez `locale` (487 místo 4,87), počty ve skupinách a na pozicích, popisné statistiky,
koeficienty a intervaly všech modelů, shodu predikcí čtyř zápisů modelu, kódy kontrastů a jejich
ortogonalitu, shodu koeficientů modelu s kontrasty z `emtrends()` včetně směrodatných chyb,
společný test interakce, podmíněné efekty, Johnsonovy–Neymanovy hranice (základní, s korekcí
FDR, s chybami HC3 a bez id 93), diagnostiku, tabulku citlivosti, VIF, bootstrap se seedem,
druhou analýzu (směrnice v kvintilech, předpovědi lineární interakce, rohy a orientaci matice
plochy, typy stop 3D grafu, prahový model, srovnání vnořených modelů, jiné prahy), závěrečnou
úlohu včetně samostatného spuštění a při místním `.jasp` shodu RDS se zdrojem. Widget se
v kontrole netiskne; ověřuje se jeho specifikace přes `plotly::plotly_build()`. Při první
kontrole se šest hodnot v textu lišilo od výstupů zaokrouhlením na druhém desetinném místě
(například horní mez 0,53 místo 0,54 a dolní mez 0,34 místo 0,35) a bylo opraveno.

Nový `check-lesson-12-downloads.R` po odeslání prvního commitu ověřil, že obě adresy připnuté
na commit `b34ab67` vracejí data shodná s místními soubory i po stažení (shoda MD5). Soubor
CSV má konce řádků CRLF a v repozitáři je `core.autocrlf = true`, proto je v `.gitattributes`
označen `-text` s povoleným `cr-at-eol`; bez toho by se stažené bajty lišily od místních.

`check-html.cjs` rozšířen na dvanáct kapitol: seznam kapitol, názvů a cílů osnovy, výčty
`_book/data/raw` a `_book/data/clean`, nová větev pro lekci 12 (dva soubory ke stažení se
složkou odvozenou z odkazu, klávesnicově dostupné tabulky, kontrola widgetu: právě jeden,
inicializovaný, s plátnem, bez hlášení o chybějícím WebGL, mimo sbalená řešení, s použitelnou
velikostí a bez přetečení na mobilní šířce, vlastní snímky).

Render celé knihy (Quarto 1.10.19 dodávané s RStudiem, R 4.5.1, UTF-8 locale), `check-r.R`
(všechny kapitoly) a `check-html.cjs` prošly; kontrola HTML běžela v nainstalovaném Chromu
přes `CHROME_PATH`. Dvanáctá kapitola: 9 sbalených a rozbalitelných řešení, kopírování 100
bloků, 7 grafů s lightboxem, 599 místních cílů odkazů, žádná chyba JavaScriptu, mobil
390/390 px. Všech 7 grafů bylo prohlédnuto a tři alternativní texty byly opraveny podle
obrázků (označené body v grafu reziduí, průběh přímky v pátém panelu, čárky pozorování
v grafu oblasti významnosti). 3D graf byl prohlédnut na snímcích z bezhlavého Chromu na
šířce 1440 a 390 px; po prvním snímku byl upraven výchozí úhel pohledu a počet značek os,
protože popisky os byly oříznuté. Na mobilní šířce zůstává popisek osy videoher na pravém
okraji mírně oříznutý. Tvrzení, že v rohu s nízkou bezcitností a mnoha hodinami hraní leží
plocha pod většinou bodů, data nepodpořila (19 osob, 47 % nad plochou) a z textu bylo
odstraněno.

Text prošel nezávislou korekturou (jazyk, shoda čísel v textu s výstupy, statistická
správnost, terminologie, pravidla z `AGENTS.md`, cíle křížových odkazů). Podle ní byly
opraveny: definice Johnsonova–Neymanova intervalu (rozmezí nemusí být oblastí nevýznamnosti;
s chybami HC3 a s korekcí FDR je efekt významný naopak uvnitř něj), řádek tabulky potíží
o nenalezeném intervalu, popis čárek u osy v grafu oblasti významnosti (překryvy čárek se
tmavěji nezobrazují, graf tedy ukazuje jen to, které hodnoty se v datech vyskytují),
formulace „neliší se“ u statisticky nevýznamných výsledků, tvrzení o větší síle plánovaného
kontrastu, význam koeficientů při kontrastním kódování (ke průměru skupin se vztahují konstanta
a směrnice moderátoru, ne koeficienty pozice) a odkaz na lekci, ze které studenti znají
rstatix. Sjednoceny byly termíny „statisticky významný“ (místo „průkazný“) a „multikolinearita“.
Názvy kontrastů v kódu mají obyčejný spojovník místo typografického minus, protože se podle
nich v kódu vybírá a filtruje. Doplněna byla krátká vysvětlení funkcí použitých poprvé
(`fitted()`, `coef()`, `.value` v `pivot_longer()`, `geom_hline()`, `inherit.aes`, `plot_ly()`,
`config()`) a 3D grafu alternativní text. Nové balíčky `interactions` a `plotly` doplněny do instalace a CI. Skutečný běh
CI na GitHubu, včetně dostupnosti WebGL v prohlížeči Playwrightu, tímto ověřen není.

## Podklady 11: rozbalené výstupy, jazyková revize a test, 23. 11. 2026

Po prohlédnutí první verze uživatel rozhodl:

- **Výstupy** jsou předem rozbalené v pevném zeleném boxu `.callout-tip title="Výstup"`
  bez sbalování (dříve sbalené „Ukázat výstup“). Odstavec níže o sbalených výstupech tím
  přestává platit.
- **Jazyková revize podkladů:** přirozenější formulace na zhruba 25 místech bez změny obsahu
  a výsledků, například „velmi nestejně velké skupiny“ → „skupiny se velmi liší velikostí“.
  Na pokyn uživatele byl tentýž obrat opraven i v `quarto/lekce_11.qmd` (ř. 151, 424, 431
  a tabulka rozhodnutí) a v `tests/test_11.txt` (otázka o Welchově ANOVA: možnost B
  „při nestejných skupinách“ → „při různě velkých skupinách“ a její zpětná vazba). Klíč testu
  se nemění; změněný text testu nebyl znovu importován do IS MUNI.
- **Test k lekci 11** je na konci podkladů ve formátu opakovacího dokumentu k testům 1–7:
  zadání a možnosti shodné s `tests/test_11.txt`, sbalená řešení přepsaná ze zpětné vazby.
  Kód s výstupem mají řešení otázek 11.3 (model se sloupcem `odmocnina`, emmeans vrací
  `emmean` kolem 1,2) a 11.8 (Holmova korekce bez `by = NULL`, *p* = 0,039 při 0,75 m).
  `check-podklady-11.R` nově ověřuje shodu testu s `test_11.txt` a klíč.

## Podklady k semináři v Quarto: lekce 11, 23. 11. 2026

Na přání uživatele mají podklady k výuce od lekce 11 novou podobu. Místo místních
`podklady/podklady_01–04.docx` (lektorské plány s časy a odpověďmi, mimo Git) vzniká
`podklady/podklady_11.qmd`: zhuštěná verze kapitoly 11, kterou vyučující čte během semináře,
kód kopíruje do R a spouští. Rozhodnutí uživatele: výstupy R jsou ve sbalených blocích
„Ukázat výstup“, podklady neobsahují cvičení, úvod představí zadání analýzy, data a hlavní
metodu, celý průchod má trvat 30, nejvýše 40 minut a orientační časy jsou jen v úvodní tabulce.

- **Formát kroku:** štítky „Co uděláme“, „Nové funkce“ (jen u nové funkce nebo argumentu)
  a „Ve výstupu“, pod nimi krátké odrážky. Viditelný blok kódu má `eval: false`; výstup počítá
  druhý blok uvnitř sbaleného `callout-tip`, který kód přebírá přes knitr `ref.label`, takže kód
  není zdvojený. Štítky jsou spany `.pk-stitek` stylované v `podklady/podklady.css`.
- **Kód:** všech 30 viditelných bloků je beze změny převzato z `quarto/lekce_11.qmd`
  (kontroluje `check-podklady-11.R`). Hlavní část má 20 bloků s výstupem (rozpočet ≈ 36 min).
- **Vynecháno z hlavní linie** (oddíl „Pokud zbude čas“, 9 bloků): popisné statistiky celé
  vzdálenosti, histogramy transformace, *F*-test jako srovnání modelů, průměry typů vozidel
  v metrech, sekvenční `anova()`, graf reziduí proti predikci, odlehlá pozorování, úseky jízdy
  a Neweyho–Westovy chyby. **Zcela vynecháno:** všechna cvičení a závěrečná úloha, alternativa
  načtení dat z URL, ilustrační `sqrt(c(0.2, 0.5, 1.5, 1.8))`, Shapirův–Wilkův test, graf
  sousedních reziduí, tabulky rozhodnutí a častých potíží.
- **Odkazy:** data a kapitola se odkazují na publikovanou učebnici
  (`https://reckak.github.io/R101-textbook/…`, ověřeno HTTP 200 dne 23. 11. 2026).
- **Výstupy a interpretace:** všechny hodnoty v odrážkách „Ve výstupu“ byly porovnány
  s výstupy vykresleného `podklady_11.html` (shodují se s kapitolou 11). Místní R 4.5.1 vypisuje
  u `library()` upozornění „package … was built under R version 4.5.x“ (stejně jako v místně
  vykreslené knize); nejsou potlačena a odrážka u načtení balíčků vysvětluje, co znamenají.
- **Ověření:** `quarto render podklady/podklady_11.qmd` (Quarto 1.10.19 z RStudia) bez chyb;
  `check-podklady-11.R` prošel; Playwright s Chrome ověřil 29 sbalených výstupů (všechny
  zpočátku skryté, po rozbalení s výstupem nebo grafem), 30 tlačítek „Zkopírovat“ na 30 blocích
  kódu se shodou obsahu schránky, 5 načtených grafů, lightbox a šířku 375 px bez vodorovného
  přetečení (po doplnění zalamování inline kódu v `podklady.css`). Kontrola není součástí
  `check-r.R` ani CI, stejně jako kontrola `opakovani/`.

## Slovník pojmů a mapa učebnice, 29. 11. 2026

Na přání uživatele vznikly dva soubory autorské dokumentace pro tvorbu dalších kapitol:
`docs/terminologie.md` (191 termínů v devíti oblastech s anglickým ekvivalentem a místem
prvního výkladu, konvence zápisu a seznam nejednotností) a `docs/mapa_ucebnice.md` (přehledová
tabulka knihy a pro každou lekci data, nově zavedené balíčky a funkce, osnova oddílů
s identifikátory, cvičení a návaznosti). Popisují stav knihy po jedenácté lekci. Záznam je
zařazen pod podklady k lekci 11, aby se při sloučení nestřetl se záznamem dvanácté lekce,
který vzniká souběžně v jiné větvi.

- **Jak vznikly:** z osnovy nadpisů a identifikátorů všech kapitol a z míst, kde text termín
  zavádí (tučně při prvním výskytu, anglický ekvivalent kurzivou). Lekce 1, 2, 8 a 10
  a `index.qmd` byly přečteny celé; u lekcí 3 až 7, 9 a 11 úvody, definující pasáže a zadání
  cvičení, ostatní bylo dohledáno vyhledáváním. Funkce „nově zavedené“ v lekci jsou určeny
  podle prvního výskytu v textu a přiřazeny lekci, která je vysvětluje.
- **Meze:** šestnáct termínů první lekce leží v oddílech bez identifikátoru, proto mají ve
  sloupci „Zavedeno“ jen číslo lekce a název oddílu v poznámce. Kde kniha anglický ekvivalent
  neuvádí, je doplněn obvyklý termín. Pojmy, které kniha používá, ale nikde nevysvětluje
  (například položka, medián, kvartil, síla testu), ve slovníku nejsou.
- **Nejednotnosti:** při sestavování bylo nalezeno dvanáct rozdílů v termínech a čtyři v zápisu
  (například „kategorická“ × „kategoriální“ proměnná, „skóre“ × „skór“, oddělovač tisíců).
  Jsou vypsané na konci slovníku s čísly řádků a nebyly opraveny; jejich sjednocení je
  samostatné rozhodnutí. Před zápisem byly ověřeny proti citovaným řádkům; dva údaje, které se
  ověřit nepodařilo, do seznamu zařazeny nebyly.
- **Instrukce:** `AGENTS.md` nově odkazuje na oba soubory (oddíly o návaznosti výkladu
  a o uspořádání učebnice) a ukládá doplnit je při přidání nebo podstatné změně kapitoly.
  Odkazy přibyly také do kořenového `README.md` a do `docs/provoz.md`.
- **Lekce 12** v obou souborech zatím chybí; její pojmy a nové funkce jsou vypsané v jejím
  záznamu v tomto souboru a doplní se po sloučení obou větví.

### Ověření

Nový `check-dokumentace.R` (zapojený na začátek `check-r.R`) ověřuje, že všech 251
identifikátorů oddílů, obrázků a tabulek uvedených v obou souborech v knize existuje, že každý
odkaz tvaru „L09 · identifikátor“ míří do uvedené lekce, že mapa má oddíl pro každou lekci až
po poslední popsanou a že obsahuje všechny identifikátory oddílů těchto lekcí. Kapitoly novější
než mapa jen vypíše jako upozornění, aby šlo kapitolu a dokumentaci připravovat v oddělených
větvích. Kontrola prošla. Kniha se touto změnou nemění, proto nebyla znovu vykreslena.

## Desátá kapitola (kurzy DataCamp) a jedenáctá kapitola: analýza rozptylu, 22. 11. 2026

Na pokyn uživatele je desátá kapitola jen stránkou „Sloučení a změna struktury dat“
(název určil uživatel) s odkazy na dva kurzy DataCampu, které studenti v desátém týdnu
absolvovali: *Joining Data with dplyr* a *Reshaping Data with tidyr*. Je bez kódu
a cvičení a podle rozhodnutí uživatele neříká nic o přístupu ke kurzům. Popis obsahu
kurzů (názvy funkcí, čtyři kapitoly, asi čtyři hodiny) odpovídá jejich veřejným stránkám
na `www.datacamp.com/courses/…`, ověřeným 22. 11. 2026; odkazy v kapitole vedou na adresy
`app.datacamp.com/learn/courses/…`, které dodal uživatel a které vyžadují přihlášení.
ANOVA je proto jedenáctou kapitolou, aby číslování odpovídalo osnově předmětu.

Jedenáctá kapitola nemá podkladový skript (`week_11.R` neexistuje). Vychází ze staršího
zadání seminárního úkolu pro JASP (`zdroje/anova_zadani.docx`, místní soubor, SHA-256
`7d7ba685763c7cad86ec8610ebdc2008a3910dabdd67515a653e8ca21bacc108`) a z článku Walkera
(2007). Obsahuje osm průběžných cvičení a samostatně spustitelnou závěrečnou úlohu; všech
9 řešení je sbalených. Titulek „Analýza rozptylu (ANOVA)“ navrhl Claude a uživatel jej
schválil v plánu.

### Data a rozhodnutí uživatele

- **Vstup:** místní `data/raw/bicyclists2025.jasp` (2355 × 9, SHA-256
  `f54cf3eb8822e2d448aeaa38093fbb0f65217035a9789c82a89083d7aad881c9`), čtený pomocí
  `scripts/read_jasp.R`. Uživatel rozhodl zveřejnit českou výukovou verzi
  `data/clean/cykliste.rds` (SHA-256
  `e13f2faaada11409ab0de7d1de9640872c8d1f64e476fdb68d8b0944a707bee2`) s českými názvy
  a úrovněmi a bez metadat JASP; ta obsahovala místní cesty k souborům. Generátor
  `scripts/prepare_lesson_11_data.R`, podrobnosti v `data/README.md`. Dřívější místní
  `data/clean/bicyclists2025.rds` (vytvořený v `scripts/tryout.R`) se nepoužívá
  a nezveřejňuje.
- **Pořadí řádků:** zdroj `.jasp` není seřazený podle `id`; výukový soubor je, protože
  na pořadí stojí Durbinův–Watsonův test. Že `id` odpovídá průběhu jízd, není ve zdroji
  výslovně uvedeno. Opírá se o to, že řádky podle `id` tvoří 47 souvislých úseků se
  stejnou helmou a vzdáleností od okraje (medián 41 předjetí), což odpovídá popisu sběru
  v článku; kapitola to studentům ukazuje stejným výpočtem.
- **„Large Goods Vehicle“ → `dodávka`:** zdroj tak označuje kategorii s 293 předjetími.
  Walker (2007) ji definuje jako LGV, „light-goods vehicle/minibus“, a odlišuje ji od HGV.
  Výukový soubor proto používá `dodávka`, `nákladní vozidlo` (HGV) a `motocykl`
  (Powered Two Wheeler).
- **`okraj` jako neuspořádaný faktor:** v JASP je proměnná ordinální; uspořádaný faktor by
  v `lm()` dostal polynomické kontrasty. Úrovně jsou texty `0,25` až `1,25`.
- **Didaktické úpravy:** uživatel uvedl, že data jsou pro výuku upravená, a rozhodl to
  studentům oznámit stejně jako u deváté lekce. Výsledky se s článkem neshodují: soubor má
  2355 předjetí (článek 2320 po vyřazení 35 odlehlých hodnot, bez jednostopých vozidel),
  počty helma × okraj jsou oproti Tabulce 1 článku prohozené mezi řádky (v datech bez helmy
  426/270/153/197/160), průměry jsou asi o 0,2 m vyšší než na Obr. 1 a interakce
  helma × okraj je v datech významná, v článku nikoli.
- **Rozsah:** jednofaktorová ANOVA podle vozidla s Welchovou verzí jako úvod, jádrem
  faktoriální model `helma * okraj + vozidlo`. Plánované kontrasty ze zadání jsou jen
  cvičením 4 (profesionální × ostatní řidiči); kontrasty (b) a (c) ze zadání, jejich
  ortogonalita a Cohenovo *d* kontrastů v kapitole nejsou.
- **Testy efektů:** uživatel zvolil `emmeans::joint_tests()` místo `car::Anova()`.
  Dávají testy typu III bez změny kontrastů; kontrola ověřuje shodu s
  `car::Anova(type = 3)` při `contr.sum`. `joint_tests()` ukládá *F* zaokrouhlené na tři
  desetinná místa, takže ručně počítané součty čtverců se od přesných liší až na pátém
  desetinném místě.
- **Transformace:** odmocnina přímo v rovnici všech modelů (rozhodnutí uživatele), se dvěma
  argumenty: technickým (dolní mez 0 a pravostranné zešikmení; formulace uživatele)
  a věcným (bezpečnost). Model v metrech je cvičením 7 jako analýza citlivosti.
- **Velikosti účinku:** na přání uživatele η² i ω², neparciální i parciální. Neparciální se
  počítají ručně z výstupu `joint_tests()` s celkovým součtem čtverců ve jmenovateli.
  `effectsize::eta_squared(car::Anova(…, type = 3), partial = FALSE)` dává nepatrně jiné
  hodnoty (např. 0,0081 místo 0,0079 u helmy), protože dělí součtem součtů čtverců
  z tabulky, který se v nevyváženém designu celkovému součtu nerovná.
- **Raincloud graf** (přání uživatele) je v popisné části se surovými průměry a 95% CI, aby
  průměry odpovídaly zobrazeným bodům; odhadnuté marginální průměry mají vlastní graf.
  Sestaven z `geom_jitter()`, `geom_boxplot()` a `ggdist::stat_slab()`. Původně používal
  `see::geom_violinhalf()` s `coord_flip()`; na připomínku uživatele se vzdálenost předjetí
  mapuje přímo na osu *x* a `coord_flip()` odpadl. `geom_violinhalf()` vodorovnou orientaci
  neumí (nemá argument `orientation`, hustota se při `y = helma` zploští do čáry), proto
  hustotu kreslí `stat_slab()` z balíčku ggdist, který už byl povinnou závislostí. Balíček see
  se v kapitole nepoužívá. Osa *x* začíná v nule se značkami po 0,5 m (přání uživatele).
  Balíček ggrain nebyl použit, protože by byl novou závislostí a při zkoušce vyvolal varování
  ggplot2 o zastaralém argumentu `size`.
- **Úpravy 22. 11. 2026 podle připomínek uživatele:** kvartily Q1/Q3 v popisných
  statistikách (1,30 a 1,77 m); oprava `near(sum(vahy) == 0)` (končila chybou) na
  `near(sum(vahy), 0)` s odkazem na výklad ve 4. lekci; přeformulovaný výklad neparciálního
  (jedinečný podíl celkové variability, obdoba semiparciálního *R*²) a parciálního η²
  a zdůvodnění, proč se parciální míry hodí ke srovnání mezi designy; poznámka o hotové
  funkci effectsize pro neparciální míry; možnost záporného ω² (effectsize jej vypisuje
  jako 0, ověřeno); vzájemné ovlivňování řidičů jako další zdroj autokorelace; upřesnění,
  že SE 0,029 → 0,039 patří k rozdílu při 0,25 m. Při korektuře uživatelových úprav
  opraveny překlepy a gramatika, sjednocen termín „odhadnuté marginální průměry“
  a „normální rozdělení“ a opraveno tvrzení, že efekt při 0,75 m byl „na hraně
  významnosti“ (*p* = 0,12).
- **Autokorelace:** Durbinův–Watsonův test se `set.seed(123)` (p-hodnota se počítá
  simulací) a nepovinný blok s `sandwich::NeweyWest()` ve výchozím nastavení
  (automatická šířka pásma, *prewhitening*). Varianta bez *prewhiteningu* a s pevným
  zpožděním 5 dává téměř stejné směrodatné chyby (u okraje 0,037 místo 0,039).
- **Termín „směrodatná chyba“:** uživatel rozhodl sjednotit knihu na „směrodatná chyba“
  s poznámkou „česky též standardní chyba“ při prvním výskytu. Jedenáctá kapitola to
  dodržuje; sjednocení deváté kapitoly je samostatná změna v jiné větvi.
- **Závěrečná úloha** (analýza jen osobních aut) je vlastní úloha, v zadání nebyla.
- **Test pro IS MUNI** (`tests/test_11.txt`, 23. 11. 2026): 10 otázek s jednou správnou
  odpovědí napříč lekcí (F-test jako srovnání modelů, konstanta na odmocninové škále,
  zpětný převod v emmeans, η² a ω², Welchova ANOVA, sekvenční testy, čtení interakce,
  Holmova korekce s `by = NULL`, Durbinův–Watsonův test, parciální η²). Čísla v otázkách
  ověřena v čisté relaci R; mimo jiné, že bez `by = NULL` zůstane *p* při 0,75 m 0,039
  a s ním je 0,117. Formát zkontrolován skriptem (10 bloků po 9 řádcích, 9 oddělovačů,
  jedno `ok` v každé otázce, dvojtečky jen se mezerou, UTF-8 bez BOM). Ukázky kódu
  s `::` (např. `car::`) a interakce zapsaná dvojtečkou se v testu záměrně nevyskytují.
  Import do IS MUNI ověřen není.

### Co kapitola ze zadání nepřevzala

Pokyny k protokolu („Do textu“, struktura a pojmenování souborů), zmínky o JASP a Excelu,
Brownův–Forsytheův test a Cohenovo *d* kontrastů. Otázky zadání o parciálních efektech,
rozdílu EMM a surových průměrů, počtu post hoc srovnání (45) a korekci podmíněných efektů
kapitola zodpovídá ve výkladu.

### Zdroje

Walker (2007), Olivier & Walter (2013), Walker & Robinson (2019), Searle et al. (1980),
Lenth (2016), Allen et al. (verze 2, 2021), Durbin & Watson (1950), Newey & West (1987),
Zeileis (2004) a Lakens (2013) ověřeny přes scite 22. 11. 2026 (existence, DOI, žádné
editoriální poznámky). U reanalýz Olivier & Walter a Walker & Robinson kapitola uvádí jen
závěr vyjádřený v jejich názvech; plné texty nebyly čteny. Holm (1979) scite neověřilo,
proto kapitola odkazuje na dokumentaci `p.adjust`. Z článku Walkera (2007) pocházejí popis
sběru dat, hypotézy a poznámka o významu malých efektů při milionech předjetí denně.

### Ověření

Nový `check-lesson-11.R` (zapojený do `check-r.R`) spouští všechny bloky a řešení v čisté
relaci bez neočekávaných varování a ověřuje čísla citovaná v textu: strukturu dat a počty
v buňkách, popisné statistiky, šikmosti, jednofaktorový model s Welchovým testem, η² a ω²,
kontrast, obě pořadí sekvenčních testů, shodu `joint_tests()` s typem III, čtyři velikosti
účinku, odhadnuté marginální průměry a jejich rozdíl proti surovým, podmíněné efekty,
diagnostiku, Durbinův–Watsonův test a jeho opakovatelnost se seedem, Neweyho–Westovu
kontrolu, zamíchané řádky, závěrečnou úlohu včetně samostatného spuštění a při místním
`.jasp` shodu RDS se zdrojem. Nový `check-lesson-11-downloads.R` po odeslání větve ověřil,
že adresa připnutá na commit `79d0d13` vrací data shodná s místním souborem i po stažení
(shoda MD5).

`check-html.cjs` rozšířen na kapitoly 10 a 11: cesta ke zdroji kapitoly už počítá
s dvoucifernými čísly, krátké kapitoly 8 a 10 sdílejí mírnější požadavek na osnovu,
u desáté se kontrolují oba odkazy na DataCamp a nepřítomnost kódu, u jedenácté stažení
RDS s bajtovou shodou a klávesnicově dostupné tabulky; seznam `_book/data/clean` obsahuje
`cykliste.rds`. Do `.gitignore` přibyl vzor pro pomocné `standalone-solution-*.R`.

Render celé knihy (Quarto 1.10.19 dodávané s RStudiem, R 4.5.1, UTF-8 locale; na tomto
počítači nebylo k dispozici Quarto 1.9.38 uváděné v `docs/provoz.md`), `check-r.R` (všechny
kapitoly) a `check-html.cjs` prošly. Kontrola HTML běžela v nainstalovaném Chromu přes
`CHROME_PATH`, protože prohlížeč Playwrightu nebyl stažen. Jedenáctá kapitola: 9 sbalených
a rozbalitelných řešení, kopírování 68 bloků, 7 grafů, 366 místních cílů odkazů, mobil
390/390 px; desátá: bez kódu, 12 odkazů. Všech 7 grafů bylo prohlédnuto a interpretace
i alternativní texty odpovídají vykresleným grafům (u grafu sousedních reziduí byl popis
tvaru mraku bodů opraven podle obrázku). Nové balíčky `emmeans`, `sandwich` a `ggdist` doplněny do
instalace a CI. Místní instalace vypisuje jen poznámky „package … was built under R
version“, které kontrola při načítání balíčků toleruje. Skutečný běh CI na GitHubu tímto
ověřen není.

## Opakovací dokument k testům 1–7 a revize testů, 9. 11. 2026

- **Účel:** `opakovani/opakovani_testy_01-07.qmd` slouží k společnému procházení
  testů z IS MUNI na semináři. Obsahuje 70 otázek z `tests/test_01.txt` až
  `test_07.txt` (zadání a možnosti doslova, kód jako `inline code`), sbalená
  řešení s vysvětlením všech možností, u ověřitelných otázek kód a skutečný
  výstup a 14 otevřených úloh navíc (dvě na test).
- **Mimo knihu (rozhodnutí uživatele):** dokument obsahuje klíč k testům, proto
  není v `book.chapters` a nepublikuje se s knihou. Má vlastní projekt
  `opakovani/_quarto.yml` (`type: default`, `embed-resources: true`), takže
  výsledkem je jediný HTML soubor. `quarto inspect` kořene ověřil, že kniha
  vykresluje jen kapitoly; `opakovani/` do `_book/` nepatří. Generované HTML je
  v `.gitignore`.
- **Konfigurace:** `knitr.opts_knit.root.dir: ".."` spouští kód z kořene
  repozitáře, cesty jsou tedy stejné jako v lekcích (`data/raw/...`). Ve
  vnořeném projektu Quarto 1.9.38 nepředalo `execute.message: false` do knitr
  (zprávy readr a tidyverse se zobrazovaly), proto je `message: false` nastaveno
  v `knitr.opts_chunk`. Bloky s `library()` mají `warning: false`, protože místní
  instalace vypisovala jen varování „package … was built under R version 4.5.3“;
  ostatní varování (záměrná i ggplot2) zůstávají viditelná. `opakovani.css`
  zalamuje dlouhý řádkový kód v možnostech; bez něj stránka na mobilu přetékala
  (šířka 499 px při 376 px). Sdílený `lesson.css` se nemění.
- **Data:** oddíl 5 čte `help_seeking.xlsx` a `four_countries_teaching.xlsx`,
  oddíl 7 `monitoring_teaching.sav` (příprava převzata ze závěrečné úlohy
  lekce 7). Ostatní ukázky používají palmerpenguins, nycflights13 nebo malé
  smyšlené tabulky. Q-Q graf v 6.10 používá zešikmený vzorek se `set.seed(8)`
  vybraný tak, aby ležel v pásu; text to uvádí (v 40 vyzkoušených seedech
  zůstal v pásu zhruba každý třetí vzorek).
- **Revize testů:** všech 70 otázek má právě jednu správnou možnost a klíč
  odpovídá. Čísla z testu 7 reprodukována (W = 0,983 u 442 dívek; Levene
  F = 0,288, *p* = 0,59; estimate −0,139, CI [−0,22; −0,06]; *d* = 0,244,
  CI [0,09; 0,38]; *r* = −0,28, −0,16, 0,01). `read_excel(na = "-99")` převádí
  i číselné buňky (help_seeking: 181 kódů −99, po importu žádný). Upřesněné
  formulace: T3.10 zadání doplněno o `na.rm = TRUE`; T7.6 zpětná vazba r4
  (pozorovaný rozsah 1,25–4 místo „škály“); T7.7 zpětná vazba r1 (interval
  sahá od zanedbatelného po malý účinek); T7.9 možnost r1 „Použít“ místo
  „Zapnout“ Yatesovu korekci (je výchozí) a zpětná vazba; T1.9 r4 bez
  nesouvisející věty o `ggsave()`. Testy prošly strukturální kontrolou formátu
  IS MUNI; import do IS MUNI ověřen nebyl.
- **Ověření:** `Rscript --vanilla quarto/_verification/check-opakovani-01-07.R`
  porovná názvy, zadání, možnosti A–D a uvedenou správnou odpověď s klíčem
  testů a zkontroluje 84 sbalených řešení (70 + 14). Render proběhl bez chyb
  v čisté relaci; všechny číselné komentáře byly porovnány s výstupy. V HTML
  ověřeno: 84 řešení zpočátku skrytých, rozbalení, 210 bloků kódu s tlačítkem
  „Zkopírovat“ (kopírování funguje i v řešení), 25 grafů v lightboxu, žádné
  vodorovné přetečení na šířce 375 px; vizuálně zkontrolovány grafy 2.6, 6.8,
  6.10 a 7.8.

## Sedmá a devátá kapitola: termín „směrodatná chyba“, 22. 11. 2026

Uživatel rozhodl sjednotit překlad *standard error* v celé knize na „směrodatná chyba“
a při prvním výkladu uvést „česky též standardní chyba“. Sedmá kapitola termín už
používala; devátá psala „standardní chyba“.

- **Devátá kapitola:** 14 výskytů ve všech pádech nahrazeno („směrodatnou chybu“,
  „směrodatné chyby“, „směrodatnými chybami“, „směrodatných chyb“). U popisu sloupce
  `Std. Error` ve výstupu `summary()` je doplněno „česky též standardní chyba“.
- **Sedmá kapitola:** u definice v oddílu o *t*-testu doplněno „(*standard error*; česky
  též standardní chyba)“. První zmínka termínu je už o několik odstavců dříve ve výčtu
  předpokladů; poznámka je u definice, kde se pojem vysvětluje.
- **`tests/test_09.txt`:** dva výskyty v otázce o heteroskedasticitě (možnost `r4` a její
  zpětná vazba) změněny stejně. Struktura souboru ověřena (10 bloků po 9 řádcích,
  40 možností, 40 zpětných vazeb, 10 `ok`, 9 oddělovačů). Pokud je test už importovaný
  v IS MUNI, zůstává tam původní znění, dokud jej uživatel nenaimportuje znovu.
- Jde jen o změnu znění; kód, výstupy ani čísla se nemění. Obě kapitoly byly znovu
  vykresleny (Quarto 1.10.19, R 4.5.1) bez chyb a varování.

## Devátá kapitola: robustní intervaly standardizovaných koeficientů, 9. 11. 2026

- **Podnět uživatele:** zda v `betaDelta::BetaDelta()` nepoužít `type = "adf"`.
  Výchozí `"mvn"` předpokládá vícerozměrné normální rozdělení (a tím normalitu a
  homoskedasticitu reziduí); diagnostika v lekci ukazuje porušení obojího.
- **Rozhodnutí (dohodnuto s uživatelem):** `BetaDelta()` v oddílu `sec-regrese-beta`
  zůstává (výklad β před diagnostikou); jako dodatek po ověření předpokladů přidán
  oddíl `sec-regrese-beta-hc` s `betaSandwich::BetaHC()` (HC3, betaSandwich 1.0.9)
  a srovnávací tabulkou `tbl-regrese-beta-hc`. ADF nepoužito: dokumentace
  betaSandwich jej doporučuje pro *n* > 250, pro běžné situace doporučuje HC3
  (Pesigan, Sun & Cheung, 2023; Dudgeon, 2017).
- **Ověřené výsledky (model 3 = model 2, β shodné):** normální teorie vs. HC3:
  investice [−0,01; 0,31] vs. [−0,06; 0,36]; spokojenost [0,08; 0,40] vs.
  [−0,03; 0,52] (SE 0,081 → 0,137, *p* = 0,078); alternativy [−0,39; −0,07] vs.
  [−0,40; −0,06]; délka [0,11; 0,41] vs. [0,12; 0,41]. ADF (jen pro srovnání):
  spokojenost [0,01; 0,48]. HC3 i pro nestandardizovanou směrnici spokojenosti
  (`car::hccm`) zahrnuje nulu [−0,03; 0,46].
- **Dopad na interpretaci:** kladný vztah spokojenosti není robustně prokázán
  (bootstrap těsně nad nulou, HC3 nulu zahrnuje). Doplněno do dodatku a jednou větou
  do vzorového zápisu výsledků; závěr již uváděl závislost na vlivných osobách.
- **Další změny:** betaSandwich v instalačním bloku a popisu balíčků, odkaz
  z `sec-regrese-beta` na dodatek, zdroj Pesigan et al. (2023) a odkaz na `BetaHC`.
  `check-lesson-09.R` kontroluje meze MVN i HC3, shodu β a SE/p spokojenosti.

## Široké výstupy R a lightbox pro grafy, 8. 11. 2026

- **Problém:** R tiskne do výchozí šířky 80 znaků. Širší výstupy (například
  `cor_mat()` v lekci 9) proto zalamoval do druhého bloku s opakovanými čísly
  řádků, takže tabulka měla dvojnásobnou výšku. HTML samo už mělo
  `code-overflow: scroll`; zalomení vznikalo v R.
- **Změna:** `_quarto.yml` nastavuje všem blokům `knitr` `R.options: width: 100`.
  Delší řádky se posouvají vodorovně uvnitř bloku a stránka (ani na mobilu)
  nepřetéká. Šířka platí jen pro vykreslenou knihu; studentova konzole má vlastní
  šířku, proto text lekcí (například výklad `print(width = Inf)` v lekci 9)
  zůstává beze změny.
- **Lightbox:** `lightbox: auto` (Quarto 1.9) otevře graf po kliknutí zvětšený.
- **Kontrola:** `check-html.cjs` nově ověřuje, že každý graf je obalený odkazem
  lightboxu, že se lightbox otevře a zavře a že výstupní `pre` bloky se posouvají,
  místo aby se zalamovaly.
- **Instrukce:** odpovídající pravidla doplněna do `AGENTS.md` (oddíly „R a Quarto“
  a „Kontrola a pracovní postup“).

## Devátá kapitola: druhá redakce uživatele, 7. 11. 2026

Redakční úpravy uživatele (po sloučení PR #40) zachovány; připomínky a opravy:

- **Věcně:** doplněná definice parciálních reziduí v `crPlots()` byla chybná
  („rezidua z modelu bez prediktoru“ je osa *y* v `avPlots()`); opraveno na
  reziduum celého modelu + směrnice × prediktor. U `avPlots()` vypuštěno „opět
  parciální rezidua“. Popis `id = list(n = 2, …)` opraven: car 3.1.3 má výchozí
  `method = list(abs(residuals), "x")`, takže označuje 2 body podle rezidua a 2 podle
  osy *x* (až 4 body; uživatel si všiml 3–4 popisků). Plná křivka v `crPlots()` je
  `loessLine` → popsána jako loess s odkazem na šestou lekci. Posterior Predictive
  Check: doplněn popis simulace (performance 0.15.2 volá `simulate(model, nsim = 50)`;
  predikce + normální chyba se SD = 0,70). „Model posiluje“ → bod blízko trendu
  směrnici nemění, ale zpřesňuje její odhad. „Graf přidané proměnné“ nezaváděn jako
  pojem; odkazy nahrazeny `@fig-regrese-avplots`, popisek obrázku upraven.
  „signifikantně“ → „statisticky významně“; „replikovat“ → „reprodukovat“ (stejná data
  a kód); „nikdy primárně“ → „primárně“; „vyplněn validně“ → „nevyplnila pozorně“.
- **Jazykově:** homoskedasticity, reziduí, konstantním, „a přináší velmi podobnou
  informaci“, slovosled u VIF a u nápovědy `check_model()`, „výrazně méně, než bylo
  zjištěno“, „hodnotách“, „dostatečný důvod“, gramatika vsuvky o souměrném rozdělení.
- **Kód:** koncová mezera a uzavírací závorka v `summarise()` (`l09-presnost`).

## Devátá kapitola: redakce uživatele a leverage, 7. 11. 2026

Redakční úpravy uživatele (po sloučení PR #39) zachovány, včetně nových bloků
(`procento` v `l09-vzorek`, `as_tibble()` v `l09-sr2`). V nich opraveno:

- **Věcně:** interval investic v modelu 2 [−0,01; 0,23] popsán jako slučitelný
  s nulovým i mírným kladným vztahem (redakce uváděla jen „nulový nebo mírně negativní
  dopad“; „dopad“ by navíc naznačoval kauzalitu); rozsah škály „(1–6)“ → „(0–6)“;
  podmínka stejných osob u `anova()` oddělena od vnořenosti modelů (jinak `anova()`
  skončí chybou); hvězdičky ve `summary()` popsány jako tradiční hranice *p*-hodnoty
  (formulace podle uživatele); `after_stat(density)` převádí výšku sloupců, nikoli osu;
  „rovnoměrně rozdělených“ → „rozmístěných“ (záměna s rovnoměrným rozdělením).
- **Jazykově:** „modelem, které vysvětlující“ → „jehož“, „úrovni … prediktorech“,
  „kdy byl jednotkou“, „dává vzniknout vysokým záporným reziduím“, „se pojí se“,
  „obojí je“, „nejvyšší odchylky“, „z kterých“, „spokojenosti = 0“, „*t* hodnoty“.
- **Kód:** `pct` → `procento` (české názvy sloupců jako `n_chybi`), mezery kolem
  operátorů; text doplněn o procenta (50 %; 74,2 % a 25,8 %).
- ***sr*² CI:** doplněno zdůvodnění výchozího jednostranného intervalu podle
  `?effectsize::effectsize_CIs` (*sr*² je nezáporné, testuje se jednostranným
  *F*-testem; jednostranný interval dává stejné rozhodnutí) a interpretace
  oboustranných intervalů (dolní meze ≈ 0, horní 0,06–0,14). Ověřeno: jednostranná
  dolní mez je nulová jen u investic (*p* = 0,069). Meze blízké nule
  (0,0005 = *sr*²/100) jsou zjevně dolní limit výpočtu v effectsize, proto text
  uvádí jen „prakticky u nuly“.
- **Leverage:** „vliv“ pro *leverage* se pletl s „vlivným pozorováním“ (*influence*).
  České regresní texty (UPOL Chemometrie, QC.Expert) ustálené jednoslovo nemají
  (používají „diagonální prvky projekční matice H“, „extrémní body“). Na pokyn
  uživatele ponechán anglický termín **leverage** s vysvětlením „doslova páka“, které
  roste s extrémností hodnot v prediktorech; „vliv“ jen pro *influence*. Změněny
  definice, popisek a alt text `fig-regrese-leverage`, text grafů, cvičení 7 a řešení.

Ověření: `check-lesson-09.R`, render kapitoly 9 a `check-html.cjs` (kapitola 9:
9 řešení, 72 kopírovaných bloků, 405 místních odkazů, mobil 390/390 px) prošly.

## Devátá kapitola: připomínky uživatele, 6. 11. 2026

Na připomínky uživatele ke kapitole sloučené v PR #38 (samostatná větev
`codex/lekce-09-revize`):

- **Redakční úpravy uživatele** (vizuální editor RStudia) zachovány; v nich opraveno:
  „konsturky“, věta o `if_else()` („vrací kontroluje … uvedný“), „ne ji měnit podle až
  dodatečně podle výsledků“, „( protože“, zdvojené „*R*² *R*²“ v definici
  adjustovaného *R*². Řešení cvičení 1 sjednoceno s pojmenovanými argumenty
  `true`/`false`. Editor odstranil ID tabulek; `tbl-regrese-promenne`
  a `tbl-regrese-bootstrap` vráceny (při další práci ve vizuálním editoru zkontrolovat).
- **Definice závazku:** „psychickou připoutanost ke vztahu“ nahrazeno „citovou vázanost
  na vztah (*psychological attachment*)“ a „dlouhodobé zaměření na jeho budoucnost“.
- **Terminologie:** *intercept* = **konstanta** (dříve „úsek“), koeficienty prediktorů
  = **(regresní) směrnice** (dříve „koeficient X“, „sklon“); „regresní koeficienty“
  jen jako souhrnný pojem (konstanta + směrnice), dále standardizované koeficienty β,
  koeficient determinace, korelační koeficient a koeficient součinu v interakci.
  „Upravené *R*²“ sjednoceno na „adjustované *R*²“ (podle redakce uživatele).
  Pojmy definuje oddíl `sec-regrese-jednoducha-princip`. Starší kapitoly používají
  „sklon přímky“ jen v grafickém smyslu, beze změny.
- **Křížové odkazy:** slovní zmínky o předchozích lekcích doplněny odkazy na oddíly
  (`sec-testy-ttest`, `sec-skory-alfa`, `sec-import-labels`, `sec-testy-kategorie`,
  `sec-upravy-filter`, `sec-testy-skor`, `sec-import-across`, `sec-testy-pearson`,
  `sec-skory-graf`, `sec-testy-levene` pro rovnici modelu, `sec-struktury-recyklace`).
- **Nepovinné načtení z URL** (`sec-regrese-url`, bloky `l09-url-rds`
  a `l09-url-download`, `eval: false`) podle vzoru lekcí 6 a 7. URL míří na commit
  `7f756045fbceb86a6c5e9009e00aae59d354e1c7`, ve kterém `vztahy_zavazek.rds` vznikl
  a od té doby se nezměnil. Nový síťový `check-lesson-09-downloads.R` spouští oba bloky
  (shoda `identical()` a MD5 s místním souborem); `check-lesson-09.R` povoluje tyto
  přeskočené bloky. Commit je v `main` (PR #38 sloučen merge commitem `ed477f0`).
- **Čitelnost *R*²:** znak „²“ za kurzivním *R* se dotýkal písmene. Kapitola nyní
  zapisuje `*R*^2^` a `*sr*^2^` (HTML `<sup>`) a `lesson.css` přidává `em + sup`
  odsazení 0,12 em. Ostatní kapitoly kurzivní symbol s exponentem nepoužívají.

## Osmá kapitola (čtecí týden) a devátá kapitola: lineární regrese, 6. 11. 2026

Na pokyn uživatele je osmá kapitola jen stránkou „Čtecí týden“ bez kódu a cvičení
(doporučené opakování s křížovými odkazy). Podkladem deváté kapitoly je
`scripts/week_09.R`, zachovaný beze změny (SHA-256
`be522d33396b91b95a4ea6bf9871fc0be40b369c23e6ff293adf0d0af35ec040`), a dřívější zadání
domácího úkolu vyučujícího (úkoly 1–7), jehož kroky kapitola pokrývá; úkol 7 (modely
podle pohlaví) je závěrečnou úlohou. Kapitola obsahuje osm průběžných cvičení
a samostatně spustitelnou závěrečnou úlohu; všech 9 řešení je sbalených.

### Data a rozhodnutí uživatele

- **Vstup:** místní `data/raw/ZZ_ckrvliry.sav` (124 × 21, SHA-256
  `f72385b6c7fdaff884b09c76d54aa7f0968300517189a2df43dd6b0fd5ca47cb`) má slovenské názvy
  (`cas_mesiace`, `spokojnost`, `investicie`, `zavazok`…), nikoli názvy podkladu
  (`delka_vztahu`, `spokojenost`…). Na pokyn uživatele vznikl výřez
  `data/clean/vztahy_zavazek.rds` s českými názvy a jednotkami u časů
  (`vek_roky`, `delka_vztahu_mesice`) a faktory s českými úrovněmi. Generátor
  `scripts/prepare_lesson_09_data.R`; podrobnosti v `data/README.md`. Původní `.sav`
  je v `.gitignore`, RDS je výjimkou z ignorované `data/clean/`.
- **Výřez + `id`:** bez škál žárlivosti, `nezavezne_chodenie` a téměř konstantních
  `manželia`, `rozvedený`, `deti` (rozhodnutí uživatele).
- **Rozsah škál 0–6** potvrdil uživatel; data neobsahují chybějící ani neplatné hodnoty.
- **Didaktické úpravy:** `.sav` se od starších místních exportů (`ZZ.csv`, `ZZ.jasp`)
  liší v upravených hodnotách, které vytvářejí vlivná pozorování. Uživatel rozhodl je
  ponechat a studentům uvést jen, že některá data jsou upravena pro didaktické účely,
  bez počtu. Protože je repozitář veřejný, neuvádí jejich identitu ani tato dokumentace.
- **Citace práce** dodal uživatel (Mikulíková, 2008, IS MU `th/r2kr5`).

### Úpravy podkladu a jejich dopad

- Nové názvy proměnných; `df` → `vztahy` a `analyza` (`df` je i funkce stats), `fit_1`
  se nepřepisuje (`model_1`, `model_2`, `model_3`), `|>` místo `%>%`.
- **Filtr:** podle zadání proměnná `filtr` (1/0) a `filter(filtr == 1)`; 120 ze 124 osob.
- **Model 1:** podle zadání `zavazek ~ investice` (podklad: jen délka vztahu). Varianta
  podkladu (nejdřív délka, pak složky investičního modelu, ΔR² = 0,192) je cvičením 5.
  Model 2 nejprve s délkou v měsících, pak převod na roky (úkol 6); plný model je shodný
  s `fit_2` podkladu (kontrola ověřuje koeficienty).
- **Popis:** souhrn doplněn o počet platných a chybějících hodnot a kontrolu rozsahu
  0–6 (`between()`); histogramy z-skórů s normální křivkou vynechány, výklad naopak
  zdůrazňuje, že normalita prediktorů není předpokladem.
- **Korelace:** `cor()` nahrazeno `rstatix::cor_mat()` s `cor_mark_significant()` a
  `cor_test()` pro intervaly (zadání žádá i signifikanci).
- **Semiparciální R²:** `alternative = "two.sided"`; výchozí jednostranný interval
  s horní mezí 1 by byl matoucí.
- **Diagnostika:** grafy `plot(fit, which = 1:5)` s `labels.id = analyza$id` (podklad
  označoval čísla řádků); `which = 6` vynechán jako duplicitní. Histogram reziduí přes
  `augment()` místo `hist()`. Durbinův–Watsonův test jen zmíněn (pořadí řádků nemá
  význam; `car::durbinWatsonTest()` navíc počítá p-hodnotu bootstrapem bez seedu).
  Testy `ncvTest()` a Shapiro–Wilk uvedeny jen v textu jako doplněk grafů.
- **DFBETAS:** práh opraven z „> 1/√n“ na obvyklé 2/√n; překlep „násobku standardních
  bych“; část je nepovinná.
- **Bootstrap** doplněn podle zadání: `car::Boot(R = 5000)`, `set.seed(123)`, percentilové
  95% CI. Závěry se nemění; CI spokojenosti [0,01; 0,42] je širší než klasický
  [0,07; 0,36].
- **Analýza citlivosti:** podklad vyřazoval `subset = -c(64, 74)` podle pozice řádku;
  v dnešních datech jde o osoby `id` 66 a 76, nikoli o nejvlivnější pozorování.
  Kapitola vybírá dvě osoby s největší Cookovou vzdáleností podle `id` (124 a 21);
  spokojenost 0,21 → 0,16, alternativy −0,18 → −0,12, investice 0,11 → 0,12 (*p* = 0,035).
- **Intervaly:** mřížka 0,5–6,5 roku přesahovala pozorované maximum 6,33; nyní jen
  pozorovaný rozsah. Referenční hodnoty 3,5 / 5 / 2,5 nahrazeny průměry. Objekt `pi`
  (zakrýval konstantu π) přejmenován; `left_join(pi)` bez `by` (spojení podle `.fitted`)
  nahrazeno `bind_cols()`; překlep v komentáři `Graf CI\ nci` nepřevzat. Očištěná pozorování jsou
  nepovinný oddíl.
- **Prediktivní přesnost (úkol 6):** nový oddíl s grafem predikce × skutečnost.
- Pokyny „Do textu“ a zmínky o JASP v kapitole nejsou; jejich obsah pokrývá vzorový
  zápis analýzy, výsledků a závěru.

### Zdroje

Rusbult (1980), Rusbult, Martz & Agnew (1998; strany 357–387 podle Crossref/scite) a
Le & Agnew (2003) ověřeny přes scite (bez editoriálních poznámek). Metaanalýza uvádí
vysvětlení „nearly two-thirds of the variance“, z toho věta o srovnání s naším *R*².
Fox & Weisberg (2019) a dokumentace balíčků jako odkazy.

### Ověření

Nový `check-lesson-09.R` (zapojený do `check-r.R`) spouští všechny bloky a řešení
v čisté relaci bez neočekávaných varování, ověřuje čísla v textu, shodu modelu
s podkladem, opakovatelnost bootstrapu, samostatné závěrečné řešení a při místním
`.sav` shodu RDS se zdrojem. `check-html.cjs` rozšířen na kapitoly 8 a 9 (stažení RDS
s bajtovou shodou, přesný obsah `_book/data/clean`, klávesnicově dostupné tabulky;
u krátké osmé kapitoly stačí posun osnovy na konec stránky; mobilní tabulka ke stažení
je první `.table-responsive` oddílu).

Render celé knihy (Quarto 1.9.38, R 4.5.1, UTF-8 locale), `check-r.R` (všechny
kapitoly) a `check-html.cjs` prošly. Devátá kapitola: 9 sbalených a rozbalitelných
řešení, kopírování 70 bloků, 16 grafů, 376 místních cílů odkazů, mobil 390/390 px;
osmá: bez kódu, 16 odkazů. Všech 16 grafů bylo prohlédnuto a interpretace upraveny
podle nich (rozptyl reziduí ve středním pásmu predikcí, odklon křivky u alternativ,
směry vlivu v grafech přidané proměnné a DFBETAS). Nové balíčky `broom`, `car`,
`performance`, `see`, `betaDelta`, `effectsize` doplněny do instalace a CI; `boot` je
součástí instalace R. Test pro IS MUNI k lekci zatím nevznikl.

## Sedmá kapitola: odlehlé hodnoty, χ² alternativy, `NA` v `case_when()`, 25. 10. 2026

Na připomínky uživatele:

- **Odlehlé hodnoty jako předpoklad:** u Levenova testu (odchylka extrémní
  hodnoty zvětší rozptyl skupiny; varianta s mediánem odolnější) a jako nový
  bod 4 v předpokladech *t*-testu (shoda rozptylů je nyní bod 5), doplněno
  i do souhrnu předpokladů u Welchova testu. Předpoklad Levenova testu oddělen
  prázdným řádkem od „Principu“ (dříve se slil do jednoho odstavce).
- **χ² předpoklady:** Fisherův exaktní test hlavně pro tabulky 2 × 2;
  *p*-hodnota z Monte Carlo simulace s vysvětlením (promíchání jednoho sloupce,
  pevné okrajové součty). Nové bloky `l07-chisq-rstatix` (`chisq_test()`:
  χ² = 0,398, *p* = 0,528, *n* = 765, shodné s `chisq.test()`) a
  `l07-chisq-simulace` (`set.seed(123)`, `B = 10000`, *p* = 0,5523).
  Tabulka potíží sjednocena na „Fisherův exaktní test“ a doplněna o simulaci.
- **Cvičení 5:** blok `l07-reseni-case-when-na` s podmínkou `is.na(vekr)`;
  „neuvedeno“ 2 osoby z mladší a 1 ze starší kohorty.
- Redakční úpravy uživatele zachovány; v nich opraveno: „Levenů test je“,
  „pro porovnámí … používá“ (zdvojené „pro porovnání“), „kvůli omezeném
  rozsahu“, „podíl dívek je v obou“, „rozdíl rozdíl rozptylů“, mezery na konci
  řádků v bloku `l07-popis-uvnitr`.
- `check-lesson-07.R`: shoda `chisq_test()`/`expected_freq()` s `chisq.test()`,
  opakovatelnost simulované *p*, kategorie „neuvedeno“.
- **Nepovinné načtení z URL** (`sec-testy-url`, bloky `l07-url-sav`
  a `l07-url-download`, `eval: false`) podle vzoru lekce 6. URL míří na pevný
  commit `e5f64370bf336a93af04addac052368c2b09f389`, ve kterém
  `monitoring_teaching.sav` vznikl a od té doby se nezměnil. Nový síťový
  `check-lesson-07-downloads.R` spouští oba bloky; data z URL i stažený soubor
  se shodují s místním vstupem (`identical()`, MD5). `check-lesson-07.R`
  povoluje tyto dva přeskočené bloky.

## Sedmá kapitola: APA, cor_test, Shapirův–Wilkův test, 25. 10. 2026

Na pokyn uživatele (jen kapitola 7):

- **APA:** kurzíva u statistických značek v textu, popiscích grafů, tabulkách,
  vzorových zápisech a nadpisech (*M*, *SD*, *n*, *N*, *t*, *F*, *p*, *d*, *r*,
  *df*, *W*, *z*; „*t*-test“, „*p*-hodnota“, „Cohenovo *d*“). Bez kurzívy zůstávají
  řecká písmena (χ², α, μ, ρ), CI, kód, `fig-alt` a LaTeX. Provedeno skriptem
  omezeným na prózu a `fig-cap` a zkontrolováno ručně; ve vykresleném HTML
  nezůstaly neuzavřené hvězdičky.
- **`cor_test()`** vedle `cor.test()`: tabulka jako první argument, tibble,
  respektuje `group_by()` (cvičení 4); upozornění, že `cor` zaokrouhluje na
  2 desetinná místa. Výsledky shodné s `cor.test()` (ověřuje kontrola).
- **Shapirův–Wilkův test** (`sec-testy-shapiro`) před Levenovým testem;
  připomenutí principů testování hypotéz přesunuto sem jako k prvnímu testu.
  Chlapci *W* = 0,990, *p* = 0,032; dívky *W* = 0,983, *p* < 0,001; ve čtyřech
  skupinách kohorta × pohlaví *p* < 0,001 až 0,069. Výhrada o síle testu podle
  Ghasemi & Zahediasl (2012; tvrzení ověřena v plném textu PMC3693611)
  a Lumley et al. (2002) k platnosti *t*-testu u velkých vzorků (metadata
  ověřena přes Crossref).
- **Q-Q pás i ve skupinách** (`fig-testy-qq-pohlavi`, `"ts"`, `identity = TRUE`):
  mimo pás u chlapců 1 pod / 77 nad, u dívek 121 / 47.
- **Cvičení 6** doplněno o empirickou hustotu; **nové cvičení 7** – Q-Q grafy
  `facet_grid(kohorta ~ pohlavi)`; mimo pás 5, 30, 0 a 6 bodů.
- Tabulky rozhodnutí a častých potíží, shrnutí a zdroje doplněny.

Ověření: render sedmé kapitoly, `check-lesson-07.R` (nově přímka y = x
a opakovatelnost pásu ve skupinách a ve cvičení 7, `cor_test()`, Shapirův–Wilkův
test), `check-r.R` a `check-html.cjs` (sedmá kapitola: 8 řešení,
70 kopírování, 15 grafů, mobil 390/390 px) prošly; nové grafy prohlédnuty.

## Sedmá kapitola: připomínky a redakce, 25. 10. 2026

Commit zahrnuje redakční úpravy uživatele v `lekce_07.qmd` (formátování
argumentů kódu na více řádků, stylistika, původ dat přímo z projektu Cesty
do dospělosti, termín „rovnice modelu“, exces a chvosty u špičatosti aj.).
V nich opraveno: „datouvou“ → „datovou“, „mezi 5 až 12“ → „od 5 do 12“;
termín „rovnice modelu“ doplněn o *formula* a sjednocen u `t_test()`
a `cor.test()` (dříve „formule“).

- **Histogram věku:** bez `na.rm = TRUE`; očekávané varování „Removed 3 rows
  containing non-finite outside the scale range (`stat_bin()`)“ výklad využívá
  jako kontrolu počtu chybějících hodnot. `check-lesson-07.R` má nově seznam
  očekávaných varování (tento blok, právě jedno).
- **Q-Q grafy s `identity = TRUE`** (jako podkladový skript): referenční přímka
  y = x; osa x odpovídá normálnímu rozdělení s průměrem a SD z dat (ověřeno:
  shoda s `qnorm(ppoints(n), mean, sd · √((n − 1)/n))`), tedy stejné křivce jako
  `stat_theodensity()`. Mimo pás `"ts"` 130 bodů pod a 274 nad (dříve 127/270);
  interpretace se nemění. Kontrola ověřuje přímku y = x u obou grafů
  a opakovatelnost pásu.
- **Nezávislost pozorování:** doplněno, že podobnost uvnitř tříd a škol lze
  posoudit a zohlednit smíšeným (víceúrovňovým) modelem se školou a třídou jako
  náhodnými faktory; je to nad rámec lekce a výřez tyto proměnné neobsahuje.
  Stručně i v omezeních závěru.
- Tabulka rozhodnutí doplněna o ponechané varování a přímku y = x.

Ověření: render sedmé kapitoly, `check-r.R` (7 kapitol) a `check-html.cjs`
(sedmá kapitola: 7 řešení, 67 kopírování, 14 grafů, mobil 390/390 px) prošly;
oba nové Q-Q grafy vizuálně zkontrolovány.

## Sedmá kapitola bez ggmosaic, 24. 10. 2026

Po sloučení PR #30 selhalo sestavení v GitHub Actions: `pak` nenašel
`any::ggmosaic` a hlásil konflikt závislostí i u ostatních balíčků. Balíček
ggmosaic byl 10. 11. 2025 odstraněn z CRAN (nebyly opraveny hlášené problémy),
takže by jej přes `install.packages()` nenainstalovali ani studenti. Místní
render prošel jen díky starší instalaci.

Nepovinný mozaikový graf (`sec-testy-mozaika`) nahradil sloupcový graf podílů
s `position = "fill"` (`sec-testy-graf-podilu`, `fig-testy-podily`), známý
z druhé lekce. Výklad upozorňuje, že graf podílů na rozdíl od mozaiky
nezobrazuje velikost kohort. ggmosaic odstraněn z instalace, CI a z instalačního
bloku lekce. `check-lesson-07.R` ověřuje podíly dívek v grafu (57,7 % a 60,0 %);
z podkladového skriptu dál vyřazuje `library(ggmosaic)`. Výsledky testů se nemění.

Ověření: render celé knihy, `check-r.R` (7 kapitol) a `check-html.cjs`
(sedmá kapitola: 7 řešení, 67 kopírování, 14 grafů, mobil 390/390 px) prošly;
nový graf vizuálně zkontrolován. Běh GitHub Actions ověří pull request.

**Doplněk po prvním běhu CI:** `check-lesson-07.R` v CI selhal na varování
„The package "fitdistrplus" is required for `stat_theodensity()`“. Balíček
je u ggh4x jen v `Suggests`, takže se automaticky neinstaluje; render přitom
proběhl a grafy neměly normální křivku. Místně byl balíček nainstalovaný
z dřívějška, proto chybu místní kontrola nezachytila. `fitdistrplus` doplněn
do instalačního bloku lekce (s vysvětlením), `00_instalace_balicku.R`, CI
a do tabulky častých potíží. Místně znovu prošly `check-lesson-07.R`, render
sedmé kapitoly a `check-html.cjs`; selhání bez balíčku nebylo místně
reprodukováno, vychází z logu GitHub Actions.

## Sedmá kapitola: základní statistické testy, 24. 10. 2026

Podkladem je `scripts/week_07.R`, zachovaný beze změny (SHA-256
`d4e9e790057fbad9b5ba5f83aeb48a7535f5c7a234332294898339cec403252b`).
Kapitola `lekce_07.qmd` navazuje na boxplot a panely (lekce 2), `.by` (3),
faktory (4), SPSS a popisky (5) a skóry, alfa a Q-Q grafy (6). Obsahuje šest
průběžných cvičení a samostatně spustitelnou závěrečnou úlohu; všech 7 řešení
je sbalených. Název určil uživatel.

### Rozhodnutí uživatele

- **Data:** zveřejněn jen výukový výřez `data/raw/monitoring_teaching.sav`
  (13 sloupců, viz `data/README.md`); původní `long2.sav` (SHA-256
  `ae5cc618ba3e7fc1b4718301094ef9c37995cb9bcb618401c7de3dd522dea6fe`) je
  v `.gitignore`. Generátor `scripts/prepare_lesson_07_data.R`.
- **Původ:** uživatel uvedl, že data jsou „myslím“ z projektu Cesty do dospělosti.
  Stránka FSS MU (GAČR GAP407/12/0854, 2012–2016) sběr z roku 1999 ani kohorty
  nepopisuje; kapitola proto vazbu uvádí jako údaj vyučujícího. **Neověřeno.**
- **Kohorta 66:** opravena na 6 (věk 12,2; mladší kohorta 11,8–13,9, starší
  15,8–19,1). Komentář podkladu žádal `NA`, kód podkladu hodnotu přeřazoval.
- **Welchův t-test** jako výchozí (Delacre et al., 2017; Zimmerman, 2004);
  Levene jen popisně, Studentův test pro srovnání.
- **χ² test bez Yatesovy korekce** (`correct = FALSE`; Campbell, 2007).
- Výklad každého testu: účel, princip, předpoklady, funkce, výstup; tabulka
  rozhodnutí; závěr s odpovědí na otázku, velikostí rozdílu a omezeními.

### Opravy podkladu a jejich dopad

- Cesta `data/long2.sav` neexistuje; kapitola čte `data/raw/monitoring_teaching.sav`.
- `if_else(kohorta == 66, "mladší kohorta", kohorta)` po `as_factor()` tiše
  převádělo kohortu na text a ponechávalo prázdnou úroveň „66“. Oprava kódu
  probíhá před převodem; převod přes `factor(levels, labels)` s českými názvy
  (`chlapci`/`dívky`, `mladší`/`starší`). Výsledky se nemění.
- `stat_theodensity(distribution = "norm")` – argument se ignoroval (ggh4x
  používá `distri`); výchozí rozdělení je normální, takže grafy se nemění.
- `geom_point(stat = "summary", fun.y = "mean")` – `fun.y` se ignoroval a
  použil se `mean_se()` se zprávou; nahrazeno `stat_summary(fun = mean,
  geom = "point")`. Poloha bodu (průměr) se nemění.
- Chybějící `+` před `theme_mosaic()`: motiv se nepoužil a vypisoval se
  objekt motivu. Opraveno.
- Boxplot kohort používal `drop_na(pohlavi)`; kapitola vyřazuje chybějící skór
  a u analýz pohlaví i pohlaví (`analyza_pohlavi`, 755 osob).
- Úkol 7 míchal `kohorta_moje` (souhrny), `kohorta` (grafy, testy). Kapitola
  používá zaznamenanou `kohorta` všude; `kohorta_moje` (`case_when()`) slouží
  jen k nácviku a srovnání (16 nezařazených: 3 bez věku, 13 starších 17 let).
- χ² test: podklad testoval `kohorta_moje` na vektorech s NA (výstup n = 768,
  χ² = 0,235, p = 0,63, s Yatesovou korekcí). Kapitola: `kohorta`, 765 úplných
  případů, bez korekce χ²(1) = 0,40, p = 0,53 (s korekcí 0,31, p = 0,58).
  Závěr se nemění.
- Studentův test (t(753) = −3,30, p = 0,001) nahrazen Welchovým
  (t(681,95) = −3,31, p = 0,00098); intervaly se liší v tisícinách.
- `cohens_d(ci = TRUE)` počítá bootstrap; podklad bez seedu a s `ci.type =
  "norm"`. Kapitola: výchozí percentilový bootstrap a `set.seed(123)`
  (d = −0,24 [−0,38; −0,09]); kontrola ověřuje opakovatelnost.
- `psych::corr.test()` nahrazen `cor.test()` (jedna dvojice, přímý výstup
  s CI); výsledek r = −0,28 [−0,35; −0,22] shodný. Doplněna korelace uvnitř
  kohort (−0,16 a 0,01) jako argument, proč celková korelace hlavně opakuje
  rozdíl kohort.
- Q-Q grafy: podklad `identity = TRUE`; kapitola nastavení šesté lekce.
  **Zjištění:** skór má jen 36 hodnot a při n = 758 leží asi polovina bodů mimo
  pás `"ts"` (127 pod, 270 nad), u pásu `"pointwise"` 274; po rozprostření
  hodnot uvnitř jejich intervalu (jitter ±1/18, jen autorská kontrola) zůstává
  mimo pás jen 19 bodů u stropu 4. Kapitola proto pás u celkového grafu ukazuje
  a vysvětluje, proč jej nelze číst doslova; skupinové Q-Q grafy jsou bez pásu.
- Histogramy mají šířku 1/9 s `center = 1` místo výchozích 30 intervalů.
- Komentáře podkladu o JASP a pokyny „Do textu“ nejsou v lekci; jejich obsah
  pokrývají cvičení, vzorový zápis výsledku a závěr analýzy.
- Přejmenování: `df` → `adolescenti` (`df` je i funkce stats),
  `na_monit` → `n_miss_monit` jako v lekci 6. Kontrola ověřuje shodu skóru
  `monit` i pořadí osob s podkladem (ř. 1–144, opravená cesta).

### Ověření

Nový `check-lesson-07.R` (zapojený do `check-r.R`) spouští všechny bloky a
řešení v čisté relaci bez neočekávaných varování, ověřuje číselné interpretace,
shodu skóru s podkladem, Welch/Student/`t.test()`, opakovatelnost bootstrapu,
χ² bez korekce, `case_when()`, testy uvnitř kohort, samostatné závěrečné řešení
a při místním `long2.sav` shodu výřezu s originálem. `check-html.cjs` rozšířen
na sedmou kapitolu (stažení s bajtovou shodou, obsah publikovaného `data/raw`,
klávesnicově dostupné tabulky).

Render celé knihy (Quarto 1.9.38, R 4.5.1, UTF-8 locale), `check-r.R` pro všech
sedm kapitol a `check-html.cjs` prošly. V sedmé kapitole 7 sbalených
a rozbalitelných řešení, kopírování 67 bloků, 14 grafů, 419 místních cílů odkazů,
mobil 390/390 px, bez chyb JavaScriptu. Všech 14 grafů bylo prohlédnuto
a interpretace upraveny podle nich. Zdroje ověřeny přes scite (Delacre et al.
2017 má opravu doplňkových simulací, 10.5334/irsp.661; hlavní závěr nemění).
R hlásí obvyklá upozornění na balíčky sestavené pod R 4.5.3. Nové balíčky
`rstatix`, `ggh4x`, `ggmosaic` doplněny do instalace a CI. Test pro IS MUNI
k lekci zatím nevznikl. Veřejné nasazení lokální kontrola nepotvrzuje. Kontrola
rozdílů prošla u všech autorských souborů; původní `week_07.R` obsahuje vlastní
koncové mezery, které se kvůli zachování podkladu neupravují.

## Mobilní tabulka častých potíží, 18. 10. 2026

GitHub Actions odhalily v šesté lekci přesah tabulky „Časté potíže“
na 416 px při šířce obrazovky 390 px. Předchozí místní kontrola
na Windows tento přesah nezachytila. Tabulka nyní používá vlastní
vodorovně posuvný obal `table-responsive`, pojmenovaný pro čtečky
obrazovky a dostupný klávesnicí. Obsah tabulky a výpočty se nemění.

Kontrola HTML navíc záměrně zvětšuje písmo kódu v této tabulce:
ověřuje vznik místního přesahu, zachování šířky stránky a posun
šipkou na klávesnici. Po návratu původního písma ukládá mobilní
snímek tabulky pro vizuální kontrolu.

Ověření: render celé knihy (Quarto 1.9.38), souhrnná kontrola R
v UTF-8 relaci a úplná kontrola HTML prošly. Všech šest kapitol má
na mobilu šířku 390/390 px, všech 61 řešení a 514 kopírování funguje,
bez chyb JavaScriptu. Prošel i nový test širokého kódu a posouvání
klávesnicí; mobilní snímek tabulky byl vizuálně zkontrolován.
Prošel `git diff --check`. Místní ověření proběhlo na Windows;
linuxový běh GitHub Actions je samostatná kontrola pull requestu.

## Šestá kapitola: připomínky k názvu a grafům, 18. 10. 2026

Název je „Práce se skóry dotazníkových škál“. Všechny blokové ukázky
lekce nyní pokračují po pipe na novém řádku; všechna nastavení
`base_size` v lekci jsou 13. Porovnání přímky a loess používá
červenou a modrou i v závěrečném řešení, včetně barev pásů.

Histogram emoční otevřenosti vzniká ve třech krocích: samotný histogram
s hustotou na svislé ose, červená plná normální hustota a modrá tečkovaná
empirická hustota. Barvy se mapují v `aes()`, takže vzniká legenda;
`key_glyph = "path"` zobrazuje empirickou hustotu v legendě jako čáru.
Výklad vysvětluje odhad hustoty, vyhlazení a pozorovaný plošší vrchol
empirické křivky. Oporou je oficiální dokumentace
[geom_density](https://ggplot2.tidyverse.org/reference/geom_density.html).
Data, skórování a statistické postupy se nemění.

Ověření: celá lekce včetně všech řešení prošla `check-lesson-06.R`
v čisté relaci R s UTF-8 locale; zachována shoda skórů s podkladem.
Prošel render celé knihy a po závěrečné úpravě legendy nový render
šesté kapitoly. Kontroly R a HTML byly přizpůsobeny novým barvám
a názvu kapitoly. Úplná kontrola HTML prošla: v šesté kapitole 7 řešení,
66 kopírovaných bloků a 20 grafů; všech šest kapitol bez chyb JavaScriptu
a bez přetékání při šířce 390 px. Vizuálně zkontrolováno všech 20 grafů
šesté lekce, nové legendy také samostatně v plném rozlišení.
Prošel rovněž `git diff --check`.

## Oprava lokálního renderu českých popisků, 18. 10. 2026

Po předchozím renderu uživatel upozornil na náhradní zápisy `<U+00F3>`
a podobné v grafech. Diagnostika R 4.5.1 ve stejném prostředí potvrdila,
že zděděné `LANG`, `LC_ALL` a `LC_CTYPE` s hodnotou `C.UTF-8` Windows
nepřijalo: `Sys.getlocale()` vracelo `C` a UTF-8 v `l10n_info()` bylo
`FALSE`. Po nastavení `English_United States.utf8` je UTF-8 `TRUE`.
Zdrojové české popisky zůstaly správné; poškození vzniklo při lokální
tvorbě PNG, nikoli zalamováním URL v CSS. Předchozí kontrola HTML
ověřovala načtení obrázků, nikoli správnost textu uvnitř nich, a tuto
chybu nezachytila. Postup pro Windows je doplněn v `docs/provoz.md`.

Kontrola `check-r.R` nyní nevyhovující locale odmítá s pokynem k opravě
a novému renderu. Ověřeno: původní prostředí skončí touto chybou;
UTF-8 prostředí projde celou kontrolou R. Celá kniha byla znovu vykreslena
a prošla kontrolou HTML všech šesti kapitol (61 řešení, 512 kopírování,
390/390 px, bez chyb JavaScriptu). Vizuálně byly zkontrolovány aktuální
přehledy všech 50 vykreslených grafů kapitol 2, 3, 4 a 6, včetně řešení;
popisky mají správnou diakritiku. Q-Q graf s oběma pásy z uživatelova
snímku byl zkontrolován také samostatně v plném rozlišení.

## Mobilní přetékání URL, 18. 10. 2026

Kontrolu GitHub Actions zastavoval mobilní layout. V seznamu literatury
šesté kapitoly se dlouhý DOI odkaz nezalamoval; při šířce viewportu 390 px
a fontu Arial dosahovala stránka 413 px. Společný styl nyní umožňuje
zalamování doslovných URL (`main a.uri`, `overflow-wrap: anywhere`).
Text odkazů, jejich cíle, výukový kód ani analytické výsledky se nemění.

Kontrola HTML navíc testuje URL šesté kapitoly s náhradním fontem Arial.
Při přetékání vypisuje kapitolu, naměřené šířky a prvky přesahující viewport;
vynechává obsah uzavřený v lokálně posuvných či oříznutých kontejnerech.
Původní kontrola šířky celé stránky zůstává zachována.

Ověření: úspěšný render celé knihy v Quarto 1.9.38 a úplná kontrola HTML
všech šesti kapitol (61 řešení, 513 kopírovaných bloků, obrázky, lokální
odkazy a stahování, bez chyb JavaScriptu). Všechny kapitoly mají při
viewportu 390 px šířku stránky 390 px. Regresní kontrola s Arialem prošla;
dočasné vypnutí opravy na novém renderu reprodukovalo 413 px. Výsledný
mobilní seznam literatury byl zkontrolován také vizuálně. `git diff --check`
prošel. Samostatná kontrola výpočtů R nebyla opakována; změna se týká pouze
CSS a kontroly HTML, celý výukový kód se vykonal při renderu.

## Šestá kapitola: revize a zkrácení, 18. 10. 2026

Na pokyn uživatele (připomínky k `lekce_06.qmd`) byla kapitola zkrácena
a upravena. Záznam níže z 17. 10. 2026 platí, pokud jej tato revize nemění.

- **Vyřazeno:** oddíly Korelace (Pearson, Spearman, korelační matice,
  cvičení 6) a Jednoduchá lineární regrese (`lm`, rezidua, `predict`,
  intervaly, cvičení 8). Odpovídající části `week_06.R` zůstávají
  nezpracované pro případnou další lekci. Úvod oddílu o rozdělení skórů
  nyní navazuje na bodový graf; zmínka o reziduích je obecná. Závěrečná
  úloha (věk) je grafická: histogram věku, bodový graf s přímkou a loess,
  bez testů. Cvičení přečíslována (6 = rozdělení), lekce má 7 řešení.
- **Popisky hodnot:** `remove_val_labels()` odstraněno (i ze závěrečné úlohy).
  Ověřeno: `5 - x` u `haven_labelled` vrací `numeric` bez popisků hodnot
  i `var_label`; neobrácené položky zůstávají `haven_labelled`; `psych::alpha()`
  a `c_across()` fungují při načteném labelled. Nový oddíl vysvětluje ztrátu
  atributů a tři způsoby, jak popisky zachovat. Skóry jsou identické.
- **Doplněno:** načtení z URL (`read_rds()` přímo i `download.file()` do
  `data/clean`) s pevným commitem `9a078dd07469f7188224031f35b93ecf3c84dccf`,
  který je díky běžnému sloučení PR #21 součástí historie `main`.
  `group_by(id)` jako ekvivalent `rowwise()` (ověřena jedinečnost
  `id` a `identical()` skórů), `drop_na()` (166 vs. 58 řádků bez sloupců),
  srovnání `limits` (sklon −0,06, n = 59, dvě varování) a `coord_cartesian()`
  (sklon 0,20), legenda trendových čar podle `sec-legenda-modelu`.
- **qqplotr 0.0.7:** Q-Q grafy s bodovým a simultánním tail-sensitive pásem
  (Aldor-Noiman et al., 2013, DOI ověřeno; s opravou 10.1080/00031305.2014.970871).
  Pás `"ts"` je simulovaný, proto `set.seed(123)`; kontrola ověřuje shodu
  pásu při opakovaném sestavení. Postoj k pomoci: 31 + 2 body mimo bodový
  pás, 11 nejnižších pod pásem `"ts"`, 4 body ze schodu u skóru 3 nad ním;
  pásy `"ks"` a `"ell"` nejnižší skóry pokrývají (text na závislost na typu
  pásu upozorňuje). Shapiro–Wilk pro `tot_help` p ≈ 1,3 × 10⁻⁵ (jen
  autorská kontrola, v textu neuvedeno); emoční otevřenost celá v pásu `"ts"`.
  Balíček doplněn do instalace, CI a varování o maskování `stat_qq_line()`.
- **Jazyk:** „Cronbachovo alfa“ jako nesklonné neutrum v kapitole, `index.qmd`
  a README; „psychometrika“; osy jako `x` a `y` v textu (ne v `fig-alt`);
  loess popsán jako podmíněný průměr proměnné na ose `y`.
- **Ověření:** `check-lesson-06.R` přepsán (popisky, `group_by`, `drop_na`,
  sklony obou přiblížení, legenda, počty bodů mimo pásy, `ks`/`ell`,
  samostatné závěrečné řešení), nový síťový `check-lesson-06-downloads.R`
  (bajtová shoda obou RDS). Render celé knihy (Quarto 1.9.38, R 4.5.1),
  `check-r.R` a `check-html.cjs` (cíl osnovy `sec-skory-rozdeleni`, snímek
  `html-qqbands`) prošly; nové grafy prohlédnuty a interpretace upraveny podle
  nich (popisek osy u grafu pásů ořezán legendou → legenda dole).

## Šestá kapitola: skóry škál, korelace a regrese, 17. 10. 2026

Podkladem je `scripts/week_06.R`, zachovaný beze změny (SHA-256
`ce8e104469995a6de90d4916c7a4b82a7d52a47b82cc97a6acf4ea6c0ad1dd16`).
Kapitola `lekce_06.qmd` navazuje na grafy (lekce 2), dplyr (3), vektory
a recyklaci (4) a na data o vyhledávání pomoci, `across()` a popisky (5).
Obsahuje osm průběžných cvičení a samostatně spustitelnou závěrečnou úlohu;
všechna řešení jsou sbalená.

### Rozsah a vstupy

- **Vynechaná část podkladu:** na pokyn uživatele lekce končí jednoduchou
  regresí. Část od ř. 705 (`Comparing men and women`: boxplot/violin
  s `mean_cl_normal`, t-testy včetně rstatix, Cohenovo d, Levene,
  Shapiro–Wilk) zůstává nezpracovaná pro případnou další lekci. Proto nejsou
  potřeba balíčky rstatix ani Hmisc; nově je v instalaci a CI pouze `psych`.
- **Data:** uživatel dodal `data/clean/help_seeking_data.rds`
  (SHA-256 `9d37eb06777e119be5472c265ba47ca22e38e34e9ea193bfdfe1f9fd06eb1c0a`)
  a `data/clean/help_seeking_codebook.rds`
  (`7111a09afc3a937518ef59203fcd8887d586f72ba1b87bf0dbe056cd60c00991`).
  Podklad je čte z `data/…`; kapitola používá skutečné umístění `data/clean/…`.
  Shoda všech 33 sdílených sloupců s `help_seeking.xlsx` po převodu `-99`
  byla ověřena. Kategorie jsou anglické, odlišné od české přípravy v lekci 5;
  kapitola to studentům výslovně vysvětluje. Oba soubory jsou výjimkou
  v `.gitignore`, publikované přes `project.resources` a ke stažení z kapitoly.

### Úpravy podkladu a jejich důvody

- **Popisky hodnot:** aritmetika i `psych::alpha()` s `haven_labelled`
  fungují jen při načteném jmenném prostoru haven (zde přes labelled);
  bez něj skončí chybou `<double> - <haven_labelled> is not permitted`,
  resp. selháním převodu v psych. Kapitola proto po načtení výslovně volá
  `remove_val_labels()`. Hodnoty se nemění; kontrola dokládá shodu skórů
  s podkladem.
- **Neúplný kód:** druhý histogram v podkladu (ř. 540) nemá `hs_rec %>%`
  a skončil by chybou; opraveno. Duplicitní blok ř. 151–162 a druhý Q-Q graf
  téže proměnné sloučeny. Pipe `%>%` nahrazen `|>` jako v lekcích 3–5;
  `check-lesson-06.R` spouští skórování z podkladu (ř. 1–307) a ověřuje
  identické `tot_help`, `tot_emo` i pořadí osob.
- **Demonstrace chyb:** `mean(help_01:help_10)` je označená záměrná chyba
  (`NA/NaN argument`). Text ukazuje i tiché chyby bez `na.rm` a bez
  `rowwise()`; společný průměr bez `rowwise()` je 3,00 pro všechny.
- **Alfa:** komentář „alfa kolem 0,82 je dobrá“ nahrazen výkladem výstupu
  (`raw_alpha`, interval, `alpha if dropped`, `r.drop`) a omezení
  s ověřenými zdroji (Sijtsma, 2009; McNeish, 2018) a dokumentací psych
  (výchozí `check.keys = FALSE`, párové korelace). Slabá položka `help_04`
  se nevyřazuje; pevné prahy nejsou vydávány za univerzální.
- **Jitter:** `geom_jitter()` nemá v ggplot2 4.0 argument `seed`, takže by
  grafy nebyly reprodukovatelné. Používá se `position_jitter(..., seed = 123)`
  uložené v objektu `posun`; posun 0,05 jako v podkladu (variantu 0,1/0,3
  pro ukázku motivu nahrazuje stejný posun). Od prvního grafu s vysvětleným
  varováním „Removed 6 rows“ se pracuje s `hs_dvojice` (166 úplných dvojic).
- **Trendové čáry:** `geom_smooth()` má výslovně `method` i `formula`, aby
  nevznikaly zprávy o výchozí metodě; 99% pás z podkladu zachován.
- **Spearman:** `exact = FALSE` místo nevysvětleného varování o shodách.
  Formule s `conf.level = 0.99` sloučena s ukázkou zápisu přes `data`.
  Korelační matice používá plné `"pairwise.complete.obs"` místo částečné
  shody `"pairwise"`; doplněn rozsah n 156–166 a srovnání se 123 úplnými.
- **Rozdělení:** z-skóry počítány výslovně v `mutate()` místo `scale()`
  v `aes()` (matice). Doplněno, že normalita samotných proměnných není
  podmínkou korelace/regrese; přidán Q-Q graf reziduí, který využívá
  `na.exclude` (rezidua délky 172 lze připojit k tabulce).
- **Predikce:** mřížka omezena na pozorovaný rozsah 1,24–5,65 místo 1–6
  (extrapolace). Objekt `pi` přejmenován na `pi_tab`, protože zakrýval
  konstantu π. `left_join(ci, pi, by = "fit")` (párování podle desetinného
  odhadu) nahrazeno `bind_cols()`; kontrola dokládá shodu obou výsledků
  na této mřížce. Výklad upozorňuje, že predikční pás přesahuje hranici 4.
- **Závěrečná úloha:** nová, nevychází z podkladu: věk a postoj k pomoci
  (165 osob, *r* = 0,01 [−0,14; 0,16]). Interpretace odlišuje nezjištěný
  vztah od důkazu nulového vztahu.
- **Popisky a jazyk:** české popisky os; škála emoční otevřenosti pojmenována
  jako v lekci 5. Pracovní překlad položek v textu není validovaným překladem.

### Ověření

Nový `check-lesson-06.R` (zapojený do `check-r.R`) spouští všechny bloky
a řešení v čisté relaci, vyžaduje jedinou označenou chybu a dvě očekávaná
varování (psych před obrácením, „Removed 6 rows“ u prvního grafu; grafy
se při kontrole skutečně vykreslují), ověřuje číselné interpretace, shodu
`bind_cols()` s `left_join()`, shodu skórů s podkladem a samostatně spouští
závěrečné řešení. `check-html.cjs` rozšířen na šestou kapitolu včetně dvou
stažení s bajtovou shodou a přesného obsahu publikovaných `data/raw`
a `data/clean`.

Prošel render celé knihy (Quarto 1.9.38, R 4.5.1), `check-r.R` pro všech
šest kapitol a po závěrečných textových úpravách znovu render šesté kapitoly
a `check-lesson-06.R`. Kontrola HTML prošla pro všech šest kapitol: v šesté
9 sbalených a rozbalitelných řešení, skutečné kopírování 70 úseků kódu,
15 grafů, 496 místních cílů odkazů, šířka 390 px bez přetékání, bez chyb
JavaScriptu. První běh odhalil přetékání dvou vzorců MathJax a dvou dlouhých
inline kódů na mobilu; vzorce byly zkráceny a kód rozdělen. Všech 15 grafů
bylo prohlédnuto a interpretace upraveny podle skutečného vzhledu (plochý
začátek křivky loess, konce rozdělení, predikční pás nad 4). Externí odkazy
vrátily HTTP 200; kotva R4DS opravena na `#sec-across`. Místní Playwright
neměl svou verzi prohlížeče, kontrola proto běžela s `CHROME_PATH` na
nainstalovaný Chrome. R hlásí obvyklá upozornění na balíčky sestavené
pod R 4.5.3. Veřejné nasazení tato lokální kontrola nepotvrzuje.
Kontrola rozdílů je čistá u všech autorských souborů; původní `week_06.R`
obsahuje vlastní koncové mezery, které se kvůli zachování podkladu neupravují.

## Chybějící kódy ve výpočtech a datum z Excelu, 10. 10. 2026

- Doplněno skutečně spuštěné porovnání `mean(..., na.rm = TRUE)` pro
  `haven_labelled_spss` s hodnotami 1, 2, 9, NA a pro vektor po
  `user_na_to_na()`. Výsledky 4 a 1,5 dokládají zahrnutí kódu 9 před
  převodem; `is.na()` přitom respektuje jeho definici jako chybějícího.
  Jde o demonstraci výpočtu, nikoli věcnou interpretaci průměru Ne/Ano.
- Rozšířen výklad sériového čísla dne v Excelu a rozdílu mezi číselnou
  reprezentací a formátem buňky. Ukázka nyní vypisuje původní čísla,
  převedená data i třídu `Date`. Vysvětluje, proč se mohou načíst čísla,
  potřebu ověřit jejich význam, systém 1900/1904 i ztrátu času při převodu.
- Začleněna uživatelská redakce navazujících oddílů o faktorech, popiscích,
  hlavičkách, ukládání a závěrečné úloze. Opraveny drobné gramatické chyby,
  mezery kolem inline kódu a koncové mezery. Výrok o reprodukovatelnosti
  uloženého prostředí upřesněn: uložené objekty samy nedokládají postup
  přípravy a nenahrazují skript. Původní `week_05.R` zůstává beze změny.

Ověření této redakce: prošel render upravené kapitoly a její kontrola
v čistém R včetně všech řešení a nových kontrol průměrů a kalendářních dat.
Kontrola HTML všech pěti kapitol skončila bez chyb; v páté kapitole ověřila
9 sbalených řešení, kopírování všech 101 bloků kódu, 391 místních odkazů
a mobilní šířku 390 px bez přetékání. Nové výstupy a jejich okolní výklad
byly zkontrolovány také vizuálně. Při spuštění se objevila pouze očekávaná
varování o sestavení některých balíčků v novější verzi R a záměrná ukázka
varování při parsování. Celá kniha se při této dílčí redakci znovu nerenderovala.

## Redakce páté kapitoly podle připomínek, 10. 10. 2026

- Zachována a začleněna místní uživatelská redakce lekce. Opraveny drobné
  překlepy v zadáních a výkladu (cesta, údaj, věk a jídlo, výsledný sloupec,
  Asie) a neúplná věta o opětovném importu. Původní `week_05.R` se nemění.
- Tabulka ke stažení má jeden odkaz pro každý vstup; GitHub URL zůstávají
  v online příkladech. Nový pátý vstup `ceske_odpovedi.csv` je čistě fiktivní
  výuková ukázka v Windows-1250, vytvořená samostatným reprodukovatelným
  skriptem. Zařazen výslovně mezi publikované zdroje a kontrolované downloady.
- Online ukázky používají `stringr::str_c()` místo `paste0()`. Vysvětlen
  binární zápis `wb`, zachování bajtů, úprava konců řádků ve Windows
  a možné poškození binárního souboru při textovém zápisu. Upřesněn dosah
  `showWarnings` u `dir.create()`. Doplněn význam zkratek CSV a TSV.
- Standardizaci názvů předchází ruční `rename()` bez přiřazení, následované
  kontrolou nezměněného objektu; pak `clean_names()` a kombinace obou funkcí.
  Rozveden význam každého argumentu `if_else()`, volba pro každou pozici,
  zachování původních hodnot a chování při `NA`.
- Nový oddíl ukazuje skutečně nesprávný výchozí import češtiny, odhad
  `guess_encoding()` a opětovný import s doloženým kódováním. Odhad není
  vydáván za jistotu a jeho confidence není interpretována jako přesnost.
- Rozšířen rozdíl `as.factor()` a funkcí pro metadata haven; ponechání
  číselných kódů ordinálních položek je vysvětleno ve vztahu k pravidlům
  skórování, nikoli jako automatické oprávnění k průměrování.
- Doplněn záměr seminárního projektu a význam předpon `help_` a `emo_`;
  sjednoceno označení emoční otevřenosti podle upřesnění vyučujícího.
- `setdiff()` je předvedeno před opravou, po změně pouze dat a po opravě
  slovníku. Původní názvy se shodují včetně překlepu, takže první kontrola
  správně nic nehlásí. Průběžná kontrola dokládá oba rozdíly po přejmenování.

Ověření této redakce: prošel render celé knihy, projektová kontrola R
v čistých relacích i síťové ukázky se `str_c()`. Rozšířená kontrola potvrzuje
shodu ruční a automatické standardizace názvů, zachování objektu bez
přiřazení, oba rozdíly po přejmenování jen dat a správný i chybný import
fiktivního souboru. Odhad jeho kódování v ověřeném prostředí uvedl
Windows-1250 s confidence 0,53; výklad na této číselné hodnotě nezávisí.
HTML kontrola prošla pro všech pět kapitol: u páté 9 sbalených řešení,
97 skutečně zkopírovaných úseků kódu, 383 místních cílů odkazů a všech
5 stažení včetně bajtové shody s originály. Bez chyb JavaScriptu a bez
přetékání stránky při 390 px. Nové výstupy a mobilní tabulka byly
vizuálně prohlédnuty. Kontrola rozdílů prošla. Upozornění na balíčky
sestavené pod novějším R a záměrné varování parseru zůstávají stejné
jako v předchozím ověření. Nasazení nové redakce na veřejný web není
součástí lokálních kontrol.

## Pátá kapitola: import a základní příprava dat, 10. 10. 2026

Podkladem je `scripts/week_05.R`, zachovaný beze změny (SHA-256
`1643c71fb5f9f113acaf9ec3480233140afb8f7ef1b7957c8f5317a6e72e7ce1`).
Lekce navazuje na projekty, dplyr, typy, faktory a pojmenované seznamy.
Zahrnuje osm průběžných cvičení a samostatně spustitelnou závěrečnou úlohu.
Všechna řešení jsou ve výchozím stavu sbalená. Skórování škál a reliabilita
nejsou předmětem této lekce.

### Úpravy podkladu a jejich důvody

- **Vstupy a dostupnost:** místo IS MUNI používá kapitola čtyři místní vstupy
  v `data/raw`, tlačítka ke stažení z výsledného webu a přímé GitHub URL
  s pevným datovým commitem. Online varianty se při renderu nespouštějí;
  hlavní postup funguje bez internetu. `_quarto.yml` zveřejňuje výslovný
  seznam čtyř souborů, nikoli celou složku s dalšími místními daty.
- **Původ dat:** vyučující doložil seminární projekt pro `help_seeking.xlsx`
  a článek s DOI `10.1080/29974100.2025.2561692` pro data čtyř zemí. Obojí
  je uvedeno v kapitole a `data/README.md`. U `international.sav` nebyl
  dodán primární zdroj ani rok ukazatelů; využití je omezeno na nácvik
  metadat, nikoli současné faktografické závěry.
  Vyučující výslovně potvrdil veřejné sdílení `help_seeking.xlsx` se
  172 záznamy; pro data čtyř zemí schválil pouze uvedený výukový výřez.
- **Výřez čtyř zemí:** na výslovný pokyn vyučujícího vznikl nový soubor
  `four_countries_teaching.xlsx` pouze s 20 uzavřenými položkami a zemí.
  Neobsahuje identifikátory, IP, geolokaci, časové údaje, demografii ani
  otevřené odpovědi. Zachovává 1 084 řádků a všechny hodnoty i tři řádky
  metadat vybraných sloupců; není prezentován jako kompletní vzorek článku.
  Původní exporty zůstaly lokálně beze změny a jsou ignorované Gitem.
  Autorský generátor vytváří nový sešit z povoleného seznamu sloupců;
  nepublikuje skryté listy, vazby ani vlastnosti původního sešitu.
- **Textový import:** soubor `students.txt` se čte jako CSV podle obsahu,
  zachovává se ukázka `five`, explicitní kódy chybění a sjednocení názvů.
  Přidána ukázka zachování počátečních nul ID, desetinné čárky a rozdílu
  mezi plánovaným `NA` a `NA` z neúspěšného čtení. Vložený CSV text se
  předává přes `I()`. Jediné záměrné varování je jasně označené.
- **Kódování a cesty:** vysvětleny pracovní adresář, relativní cesty, raw URL,
  `download.file(mode = "wb")`, oddělovač, desetinný znak a znakové kódování.
  Hlavní vstupy se při renderu nepřepisují. Odvozené soubory patří do
  ignorované `data/clean/`, nikoli do původní místní `data/cleaned/`.
- **Nesoulad názvu finanční situace:** dodaný sešit i codebook používají
  `finantial_situation`, zatímco skript očekává `financial_situation`.
  Kapitola oba názvy sjednocuje v paměti a kontroluje soulad pomocí
  `setdiff()` v obou směrech. Původní XLSX se nemění. Typografické chyby
  v původních popiscích odpovědí (`Ohter`, `Accptable`) nenapodobuje;
  používá české pracovní popisky odpovídajících kategorií.
- **Chybění a faktory:** `-99` se při importu převádí na `NA`, žádný řádek
  se plošně nevyřazuje. Převody na faktor předchází četnosti. `across()`
  a význam `~` a `.x` jsou vysvětleny na společném kódování tří sloupců.
  Pořadí úrovní není ztotožněno s ekvidistancí ani automaticky s `ordered`.
- **Metadata:** rozšířen výklad `var_label()`, `set_variable_labels()`,
  `val_labels()`, `haven::labelled()`, `look_for()` a `generate_dictionary()`.
  Popisky proměnných se přebírají z codebooku bez duplicitního ručního
  přepisu; výchozí přísná kontrola názvů zůstává zapnutá. U `lifeexpt`
  je výslovně interpretován skutečný popisek školní délky vzdělávání.
- **Převod před analýzou:** `to_factor()` předvádí kategoriální reprezentaci,
  `remove_val_labels()` číselnou. Vektory s popisky nejsou vydávány za
  univerzální vstup modelů ani za důkaz intervalové úrovně měření.
  Je vysvětlen rozdíl od `as.factor()` a chování `unlabelled()`.
  Nepovinný příklad používá `na_values()` a `user_na_to_na()` a rozlišuje
  slovní popisek neodpovědi od skutečné definice chybění.
- **Neuspořádaný Excel:** zachován samostatný import názvů, popisků a dat,
  výslovné `col_names` chrání první odpověď. Kontrolní chybný `skip = 2`
  demonstruje 1 085 řádků a textový typ. Datum z Excelu je ukázáno na
  fiktivním vektoru, protože časové sloupce nejsou ve veřejném výřezu.
  Doplněna ztráta času při převodu na `Date` a závislost na datovém systému.
  `remove_empty()` a `remove_constant()` jsou vysvětleny jako volitelné
  nástroje; sloupce se neodstraňují bez posouzení jejich významu.
- **Ukládání:** RDS zachovává typy a metadata, CSV ne. Doplněn původní
  codebook a výslovné upozornění na odlišné kódování připraveného CSV
  (české kategorie faktorů, kódy číselných položek, chybění `NA`). U
  `load()` je vysvětlen návrat jmen a možné přepsání existujících objektů.
  Původní soubor `my_data.Rdata` se nenačítá ani nepublikuje.
- **Rozsah a styl:** nepoužitý `psych` a opakované načítání balíčků nejsou
  v lekci. Pipe `|>` odpovídá dosavadním kapitolám; analytický záměr
  přípravy zůstává stejný. Obráceně skórované položky se nyní neskórují,
  pouze se čte informace `reversed`. Česká odpovědní škála není vydávána
  za validovaný překlad nástroje.

### Ověření

`check-lesson-05.R` spouští každý prováděný blok a všechna řešení v čisté
relaci. Kontroluje konkrétní interpretace, záměrné varování parseru,
zachování čísel při doplnění popisků, shodu `across()` s jednotlivými
převody, počty chybění a metadata při uložení a načtení. Závěrečné řešení
spouští navíc v další čisté relaci. Je součástí `check-r.R`.
Kontrola výřezu porovnává přesný seznam povolených sloupců a při dostupném
místním originálu všechny hodnoty a popisky ponechaných sloupců.

Síťová kontrola `check-lesson-05-downloads.R` je oddělená od offline CI:
stahuje všechny čtyři pevné GitHub URL, porovnává soubory bajtově a spouští
obě nepovinné online ukázky z kapitoly. Kontrola HTML je rozšířena na pátou
lekci a skutečné klikání na odkazy ke stažení. Zároveň vyžaduje, aby
publikovaná datová složka obsahovala právě čtyři schválené soubory.

Prošel render celé knihy i projektová kontrola R včetně všech řešení.
Po závěrečné úpravě mobilní tabulky byla pátá lekce znovu vykreslena.
Kontrola HTML prošla pro všech pět kapitol; v páté ověřila devět zpočátku
skrytých a rozbalitelných řešení, skutečné kopírování všech 87 vykreslených
úseků kódu, 351 místních cílů odkazů a kliknutí na čtyři soubory ke stažení.
Všechny kapitoly mají při šířce 390 px šířku stránky 390 px, bez chyb
JavaScriptu. Široká tabulka ke stažení se na mobilu posouvá uvnitř svého
kontejneru. Nové tabulky, výstupy, řešení a mobilní zobrazení byly vizuálně
prohlédnuty. Síťová kontrola potvrdila bajtovou shodu všech čtyř veřejných
GitHub souborů s místními vstupy a spustila obě online ukázky z lekce.
Kontrola rozdílů nových zdrojů prošla. Veřejné nasazení knihy tato lokální
kontrola nepotvrzuje.

R 4.5.1 upozorňuje na tři balíčky sestavené pod R 4.5.3. Tato upozornění
zůstala viditelná, nezpůsobila selhání. Importní varování z ukázky tečky
místo čísla je záměrné a vyžadované testem.

Původní `week_05.R` obsahuje koncové mezery a `students.txt` neobvyklé
konce řádků. Kvůli zachování podkladů nebyly normalizovány; kontrola
rozdílů tyto původní soubory posuzuje odděleně od nového autorského kódu.
`.gitattributes` chrání přesný obsah textového vstupu. Nesouvisející
`tests/test_03.txt` a ostatní místní datasety nebyly upraveny ani přidány.

## Výběry, faktory, seznamy a výpis tabulek v kapitole 4, 4. 10. 2026

Další redakce kapitoly navazuje na místní uživatelské změny, které zůstávají zachovány. Původní `scripts/week_04.R` se nemění.

- **Indexování a pojmenování:** výklad označuje index jako další vektor a rozlišuje číselné pozice, logické podmínky a textová jména. U číselných indexů připouští zápis celých čísel typu `double`. `which()` má spustitelnou ukázku pozic 1 a 5 a výběru hodnot 10 a 8, včetně rozdílu oproti přímému logickému indexování a shody s `filter()` při vynechání neznámého výsledku podmínky. `purrr::set_names()` je samostatná spustitelná alternativa se stejným výsledkem jako `names()`.
- **Logické podmínky:** zachováno vysvětlení `FALSE & NA`, odstraněno jeho opakování a propojen vznik logického indexu s porovnáním původního vektoru. Výslovný srovnávací index má nyní sedm prvků místo šesti; druhý zápis tak již sám nevyužívá recyklaci. Oba výběry dávají stejné hodnoty včetně `NA`.
- **Faktory:** doplněno, proč obvykle popisujeme četnosti kategorií místo průměru interních kódů. Nepovinná poznámka odlišuje věcné pořadí kategorií od volby `ordered` a výchozího regresního kódování: běžný faktor používá treatment/dummy kontrasty, uspořádaný polynomické. Nejde o obecný zákaz uspořádaných faktorů; nastavení kontrastů lze změnit. Výchozí argument `ordered = FALSE` je vztažen k vytváření z textu, protože `factor()` může u již uspořádaného vstupu zachovat jeho třídu.
- **Pořadí a popisky:** dvě nové ukázky obracejí pořadí pomocí argumentu `levels`, případně společně s `labels`. Kontroluje se zachování odpovědí osob a změna interních kódů. Výklad upozorňuje, že přímé přiřazení do `levels()` přejmenovává úrovně a může zaměnit jejich význam. Převod číselných popisků nyní výslovně ukazuje mezikrok `as.character()`, jeho výstup a následné `as.integer()` i `as.double()`.
- **Seznamy a průměr:** přidáno přirovnání vytažení obsahu jedné položky přes `[[`/`$` a zachování seznamu přes `[`. Výběr nemaže položky z původního objektu; zachována je nepovinná poznámka k rekurzivnímu indexu. V řešení cvičení 7 je vysvětlen vstup pro `mean()`, automatický převod logických hodnot i nutnost výslovného převodu textových čísel. Funkce není popsána jako omezená pouze na číselné vektory, protože má také metody pro jiné třídy.
- **Tabulky a konzole:** `data.frame` je vysvětlen jako seznam sloupců se společným počtem řádků, u běžných vektorových sloupců tedy se stejnou délkou. Výklad připouští i složitější sloupce. U tibble přidána spustitelná ukázka `print(..., n = 20)` a vysvětlení rozdílu mezi omezením výpisu a výběrem dat.
- **Další opravy:** v interpretaci průměru věku identifikována osoba P03 místo chybného označení šesté osoby; příčina chybění není domýšlena. `filter()` vyřazuje řádky podle chybějícího výsledku podmínky, nikoli automaticky podle libovolného chybění. V poznámce k vnořenému seznamu opraven název položky `nazev`; opraven také pád ve spojení „kvůli chybějícímu věku“ a popis nově vzniklých řádků vyplněných `NA` v přehledu potíží.

Odborná kontrola vychází z oficiální dokumentace `which()`, `factor()`, `mean()`, kontrastů, `data.frame()` a výpisu tibble. Samostatné ověření v čistém R potvrdilo výchozí `contr.treatment`/`contr.poly` i to, že `mean()` číselné texty a seznam automaticky nerozbalí ani nepřevede. Nové porovnávací kontroly v `check-lesson-04.R` ověřují zachování hodnot po změně pořadí faktorů, převod popisků, shodu pojmenování a shodu výběru přes `which()` s `filter()`.

Ověření: prošel render celé knihy, samostatná kontrola kapitoly 4 i projektová kontrola R včetně všech vzorových řešení. HTML kontrola prošla pro všechny čtyři kapitoly. V kapitole 4 ověřila deset zpočátku skrytých a rozbalitelných řešení, skutečné kopírování všech 185 vykreslených úseků kódu, jeden načtený graf a 387 místních cílů odkazů. Mobilní šířka 390 px nepřetéká, bez chyb JavaScriptu. Nové příklady a pasáže byly vizuálně prohlédnuty ve vykresleném HTML. Kontrola rozdílů prošla. R 4.5.1 upozorňuje na některé balíčky sestavené pod R 4.5.3; kontroly však uspěly. Veřejné nasazení tato kontrola nepotvrzuje.

## Upřesnění typů a recyklace v kapitole 4, 4. 10. 2026

Na uživatelovu průběžnou redakci kapitoly navazují tato doplnění:

- V přehledu vektorů je „složitost“ vysvětlena jako obecnost typu a možnosti reprezentace hodnot, nikoli délka vektoru. `double` zahrnuje i desetinné hodnoty a má omezený rozsah i přesnost; chybění je možné u všech čtyř probíraných typů.
- Výklad `c()` používá přirovnání ke společnému jmenovateli, ale výslovně uvádí, že rozhodují vstupní typy podle hierarchie R, nikoli kontrola konkrétních hodnot.
- Za `as.integer()` přibyla ukázka `round()` s vysvětlením, že zaokrouhlený výsledek zůstává typu `double`, i krátká poznámka k zaokrouhlování přesné poloviny na sudé číslo.
- Pasáž o rlang vysvětluje závislost mezi balíčky a přidává kontrolu typu i délky argumentem `n`, včetně příkladů nesouhlasící délky a typu.
- Recyklace porovnává násobení jedinou tisícovkou s `c(1000, 1000, 1000)` a přičtení jediné desítky s `c(10, 10, 10)`; výsledky jsou shodné.
- V navazujícím textu je výslovně zachováno `NA` při logickém převodu a opravena formulace o desetinné čárce pro `as.numeric()`. Původní skript, data a analytické postupy se nemění. Dosavadní místní redakce kapitoly je zachována a zahrnuta do stejné změny; nesouvisející `tests/test_03.txt` zůstává mimo commit.

Chování bylo ověřeno proti oficiální dokumentaci R (`c()`, `round()`) a rlang, odkazované v kapitole, i spuštěním příkladů. Prošlo vykreslení celé knihy a po poslední textové korektuře nový render kapitoly 4. Projektová kontrola R prošla včetně všech bloků a řešení čtvrté kapitoly v čisté relaci. Kontrola HTML prošla pro všechny čtyři kapitoly; v kapitole 4 ověřila deset skrytých a rozbalitelných řešení, skutečné kopírování všech 172 vykreslených úseků kódu, načtení grafu a 358 místních cílů odkazů. Při šířce 390 px není vodorovné přetékání a nebyly zaznamenány chyby JavaScriptu. R 4.5.1 hlásilo upozornění na některé balíčky sestavené pod R 4.5.3; kontroly prošly. Veřejné nasazení nebylo ověřováno.

Nové pasáže o zaokrouhlování, kontrole typu a délky a recyklaci byly prohlédnuty také na snímcích vykresleného HTML; text, výstupy i tlačítka jsou čitelné.

## Čtvrtá kapitola: datové struktury, 3. 10. 2026

Podkladem je `scripts/week_04.R`, zachovaný beze změny (SHA-256 `da0d5aedaa65ff7e3a0925f0354cc4b6cc0d15af7f6d18a46ae18eb6ceee8ca6`). Nová `lekce_04.qmd` navazuje na základní vektory z první lekce, grafy z druhé a úpravy tabulek z třetí. Obsahuje devět průběžných cvičení a samostatně spustitelnou závěrečnou úlohu. Všechna řešení včetně výstupů a interpretací jsou ve sbalených blocích. Pokročilejší výjimky a alternativy jsou označeny jako nepovinné.

### Úpravy podkladu a jejich důvody

- **Příklady a uspořádání:** planetární tabulku, počasí a další izolované příklady nahrazují malé výslovně fiktivní psychologické údaje. Zachovány jsou výukové operace: typ a délka, převody, recyklace, pojmenování a výběr prvků, faktory, seznamy, tvorba a výběr tabulek i srovnání základního R s dplyr. Nejde o přepočet původních planetárních výsledků; jde o jiná didaktická data. Z původních obměn je vybrán jeden hlavní postup a smysluplné alternativy, nikoli všechny duplicitní ukázky.
- **Balíčky a predikáty:** podklad neobsahuje načtení potřebných balíčků. Lekce načítá tidyverse a odděluje instalaci od výpočtů. Pro základní kontrolu typu používá `is.*()` ze základního R a výslovně odlišuje funkce `rlang::is_*()`. Nevytváří dojem, že názvy s tečkou a podtržítkem jsou zaměnitelné nebo že všechny funkce rlang zpřístupní samotné `library(tidyverse)`. `set_names()` je označeno jako alternativa z purrr; hlavní výklad používá `names()`.
- **Typy a atributy:** čtyři nejčastější atomické typy nejsou prezentovány jako vyčerpávající seznam. Datová tabulka není popsána jako seznam výhradně atomických vektorů ani jako objekt s atributem `dim`; lekce rozlišuje sloupce, třídu, názvy, jména řádků a rozměry zjištěné pomocí `dim()`. Typ a třída jsou vysvětleny samostatně.
- **Převody a přesnost:** doplněny důsledky textu v `c()`, převod nenulových čísel na `TRUE`, ořezání desetinné části pomocí `as.integer()` a záměrně viditelné varování při neúspěšném číselném převodu. `near()` řeší numerickou toleranci, nikoli věcnou ekvivalenci měření. Konkrétní odchylky byly ověřeny místním R; text připouští odlišnost posledních číslic mezi prostředími.
- **Recyklace a chybění:** zachovány aritmetické ukázky a obě záměrná varování. Doplněno riziko tichého opakování i rozdíl mezi aritmetikou, `data.frame()` a tibble. Logické souhrny uvádějí počet dostupných údajů a jmenovatel. Výběr přes `[` výslovně ošetřuje `NA` a je porovnán s `filter()`; chybějící hodnoty nejsou imputovány.
- **Výběr `[[` a `$`:** upřesněno původní absolutní tvrzení, že `[[` vždy přijímá jediný index. Vektor indexů může u vnořených seznamů označovat rekurzivní cestu. Základní výklad používá jednu pozici nebo jméno a jasně rozlišuje seznam od jeho obsahu. Popsáno je také riziko částečné shody u `$` v základním R.
- **Faktory:** pořadí úrovní se nezaměňuje s přeskupením pozorování ani s třídou `ordered`. `levels` a `labels` mají odlišnou úlohu; interní kódy nevyjadřují automaticky vzdálenosti kategorií. Nové příklady ukazují tichý vznik `NA` při nesouladu kategorií i nebezpečí přímého `as.numeric(faktor)`.
- **Datové tabulky:** doplněny význam čárky, `drop = FALSE`, rozdíl `length()` a `nrow()` a zachování tibble při výběru jediného sloupce. Srovnání základního R a dplyr kontroluje hodnoty, pořadí osob a sloupce; záměrně nevyžaduje shodná automatická jména řádků. `subset()` zůstává jako nepovinná alternativa.
- **Náhodnost a závěrečný příklad:** náhodný `sample()` není potřeba pro vysvětlení logických souhrnů; nahrazen je malým průhledným příkladem s chyběním. Velká tibble z `runif()` má `set.seed(104)`. Závěrečná úloha předem definuje zahrnutí potvrzených dokončení se známým skórem a zachovává původní sloupce. Šest z osmi osob je zahrnuto, každá skupina má tři; průměry jsou 41/3 a 59/3 a podíl skórů alespoň 18 je 3/6. Výsledky nejsou interpretovány kauzálně.

Hlavní didaktické zdroje: R4DS 2e, kapitoly Logical vectors, Factors a A field guide to base R; přesné chování ověřeno proti oficiální dokumentaci R, tibble a rlang a spuštěním příkladů. Odkazy a označení vlastních obměn cvičení jsou přímo v lekci. Pro tuto kapitolu nejsou potřeba další balíčky nad rámec stávající instalace a CI.

### Ověření

`check-lesson-04.R` spouští všechny výpočetní bloky včetně řešení v čisté relaci, vyžaduje dvě označené chyby a tři označená varování a odmítá ostatní neočekávané chyby či varování. Výjimkou jsou doložená upozornění na verzi sestavení balíčků při jejich načtení, která zůstávají v protokolu. Samostatně kontroluje číselné interpretace, struktury, jmenovatele, výšky sloupců grafu a úplné závěrečné řešení v další čisté relaci. Je zapojen do `check-r.R`. Kontrola HTML byla rozšířena na čtvrtou kapitolu; zahrnuje i její tabulky, graf a řešení.

Úspěšně vykreslena celá kniha v R 4.5.1 a Quarto 1.9.38; po závěrečné jazykové úpravě odkazů znovu vykreslena čtvrtá kapitola. Prošel `check-r.R` pro celou učebnici včetně nové kapitoly a jejího samostatného závěrečného řešení. Všechny výpisy nové lekce byly prohlédnuty a graf zkontrolován i vizuálně. Tři upozornění na sestavení balíčků pod R 4.5.3 jsou vlastností místního prostředí, zůstala viditelná a nevedla k selhání. Instalace balíčků se v rámci kontrol nespouštěla.

Finální kontrola HTML prošla pro všechny čtyři lekce. V nové kapitole ověřila deset zpočátku skrytých a rozbalitelných řešení, skutečné kopírování všech 164 vykreslených úseků kódu, jeden načtený graf a 350 místních cílů odkazů. Zdroj obsahuje 60 R bloků; knitr je při prokládání příkazů a výstupů rozděluje na více kopírovatelných úseků. Počet bloků proto není počet odlišných postupů. Prošla navigace knihy, pravá osnova a mobilní šířka 390 px bez vodorovného přetékání; nebyly zaznamenány chyby JavaScriptu. Vizuálně zkontrolovány úvod, tabulkový výstup, graf, rozbalené závěrečné řešení a mobilní zobrazení. Ověřeny také cíle použitých odkazů do R4DS; chybně předpokládaná kotva v dokumentaci tibble byla nahrazena odkazem na existující stránku. Veřejné nasazení tato lokální kontrola neověřuje.

Kontrola rozdílů nehlásí potíže v nových ani upravených autorských souborech. U nově zařazeného původního `week_04.R` upozorňuje pouze na jeho již přítomné koncové mezery na 11 řádcích a prázdný řádek na konci souboru. Podklad nebyl kvůli formátování měněn; jeho shodný SHA-256 potvrzuje zachování dodané verze. Nesouvisející místní `tests/test_03.txt` nebyl upravován ani zahrnut do změny.

## Přejmenování při výběru a přesunu sloupců, 27. 9. 2026

V oddílu „Přejmenování a přesun“ lekce 3 byly doplněny dvě spustitelné ukázky zápisu `novy_nazev = stary_nazev` přímo v `relocate()` a `select()`. Výklad rozlišuje zachování všech sloupců při přesunu od ponechání vybraných sloupců a vysvětluje, kdy není potřeba samostatné `rename()`. Chování bylo ověřeno v oficiální dokumentaci obou funkcí. Původní příklad i analytické postupy zůstávají zachovány.

Úspěšně proběhlo vykreslení celé knihy a projektové kontroly R i HTML. Samostatně byla ověřena úplná shoda výsledku kombinace `rename()` a `relocate()` s jediným voláním `relocate()` a zachování hodnot při výběru s přejmenováním. Výpisy obou nových ukázek byly zkontrolovány. V lekci 3 prošlo kopírování všech 72 ukázek, rozbalování 11 řešení, načítání obrázků, místní odkazy a mobilní šířka 390 px bez přetékání; žádné chyby JavaScriptu. R upozornilo na balíčky sestavené pod R 4.5.3, kontroly v R 4.5.1 však prošly. Součástí změny je také zachovaná místní uživatelská úprava oddělovacích řádků tří tabulek. Veřejné nasazení nebylo ověřováno.

## Upřesnění lekce 3, 27. 9. 2026

Na žádost uživatele byly doplněny plné názvy letišť a přesnější označení newyorské metropolitní oblasti. Interaktivní ukázka používá `tibble::view()` dostupné po načtení tidyverse; text vysvětluje vztah k `View()`. Nový oddíl srovnává `%>%` z magrittr a nativní `|>` od R 4.1.0, na spustitelných příkladech ukazuje shodu běžného řetězce a rozdíl `.$dep_delay` oproti `_$dep_delay` (od R 4.3.0). Uživatelem dodaný `screenshots/pipe.png` doprovází nastavení klávesové zkratky. Chování bylo porovnáno s dokumentací R, magrittr a tibble; historii verzí potvrzuje také [srovnání pipe operátorů od Hadleyho Wickhama](https://tidyverse.org/blog/2023/04/base-vs-magrittr-pipe/).

Výklad nyní zdůvodňuje výsledek `NA` při porovnání `== NA`, podrobně rozepisuje řazení podle více sloupců včetně zachování vstupního pořadí při úplné shodě a vysvětluje četnosti, unikátní řádky i rozdíl řádků a sloupců. Zadání o dohnání zpoždění používá formulaci „mezi odletem a příletem“, která nepřipisuje změnu výhradně pobytu ve vzduchu. Jazykové úpravy zahrnují „cestu pasažéra“, „název funkce“, průměr bez jediné platné hodnoty a zrušení seskupení pro následné operace. Původní analytické postupy, data a výsledky se nemění; podkladový skript zůstává beze změn.

Úspěšně proběhl render celé knihy a projektové kontroly R i HTML. Všechny spustitelné bloky lekce 3 včetně řešení prošly v čisté relaci; samostatně byla ověřena shoda obou pipe zápisů, porovnání s `NA`, konstantní rok 2013 a stabilní řazení všech záznamů `flights`. Kontrola HTML u lekce 3 ověřila 11 sbalených a rozbalitelných řešení, skutečné kopírování všech 70 bloků, načtení tří obrázků, 329 místních cílů odkazů a šířku 390 px bez přetékání. Celá kniha prošla bez chyb JavaScriptu. Nový snímek byl vizuálně zkontrolován na desktopu i mobilu; jeho text je rovněž popsán v okolním výkladu. Varování o balíčcích sestavených pod jinou verzí R nebyla potlačena a kontroly neovlivnila. Interaktivní otevření `view()` v RStudiu se automaticky netestovalo; ověřena byla dokumentace a implementace funkce. Veřejné nasazení není součástí tohoto lokálního ověření.

## Aktuální uspořádání

`lekce_01.qmd` obsahuje základy R a RStudia, práci s projektem, skriptem, objekty, funkcemi, vektory a balíčky. `lekce_02.qmd` obsahuje základy ggplot2, `lekce_03.qmd` úpravy dat v dplyr a `lekce_04.qmd` vektory, faktory, seznamy a datové tabulky. Každá lekce samostatně připravuje všechny potřebné objekty a balíčky. Výstupy jsou `_book/quarto/lekce_01.html` až `_book/quarto/lekce_04.html`; pro čtení knihy není třeba instalovat R. Instalační a provozní postupy popisuje kořenový `README.md`.

Každá kapitola má vlastní spuštění kódu; instalační příkazy a interaktivní prohlížení dat či nápovědy mají `eval: false`. Všechna výpočetní řešení se při renderování spouštějí. Řešení jsou v HTML zpočátku sbalená. V první kapitole zůstává lokálně povolená demonstrační chyba ve jménu objektu. U prvního bodového grafu ve druhé kapitole je záměrně viditelné varování o dvou chybějících souřadnicích; další grafy stejných proměnných používají vysvětlené `na.rm = TRUE`. Neočekávaná varování se globálně nepotlačují.

Exporty druhé kapitoly vznikají v `output/figures/tucnaci.png` a `output/figures/tucnaci_samostatne.png`. Opakované spuštění aktualizuje pouze tyto odvozené soubory. Starší samostatné HTML mimo `_book/` není aktuálním výstupem knihy.

## Třetí kapitola: úpravy dat v dplyr, 26. 9. 2026

Podkladem je uživatelem dodaný `scripts/week_03.R`, uchovaný beze změny (SHA-256 `649b13a4f85c3cd19c4906a6317a2bc66dbd12dbfba339c2e7bc078ee2e75c98`). Kapitola navazuje na práci s objekty z první a na grafy z druhé lekce. Nové výpočetní postupy vysvětluje před použitím; úvodní souhrnná pipeline ze skriptu byla rozložena do jednotlivých kroků. Opakující se varianty byly sloučeny, interaktivní nápověda a instalace odděleny od běžného spuštění. Výklad doplňují průběžná cvičení, interpretace a samostatně spustitelná závěrečná úloha s ručně vytvořenými psychologickými daty. Pokročilejší výběr sloupců, `.by`, trvání seskupení a převod HHMM jsou nepovinné.

### Opravy podkladu a analytická rozhodnutí

- **Hraniční podmínka zpoždění:** slovnímu „alespoň hodinu“ odpovídá `dep_delay >= 60`, nikoli původní `> 60`. Při současném zmenšení zpoždění o více než 30 minut se počet změní z 1 819 na 1 844; přibude 25 záznamů s odletovým zpožděním přesně 60 minut. V celé lekci jsou rozlišeny ostré a neostré hranice.
- **Chybějící hodnoty:** `filter()` ponechá pouze `TRUE`. Průměry s `na.rm = TRUE` proto provázejí počty dostupných hodnot, které nejsou zaměňovány s `n()`. Z původních dat nic plošně neodstraňujeme ani neimputujeme. U grafu podle hodiny je po souhrnu výslovně vynechána skupina s nulovým počtem dostupných zpoždění (hodina 1, jediný záznam); její `NaN` není nulový průměr.
- **Čas odletu a nejčasnější lety:** `hour` a `time_hour` popisují plánovaný čas. Původní `filter(hour > 4) |> arrange(time_hour)` nevyhledává nejnižší skutečný čas odletu na hodinách. Nová úloha používá dostupné `dep_time`, odlišuje kalendářní pořadí a odlety po půlnoci. Převod HHMM zachovává původní sloupce a na 1 207 dostupných záznamech dokládá posun o 1 440 minut; nepředstavuje univerzální opravu všech časů a pásem.
- **Čárka v mutate():** komentář podkladu, že závěrečná čárka nutně způsobí chybu, neplatí pro zde ověřené dplyr 1.1.4; tato funkce ji přijímá. Výukový kód používá čitelný zápis bez nadbytečné čárky a neprezentuje neexistující chybu. Test ověřuje shodu obou forem. Skutečné demonstrační chyby (`filter(month = 1)` a řazení podle již odstraněného sloupce) mají lokální `error: true`; ostatní chyby zůstávají zakázány.
- **Výběr sloupců:** pasáž podkladu ptající se na `any_of()` ve skutečnosti volala `all_of()`. Nová ukázka má záměrně chybějící název a vysvětluje rozdíl. Pomocníci se řídí textem názvu, nikoli významem: `contains("arr")` zachytí i `carrier`. Přesný seznam a výběr `starts_with("dep_")`, `starts_with("arr_")` dávají na současných datech stejný výsledek, ale nejsou zárukou stejného výběru při změně struktury.
- **Jednotky a odvozené veličiny:** rychlost je jednotně v km/h s explicitním převodem mílí, kontrola nejrychlejších letů vyžaduje kladné dostupné `air_time`. Význam rozdílu `arr_delay - dep_delay` není vydáván za izolované zpoždění ve vzduchu. Přepočet rychlosti zachovává původní vzorec v km/h; varianta v mph byla sloučena s vysvětlením jednotek.
- **Skupiny a slice:** `group_by()` ponechává řádky v jednom objektu a samo je neřadí. Původní zadání s „destination“ bylo uvedeno do souladu s `group_by(origin)`: jde o letiště odletu. Vysvětleny jsou shody, `with_ties`, odlišné `na_rm`, první řádek versus minimum a rozdíl `mutate()`/`summarise()`. Náhodný výběr má seed a vysvětlení výběru jednoho záznamu za každý měsíc. Záporné `n` a opakované ekvivalentní varianty nejsou součástí základní lekce.
- **Graf po hodinách:** průměry se nejprve vypočítají do kontrolovatelné tabulky a pak kreslí pomocí `geom_line()` a `geom_point()`. Zachován je průměr dostupných odletových zpoždění, nikoli jen kladných. Osa x je plánovaná hodina, osa y lineární v minutách; chybný komentář podkladu o logaritmické ose nebyl převzat. Doplněno vysvětlení nestejných počtů a omezení kauzálních závěrů.
- **Psychologický příklad:** nová ručně vytvořená data jsou takto označena. Průměr změn používá dostupné dvojice týchž osob; jedna chybějící následná hodnota není imputována. Sloupcový graf je popisný a neprokazuje účinek programu. Tabulka, graf i interpretace patří celé do sbaleného řešení.

Přidání kapitoly zahrnuje navigaci knihy, úvod a dokumentaci. `nycflights13` bylo přidáno do samostatné instalace i do sestavení na GitHubu. Původní lekce ani rozpracované uživatelské změny se nepřenášejí do této tematické větve. Hlavním didaktickým zdrojem je R4DS, kapitola Data transformation; přesné chování funkcí bylo ověřeno v oficiální dokumentaci a místním R. Zdrojové odkazy jsou přímo v lekci.

### Ověření

`check-lesson-03.R`, volaný z `check-r.R` v samostatné čisté relaci, spouští všechny výpočetní bloky nové kapitoly včetně řešení, ověřuje dvě záměrné chyby, číselné interpretace, počty dostupných hodnot, převody jednotek, časové nesoulady, skupiny a shodu ekvivalentních zápisů s podkladem. Závěrečné psychologické řešení spouští ještě samostatně bez předchozích objektů kapitoly. Instalace a interaktivní prohlížeč dat či nápovědy se automaticky neprovádějí. HTML kontrola byla rozšířena na třetí kapitolu a generuje i její snímky a přehled obou grafů.

Finální verze prošla vykreslením celé knihy (úvod a tři lekce), kontrolou R a kontrolou HTML. Ověřeno v R 4.5.1, dplyr 1.1.4, nycflights13 1.0.2 a Quarto 1.9.38. R upozornilo na sestavení tibble, purrr a stringr pod R 4.5.3; tyto zprávy nejsou potlačené a načtení i výpočty proběhly úspěšně. Samostatný test potvrdil nezávislost závěrečného řešení na předchozím stavu relace.

Kontrola bílých znaků je čistá u vytvořeného výukového textu a upravených podpůrných souborů. Převzatý `week_03.R` obsahuje původní koncové mezery a prázdné řádky na konci souboru, které byly záměrně zachovány spolu s ostatním podkladem; úplný `git diff --check` je proto u tohoto jediného souboru hlásí.

HTML třetí kapitoly má 11 zpočátku sbalených řešení, 67 kopírovatelných bloků a dva grafy. Všechna řešení byla rozbalena a všechny bloky skutečně zkopírovány do schránky; ověřeno 322 místních cílů odkazů, pravá osnova a navigace. Celá kniha prošla bez chyb JavaScriptu a bez vodorovného přetékání při šířce 390 px (kapitola 1: 10 řešení / 47 bloků; kapitola 2: 13 řešení / 40 bloků). Oba nové grafy byly vizuálně porovnány s interpretací, prohlédnuty byly i snímky tabulky, rozbaleného řešení a mobilního rozložení. První pokus o HTML kontrolu se zastavil na neexistujícím cíli pomocného snímku tabulky; kontrola byla opravena na stabilní identifikátor oddílu a celý běh poté prošel. Ověření je místní; veřejné nasazení vyžaduje sloučení uživatelem a úspěšný publikační běh.

## Rozdělení kapitol a nová kapitola o grafech, 19. 9. 2026

Výklad od původního oddílu „První graf: od dat k otázce“ byl přesunut do druhé kapitoly. Závěrečná úloha byla rozdělena: fiktivní dotazníkové skóry zůstaly v první kapitole, samostatný graf tučňáků přešel do druhé. Obě řešení nyní používají explicitní `print()`, aby fungovalo zobrazení výsledků také při spuštění skriptu přes Source. Cíle, předpoklady, shrnutí, časté potíže a úvod knihy byly přizpůsobeny novému členění. Přesunuté grafy zachovávají původní štítky pro odkazy a kontrolu shody výsledků. Nové mezi-kapitolové odkazy používají stabilní identifikátory oddílů.

Novým podkladem je uživatelem dodaný `scripts/week_02.R`, zachovaný beze změny. Z jeho grafické části byly doplněny kratší zápisy, pipe operátor, četnosti a řazení kategorií, histogramy, hustoty, boxploty, podíly, panely a práce s exportem. Opakující se varianty jsou sloučeny do výkladu a cvičení. Legenda pro více trendových čar je nepovinná. Část `Data Transformation` s `flights` zůstává podkladem pro další kapitolu; nespadá do současného tématu. Pro budoucí zpracování: tvrzení skriptu, že tidyverse automaticky načte `nycflights13`, je nesprávné a bude nutné doplnit samostatné připojení datového balíčku.

### Opravy a didaktická rozhodnutí

- V první kapitole bylo „freewarový software“ nahrazeno přesnějším označením svobodného softwaru s otevřeným zdrojovým kódem podle R Project. Odstraněno bylo lokální potlačení všech varování při připojení balíčků; varování o sestavení balíčků v jiné verzi R zůstávají viditelná.
- V přesunutém výkladu byly opraveny překlepy a porušené věty u `aes()`, popisu Gentoo, `geom_smooth()` a mapování tvaru. Doplněny konkrétní interpretace bodů, skupinových křivek i přímek. Analytický postup ani vstupní hodnoty přesunutých grafů se nezměnily.
- V návaznosti na podklad rozlišujeme varování o chybějících hodnotách od chyby. Kontrola `NA` předchází jejich vynechávání. Počty druhů využívají všech 344 řádků; grafy hmotnosti nebo hmotnosti a ploutve využívají 342 dostupných měření. Žádná nová imputace ani plošné odstranění neúplných řádků nebyly provedeny.
- Histogramy mají pro srovnávání šířek explicitní `boundary = 0`. Tím je oproti výchozímu nastavení ve skriptu určeno umístění hranic, které může změnit četnosti konkrétních intervalů; původní hodnoty a celkový počet měření zůstávají stejné. Z mnoha variant ve skriptu zůstávají šířky 200, 20 a 2000 g, další možnost `bins` je vysvětlena stručně.
- Hustota je vysvětlena jako hustota, nikoli četnost nebo procento. Boxplot dostal vysvětlení kvartilů a vousů; podílové sloupce výslovně určují jmenovatel. Interpretace zohledňují provázanost druhu a ostrova a nevyvozují kauzální účinky.
- Nepovinné porovnání lineární a loess čáry používá pojmenované ruční škály a modrou/oranžovou paletu. Vazba názvu čáry na barvu je tak explicitní, nezávislá na pořadí kategorií; samotné odhady zůstávají stejné.
- Export vytváří cílovou složku a vždy uvádí `plot =`. Původní obecné spojení 72 dpi s vhodností pro prezentaci bylo nahrazeno vysvětlením fyzických rozměrů, pixelů a čitelnosti. `View()` a úplný výpis tabulky jsou ukázky pro interaktivní práci, nejsou spouštěny při renderu.
- Výklad a vlastní cvičení navazují na R4DS, kapitolu Data visualization; konkrétní funkce byly ověřeny v dokumentaci ggplot2, forcats a palmerpenguins. Závěrečné interpretační scénáře používají psychologické otázky a nepředstírají existenci naměřených dat.

### Osnova a ověření

Společná konfigurace výslovně nastavuje `toc-location: right`, český nadpis „Obsah kapitoly“, hloubku tři a počáteční rozbalení jedné úrovně. Hlavní oddíly jsou viditelné a pododdíly se rozvíjejí při čtení podobně jako v R4DS. Na úzké obrazovce standardní motiv pravý panel skrývá. Chování odpovídá [dokumentaci Quarto](https://quarto.org/docs/output-formats/html-basics.html#table-of-contents).

Kontroly byly rozšířeny na obě kapitoly. `check-r.R` ověřuje obě závěrečná řešení v samostatných čistých procesech, původní číselné příklady, shodu přesunutého grafu s `week_01.R`, nové četnosti, mediány, součty v histogramu, podíly, počet skupinových přímek a panelů. `check-html.cjs` odvozuje počet řešení ze zdroje místo pevného počtu, prochází všechny ukázky v obou kapitolách a ověřuje také pravou osnovu a cíle odkazů napříč knihou. Generuje snímky stránek a přehled všech grafů pro vizuální posouzení.

Úspěšně vykreslena celá kniha v R 4.5.1 a Quarto 1.9.38, včetně všech spustitelných řešení. Numerické a grafické kontroly prošly. R upozornilo na sestavení tibble, purrr a stringr pod R 4.5.3; nevedlo to k selhání. Automatická kontrola neotvírá interaktivní prohlížeč dat RStudia ani neprovádí instalace balíčků.

HTML kontrola ověřila v první kapitole 10 sbalených řešení, 47 kopírovatelných ukázek a 8 obrázků; ve druhé 13 řešení, 40 ukázek a 27 grafů. Všech 87 ukázek bylo skutečně zkopírováno do schránky, všechna řešení šla rozbalit včetně textu a obrázků. Ověřena navigace i místní odkazy, pravá osnova na desktopu, nulové chyby JavaScriptu a žádné vodorovné přetékání při šířce 390 px. Grafy byly vizuálně prohlédnuty a porovnány s interpretacemi, včetně českých popisků a legend.

## Historické záznamy

Následující záznamy popisují tehdejší podobu první lekce před tematickým rozdělením; jejich počty a umístění grafů nejsou popisem současného stavu.


## Kontrola

### Doplnění základní syntaxe 13. 9. 2026

Do lekce byly přidány spustitelné ukázky hashtagu uvnitř textové hodnoty, výpisu pomocí `print()` a samotného jména objektu, přiřazení v závorkách, přiřazování argumentů podle jména a pořadí a volání funkce přes `::`. Výklad rozlišuje automatický výpis při interaktivním spuštění od `source()` a připojení balíčku od načtení jeho jmenného prostoru. Příklad shodných jmen používá `dplyr::filter()` a `stats::filter()`. Analytické příklady a původní skript se neměnily.

Úspěšně dokončeno vykreslení `lekce_01.qmd`, včetně všech spustitelných řešení. Samostatně v čisté relaci R ověřeno, že `dplyr::n_distinct(c(1, 1, 2, 3))` vrátí `3` bez připojení `dplyr`, a že jej ani následně nepřipojí do vyhledávací cesty. Kontrola HTML ověřila všech 12 zpočátku sbalených řešení a jejich rozbalení, skutečné kopírování všech 62 bloků, trvale viditelný český popisek, 16 načtených obrázků, funkční vnitřní odkazy a nulové chyby JavaScriptu. Při šířce 390 px stránka nepřetéká. Quarto a samostatná kontrola R vyžadovaly spuštění mimo omezené prostředí agenta kvůli přístupu k AppData a uživatelské knihovně balíčků.

### Předchozí ověření

Po redakční úpravě pro samostudium jsou veškeré informace o převodu podkladu a technické přípravě ponechány pouze v této autorské dokumentaci. Výukový kód, zadání a řešení se při této úpravě nezměnily; studentský text vysvětluje postupy bez předpokladu přístupu k původnímu skriptu.

Ověřeno 12. 9. 2026 v R 4.5.1 a Quarto 1.9.38:

- Vykreslení všech výpočtů a řešení včetně očekávaných demonstračních chyb.
- Nezávislé spuštění závěrečného řešení v nové relaci `Rscript --vanilla`.
- Shoda souřadnic, barev, tvarů, velikostí bodů a modelové přímky i jejího intervalu s konečným grafem původního `week_01.R`.
- 11 rozbalovacích řešení, 52 tlačítek kopírování včetně bloků v řešeních, 15 načtených obrázků a grafů.
- Skutečné kopírování obsahu všech 52 bloků do schránky, český viditelný popisek, prázdný seznam chyb JavaScriptu a rozložení při šířce 390 px.

Záznamy a pomocné kontroly jsou ve `_verification/`. Během ověřování mělo prostředí agenta nastavenou linuxovou hodnotu `LC_ALL=C.UTF-8`, kterou Windows R nepřijalo. Pro kontrolní spuštění byla pouze v daném procesu nahrazena hodnotou `English_United States.utf8`; globální nastavení RStudia ani projektu se neměnilo. V běžné správně nastavené instalaci tato úprava není potřeba. Finální grafy byly zkontrolovány i vizuálně kvůli české diakritice.

Nové ověření pro prostředí Windows s instalacemi použitými při přípravě:

```powershell
$env:LC_ALL = 'English_United States.utf8'
& 'C:\Program Files\R\R-4.5.1\bin\Rscript.exe' --vanilla quarto/_verification/check-r.R
node quarto/_verification/check-html.cjs
```

Pomocná kontrola HTML používá Playwright a Chromium; instalaci nebo nastavení proměnných PLAYWRIGHT_MODULE a CHROME_PATH popisuje kořenový README.md. Tyto závislosti nejsou potřeba ke čtení ani k vykreslení lekce.

## Oprava pořadí publikačních kroků 19. 9. 2026

První běh na GitHubu selhal při kontrole existence `output/figures/tucnaci.png`: soubor vzniká v bloku `export-grafu` při vykreslení druhé kapitoly, ale kontrola R byla ve workflow zařazena před render. Lokální ověření tuto závislost neodhalilo, protože render a kontrola byly spuštěny souběžně. Workflow nyní nejprve vykreslí celou knihu a poté spustí kontroly R a HTML, v souladu s pořadím v kořenovém README. Kontroly ani podmínky publikování se neoslabují; obsah kapitol a výpočty zůstávají beze změny.

Oprava byla lokálně ověřena v nové pracovní kopii bez předchozích výstupů: postupně prošlo vykreslení celé knihy, kontrola R a kontrola HTML (23 řešení, 87 kopírovacích tlačítek, obě kapitoly bez mobilního přetékání). Veřejné nasazení vyžaduje sloučení opravy.

## Publikační postup 19. 9. 2026

Přidán `.github/workflows/publish.yml`: sestavení a existující kontroly R a HTML při pull requestu do `main`, publikování pouze z `main` po úspěšných kontrolách. Provozní návod je v kořenovém `README.md`. Obsah kapitol ani výpočty se neměnily.

V oddělené pracovní kopii z aktuálního `main` prošlo vykreslení celé knihy v Quarto 1.9.38, kontrola výpočtů v R 4.5.1 a kontrola HTML: 23 skrytých a rozbalitelných řešení, 87 ověřených kopírovacích tlačítek, 35 obrázků, vnitřní odkazy a obě kapitoly bez přetékání při šířce 390 px; žádné chyby JavaScriptu. Ověřena syntaxe YAML a rozdíly souborů. Prostředí Windows hlásilo varování o locale a balíčcích sestavených pod R 4.5.3; kontroly přesto úspěšně skončily.

Toto lokální ověření neověřuje instalaci závislostí na linuxovém runneru GitHubu ani veřejné nasazení. První část ověří běh pull requestu; nasazení a veřejnou cestu je nutné ověřit po zapnutí Pages a sloučení.

## Podklady a odborné úpravy při přípravě lekce

Podkladem je `scripts/week_01.R` a sedm dodaných snímků ve složce `screenshots`. Postupy byly při přípravě porovnány s oficiální dokumentací dne 12. 9. 2026. Příklad s tučňáky a jeho analytický záměr zůstaly zachovány. Následující poznámky dokumentují převod pro autora; studentům jsou příslušné principy vysvětleny přímo v jednotlivých oddílech.

- Označení odstraněných řádků v `geom_point()` jako „error“ bylo opraveno: jde o varování a graf vzniká. Záměrné chyby ve jménech objektů jsou odděleny a označeny.
- `seq(from = 1, to = 10, by = 2)` vrací lichá čísla do 9, nikoli všechna celá čísla do 10. Ukázky stylů jmen v podkladu byly samostatné názvy bez vytvoření objektů, a proto je nelze úspěšně spustit jako souvislý skript.
- Doporučení začínat jméno písmenem bylo odlišeno od úplných syntaktických pravidel R.
- Výchozí metoda `geom_smooth()` není vždy `loess`. Doplněno bylo vysvětlení globálního a lokálního mapování a omezení společné regresní přímky pro různé druhy.
- Konečný graf zachovává data, proměnné i lineární specifikaci podkladu. `na.rm = TRUE` pouze potlačuje již vysvětlená varování; nemění původní tabulku ani nedoplňuje chybějící hodnoty. Doplněny jsou české popisky a opakovatelný export.
- Tvrzení o reprodukovatelnosti byla upřesněna: samotné použití projektu nebo R ji nezaručuje. Preference motivu byla oddělena od odborných tvrzení a psaní speciálních znaků od zkratek RStudia.

Označená cvičení jsou vlastní zadání inspirovaná uvedenými oddíly R4DS, nikoli doslovné překlady; ostatní cvičení jsou vlastní procvičení lekce. Ve studentském textu zůstávají stručné odkazy na inspiraci a odborné zdroje.

## Převod na učebnici 18. 9. 2026

Projekt nyní používá Quarto Book s nečíslovaným úvodem a první kapitolou. Společná nastavení HTML jsou v kořenovém `_quarto.yml`; výstup vzniká v `_book/`. Zdroj kapitoly zůstává na původním místě, výukové příklady ani původní R skripty se při tomto převodu neměnily. Starší samostatné HTML není výstupem knihy a Git je ignoruje.

V novém adresáři úspěšně proběhlo vykreslení celé knihy a kontrola výpočtů v R 4.5.1 včetně samostatného závěrečného řešení a shody grafu s původním skriptem. R upozornilo, že balíčky tibble, purrr a stringr byly sestaveny pod R 4.5.3; kontroly přesto prošly.

Kontrola výsledného HTML potvrdila navigaci z úvodu do kapitoly, správné číslo kapitoly 1, 12 zpočátku skrytých a rozbalitelných řešení, skutečné kopírování všech 62 ukázek, 16 načtených obrázků, vnitřní odkazy a nulové chyby JavaScriptu. Při šířce 390 px stránka nepřetékala. Kontrola HTML nyní používá výstup `_book/` a umožňuje nastavit Playwright a prohlížeč proměnnými prostředí místo pevných osobních cest.

## Doplnění kapitoly 2 dne 20. 9. 2026

- V oddílu dokončeného grafu vysvětleno, že podporované vizuální vlastnosti závisejí na geomu: `shape` patří k bodům, zatímco čáry lze odlišovat například pomocí `linetype`. Mapování tvaru zůstává lokální v `geom_point()`.
- Při prvním výkladu pipe operátoru doplněna zkratka Ctrl + Shift + M (macOS Cmd + Shift + M) a nastavení RStudia pro vkládání `|>`.
- U četností přidány tabulka z `count(species)`, graf `geom_col()` s explicitním `y = n` a krátká interpretační úloha. Nový postup dává stejné četnosti 152, 68 a 124 jako původní `geom_bar()`.
- U histogramu vysvětleno výchozí `bins = 30`, které nepoužívá datově řízený výběr počtu intervalů. Výpočet šířky pro běžné nastavení byl ověřen v instalovaném ggplot2 4.0.0 i proti aktuálnímu zdrojovému kódu: rozsah 3600 g dělený 29 dává přibližně 124,14 g. Původní výukový histogram s šířkou 200 g se nezměnil.
- V obou příkladech panelů použit `facets = vars(...)`; starší zápis s formulí zůstává vysvětlen jako platná alternativa. Shoda rozdělení a pořadí panelů ověřena výpočtem.
- Před grafem s vlastní legendou přidán spustitelný příklad pevných barev bez legendy a komentář k jeho omezení. Lineární i loess odhady včetně intervalů zůstávají shodné; mění se pouze barvy a legenda.

Odborné zdroje jsou uvedeny přímo u doplnění: oficiální dokumentace ggplot2, jeho zdrojový soubor `R/bin.R` a dokumentace zkratek Posit. Nejde o změnu analytické metody ani vstupních dat.

Ověření: úspěšný render celé knihy; kontrola R v čisté relaci včetně samostatných závěrečných řešení a nových porovnání; kontrola HTML obou kapitol. Kapitola 2 obsahuje 14 zpočátku sbalených a funkčních řešení, 43 skutečně zkopírovaných ukázek a 29 načtených obrázků. Odkazy i mobilní šířka 390 px prošly, bez chyb JavaScriptu. Nový sloupcový graf a obě verze modelových čar byly prohlédnuty i vizuálně. R upozornilo na některé balíčky sestavené pod R 4.5.3 při běhu R 4.5.1; kontroly prošly. Render zahrnoval také již rozpracované místní redakční změny autora; ty zůstávají zachovány mimo commit tohoto doplnění.
