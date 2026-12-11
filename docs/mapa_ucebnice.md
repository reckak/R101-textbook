# Mapa učebnice R101

Mapa ukazuje, co která kapitola učí, s jakými daty pracuje, na co navazuje a kde se na ni odvolávají pozdější kapitoly. Slouží při zařazování nové kapitoly a při kontrole, zda je pojem nebo funkce už vysvětlena. Po přidání nebo podstatné úpravě kapitoly aktualizujte její oddíl, přehledovou tabulku a položky „Navazuje se na ni“ u dřívějších kapitol.

Jak mapu číst:

- **Osnova** vypisuje nadpisy druhé úrovně a pod nimi nadpisy třetí úrovně s jejich id; „(bez id)“ znamená, že nadpis ve zdroji vlastní id nemá. Nadpisy cvičení jsou uvedeny zvlášť v položce **Cvičení**.
- **Nově zavedené balíčky a funkce** uvádí balíčky, které se v knize poprvé instalují nebo načítají, a funkce, které kapitola vysvětluje jako nové. Funkce jen připomenuté z dřívějška uvedeny nejsou.
- **Navazuje se na ni** vychází z odkazů v pozdějších kapitolách (odkaz na soubor kapitoly nebo na id oddílu).
- Zavedené termíny shrnuje [terminologie](terminologie.md), provoz a kontroly [docs/provoz.md](provoz.md).

## Přehled

| Lekce | Téma | Data | Hlavní nové nástroje |
|:---|:---|:---|:---|
| Úvod | Jak s učebnicí pracovat, přehled kapitol | – | – |
| 01 | RStudio, projekt, skript, objekty, funkce, balíčky | Bez souboru; uměle vytvořené hodnoty | `<-`, `c()`, `mean()`, `sd()`, `seq()`, `install.packages()`, `library()`, `::` |
| 02 | Grafy v ggplot2 | `penguins` z balíčku palmerpenguins | `ggplot()`, `aes()`, geomy, `facet_wrap()`, `ggsave()`, pipe operátor |
| 03 | Úpravy dat v dplyr | `flights` z balíčku nycflights13; malé smyšlené tabulky | `filter()`, `arrange()`, `select()`, `mutate()`, `summarise()`, `group_by()`, `slice_*()` |
| 04 | Vektory, typy, faktory, seznamy, datové tabulky | Ručně vytvořené příklady | `typeof()`, `as.*()`, `[`, `[[`, `$`, `factor()`, `list()`, `data.frame()`, `as_tibble()` |
| 05 | Import CSV, Excelu a SPSS, popisky, uložení | Pět souborů v `data/raw` | readr, readxl, haven, janitor, labelled; `across()`, `if_else()` |
| 06 | Reverzní položky, reliabilita, skóry, bodový graf, tvar rozdělení | `data/clean/help_seeking_data.rds`, `data/clean/help_seeking_codebook.rds` | `psych::alpha()`, `rowwise()`, `c_across()`, `geom_jitter()`, `coord_cartesian()`, qqplotr |
| 07 | Kontrola dat a základní statistické testy | `data/raw/monitoring_teaching.sav` | rstatix, `tabyl()`, `pivot_longer()`, `case_when()`, ggh4x |
| 08 | Čtecí týden (bez nové látky) | – | – |
| 09 | Lineární regrese | `data/clean/vztahy_zavazek.rds` | `lm()`, broom, car, performance, betaDelta, betaSandwich, effectsize |
| 10 | Kurzy DataCamp: sloučení tabulek a změna struktury dat | – | Jen odkazy na kurzy (funkce `*_join()`, `pivot_longer()`, `pivot_wider()`) |
| 11 | Analýza rozptylu | `data/clean/cykliste.rds` | emmeans, `oneway.test()`, η² a ω² z effectsize, `car::durbinWatsonTest()`, sandwich, ggdist |
| 12 | Moderace v lineární regresi | `data/raw/Garcia_v5_2026.csv` | interactions (`johnson_neyman()`), betaselectr (`lm_betaselect()`), `emtrends()`, `sandwich::vcovHC()`, kontrasty jako číselné proměnné |
| 13 | Logistická regrese | `data/clean/zdravi_studentu.rds` | `glm(family = binomial)`, `plogis()`, `qlogis()`, `tidy(exponentiate = TRUE)`, yardstick (`roc_curve()`, `roc_auc()`), `pROC::ci.auc()`, `binom.test()`, `performance::binned_residuals()`, spline v `geom_smooth(method = "gam")` |

## Úvod (index.qmd)

- **Soubor a název:** `index.qmd`, nadpis „Úvod“ (nečíslovaný). Kniha se podle `_quarto.yml` jmenuje „R101: Praktický úvod do R“.
- **Obsah:** komu je učebnice určena (studenti psychologie se základy statistiky a metodologie, bez zkušenosti s programováním), jak pracovat s ukázkami kódu, s tlačítkem **Zkopírovat** a se sbalenými řešeními **Ukázat řešení**, a jednoodstavcový popis každé kapitoly s odkazem.
- **Osnova:**
  - Jak s učebnicí pracovat (bez id)
  - Kde začít (bez id)
- **Při změně kapitol:** odstavec o kapitole v oddíle „Kde začít“ je třeba doplnit nebo upravit spolu s `book.chapters` v `_quarto.yml`.

## Lekce 01: První kroky v R a RStudiu

- **Soubor, název, podtitul:** `quarto/lekce_01.qmd` · „První kroky v R a RStudiu“ · „Od uspořádaného projektu k samostatně spustitelnému skriptu“. Příprava prostředí, první příkazy, objekty, funkce a balíčky; referenční kapitola pro hloubku výkladu a podobu cvičení.
- **Data:** žádný datový soubor. Příklady s reakčními časy a dotazníkovými skóry jsou podle kapitoly „uměle vytvořené pro výuku“. Kapitola používá snímky RStudia ze složky `screenshots/`.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: tidyverse (`install.packages("tidyverse")`, `library(tidyverse)`); z dplyr jediná ukázka `dplyr::n_distinct()` k zápisu `::`.
  - Funkce: `getwd()`, `sqrt()`, `print()`, `c()`, `mean()`, `sd()`, `summary()`, `round()`, `seq()`, `help()` a `?`, `install.packages()`, `library()`. Zmíněny jsou `setwd()` (nedoporučeno do sdíleného skriptu) a `source()`.
  - Operátory a zápis: aritmetika včetně `^`, `%/%` a `%%`, přiřazení `<-`, přiřazení v kulatých závorkách s výpisem, komentář `#`, nadpis sekce končící `----`, `::`.
- **Osnova:**
  - Co se naučíte (bez id)
  - R počítá, RStudio pomáhá s prací (bez id)
    - Čtyři hlavní oblasti RStudia (bez id)
  - Nejdříve založte projekt — `sec-projekt`
    - Vytvoření a otevření projektu (bez id)
    - Složky, ve kterých se vyznáte (bez id)
  - Skript, čistá relace a pohodlné ovládání — `sec-skript`
    - Nový skript a první spuštění (bez id)
    - Začínejte s čistým pracovním prostředím (bez id)
    - Nastavte si vzhled (bez id)
    - Nápověda ke zkratkám a jejich úprava (bez id)
    - Jak psát speciální znaky na klávesnici — `specialni-znaky`
  - R jako kalkulačka: příkazy, objekty a funkce (bez id)
    - Základní výpočty (bez id)
    - Pojmenujte výsledek: přiřazení a objekty (bez id)
    - Komentáře vysvětlují záměr (bez id)
    - Nadpisy a podnadpisy tvoří osnovu skriptu — `nadpisy-skriptu`
    - Vektory: více hodnot v jednom objektu (bez id)
    - Argumenty a nápověda — `sec-argumenty`
  - Balíčky: instalace není totéž co načtení (připojení) — `sec-balicky`
  - Závěrečná úloha: samostatný skript — `sec-samostatny-skript`
  - Časté potíže a co zkontrolovat (bez id)
  - Co si odnést (bez id)
  - Doporučená četba (bez id)
- **Cvičení:** 8 číslovaných cvičení, 1 nečíslované procvičení a závěrečná úloha (10 sbalených řešení).
  1. Kam se podíváte? Orientace v panelech RStudia; Environment není složka se soubory.
  2. Připravte si místo pro práci: projekt `r101` a jeho složky; samotný `.Rproj` k přenosu nestačí.
  3. Soubor, nebo paměť? Uložení skriptu, vypnutí `.RData`, restart R.
  4. Průměr tří skórů: závorky a pořadí operací.
  - Procvičení: vytvořte vlastní osnovu (nadpisy sekcí ve skriptu).
  5. Najděte nesoulad ve jménu: velká a malá písmena ve jménu objektu.
  6. Převod celého vektoru: milisekundy na sekundy, původní objekt se nemění.
  7. Pět časů měření: `seq()` s pojmenovanými argumenty.
  8. Co spustit zítra? Rozdíl mezi `install.packages()` a `library()`.
  - Závěrečná úloha: samostatný skript s pěti fiktivními skóry, průměrem a směrodatnou odchylkou, spustitelný po restartu R.
- **Předpokládá:** nainstalované R a RStudio Desktop a základní orientaci v souborech a složkách; žádnou zkušenost s programováním.
- **Navazuje se na ni:**
  - L02: `sec-projekt`, `sec-skript`, `sec-argumenty`, `sec-balicky`.
  - L03: `sec-skript`, `sec-argumenty`, `sec-balicky`.
  - L04: odkaz na kapitolu a `sec-balicky`.
  - L05: `sec-projekt`.
  - L06, L07, L09, L11, L12, L13: `sec-balicky` (instalace, zápis `::`, maskování).
- **Odkládá na později / nepokrývá:** správu verzí a závislostí („budeme řešit později“), podrobnou práci s tabulkami a většinu speciálních znaků z tabulky klávesnice („příslušné postupy vysvětlíme při použití“).

## Lekce 02: Základy tvorby grafů v ggplot2

- **Soubor, název, podtitul:** `quarto/lekce_02.qmd` · „Základy tvorby grafů v ggplot2“ · „Od výzkumné otázky k čitelnému grafu“. Sestavení grafu z dat, mapování a vrstev, volba grafu podle typu proměnných, interpretace a uložení obrázku.
- **Data:** tabulka `penguins` z balíčku palmerpenguins (344 řádků, 8 proměnných, měření z let 2007–2009); podle kapitoly „skutečná biologická data, nikoli smyšlená“. Souhrnné procvičení pracuje s výukovými scénáři bez dat. Graf se ukládá do `output/figures/tucnaci.png`.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: palmerpenguins, ggthemes; z tidyverse ggplot2, forcats a dplyr; `scales::label_percent()`.
  - Prohlížení dat: `glimpse()`, `view()`, `print(n = Inf)`, `is.na()`, `sum()`, výběr sloupce pomocí `$`, první krátké použití `filter()` a `count()`.
  - Grafy: `ggplot()`, `aes()`, `labs()`, `geom_point()`, `geom_smooth()` (loess, `method = "lm"`, `formula = y ~ x`), `geom_bar()`, `geom_col()`, `geom_histogram()` (`binwidth`, `boundary`, `bins`), `geom_density()`, `geom_boxplot()`, `facet_wrap()` s `vars()`, `scale_color_colorblind()`, `scale_fill_colorblind()`, `scale_y_continuous()`, `scale_color_manual()`, `scale_fill_manual()`, argumenty `na.rm`, `alpha`, `position = "fill"`.
  - Faktory v grafu: `fct_infreq()`, `fct_rev()`.
  - Export: `dir.create()`, `ggsave()`.
  - Operátory: pipe operátor `|>`, `+` pro vrstvy, `|` v podmínce, `~` v rovnici modelu.
- **Osnova:**
  - Co se naučíte — `sec-grafy-cile`
    - Připravte skript a balíčky — `sec-grafy-priprava`
  - První graf: od dat k otázce (bez id)
    - Co je v datech `penguins` — `sec-penguins`
  - Sestavujeme bodový graf — `sec-bodovy-graf`
    - Druh tučňáka vyjádřený barvou (bez id)
  - Vrstvy a trendové křivky — `sec-vrstvy`
    - Dokončený graf a opatrná interpretace — `sec-graf-objekt`
  - Kratší zápis a pipe operátor — `sec-grafy-pipe`
  - Rozdělení jedné proměnné — `sec-rozdeleni`
    - Kategorie: sloupcový graf četností — `sec-cetnosti`
    - Číselná proměnná: histogram — `sec-histogram`
    - Křivka hustoty — `sec-hustota`
  - Vztahy mezi proměnnými — `sec-vztahy`
    - Hmotnost podle druhu: boxplot — `sec-boxplot`
    - Hustoty podle skupin: barva, výplň a průhlednost (bez id)
    - Dvě kategoriální proměnné: počty a podíly — `sec-podily`
  - Více proměnných: rozdělení do panelů — `sec-panely`
  - Nepovinně: legenda pro dvě trendové čáry — `sec-legenda-modelu`
  - Uložení grafu do souboru — `sec-export-grafu`
  - Závěrečná úloha: malá analýza od začátku (bez id)
  - Souhrnné procvičení: otázka určuje graf — `sec-volba-grafu`
  - Časté potíže při tvorbě grafů — `sec-grafy-potize`
  - Co si odnést — `sec-grafy-shrnuti`
  - Doporučená četba — `sec-grafy-zdroje`
- **Cvičení:** 10 číslovaných cvičení, 2 nečíslovaná procvičení, závěrečná úloha a souhrnné procvičení (14 sbalených řešení).
  1. Vyměňte proměnnou na ose: délka zobáku místo ploutve; souvislost není příčinnost.
  2. Mapování, nebo pevné nastavení? `size` mimo `aes()`, `shape` uvnitř; proč je přímka jedna.
  3. Předání dat: přepis grafu s `|>`.
  - Procvičení: co se počítá? `geom_bar()` oproti `geom_col()` (nadpis čtvrté úrovně v oddíle `sec-cetnosti`).
  4. Který ostrov je nejvíce zastoupen? Sloupcový graf s `fct_infreq()`.
  5. Co udělá šířka intervalu? Histogramy s `binwidth = 20` a `2000`.
  6. Čtení osy hustoty: hustota není procento.
  7. Vodorovný boxplot: prohození os.
  8. Průhlednost a počet pozorování: `alpha` a plocha hustoty.
  9. Vyberte vhodný základ pro srovnání: počty, nebo podíly uvnitř skupin.
  10. Panely podle druhu: `facet_wrap()` místo barvy.
  - Procvičení: pevná barva, nebo označení v legendě? (v nepovinném oddíle).
  - Závěrečná úloha: skript `scripts/02_samostatne.R` s bodovým grafem bez regresní přímky a jeho uložením.
  - Souhrnné procvičení: návrh grafu pro čtyři psychologické scénáře.
- **Předpokládá:** L01: `sec-projekt`, `sec-skript`, `sec-argumenty`, `sec-balicky`.
- **Navazuje se na ni:**
  - L01, L03 a L04: `sec-grafy-cile` (v L01 odkaz dopředu).
  - L06: odkaz na kapitolu, `sec-vrstvy`, `sec-bodovy-graf`, `sec-hustota`, `sec-legenda-modelu`.
  - L07: odkaz na kapitolu, `sec-boxplot`, `sec-panely`, `sec-legenda-modelu`, `sec-bodovy-graf`, `sec-podily`, `sec-vrstvy`.
  - L09: `sec-panely`.
  - L13: `sec-vrstvy` (křivka loess), `sec-legenda-modelu`.
- **Odkládá na později / nepokrývá:** podrobnou regresní analýzu („není cílem kapitoly“; přímka slouží jako názorná součást grafu a předpoklady modelu se neověřují), technické odlišnosti tibble a cílené úpravy tabulek (ohlášeny jako další krok).

## Lekce 03: Úpravy dat v dplyr

- **Soubor, název, podtitul:** `quarto/lekce_03.qmd` · „Úpravy dat v dplyr“ · „Od jednotlivých záznamů k přehledným souhrnům“. Výběr a řazení řádků, výběr sloupců, nové proměnné, souhrny podle skupin a příprava souhrnné tabulky pro graf.
- **Data:** tabulka `flights` z balíčku nycflights13 (336 776 řádků, 19 sloupců; skutečné záznamy vnitrostátních letů z letišť EWR, JFK a LGA v roce 2013), v jednom cvičení také `airlines`. Malé pomocné tabulky (`mereni` a další) a data závěrečné úlohy jsou „ručně vytvořená pouze pro výuku“.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: nycflights13; pipe operátor `%>%` z magrittr jako starší varianta vedle `|>`.
  - Řádky: `filter()` (soustavně), operátory `==`, `!=`, `>`, `>=`, `<`, `<=`, `&`, `|`, `!`, `%in%`, `between()`, `arrange()`, `desc()`, `distinct()`, `count()` s `sort = TRUE`, `head()`, `nrow()`.
  - Sloupce: `select()`, `starts_with()`, `ends_with()`, `contains()`, `rename()`, `relocate()`, `names()`, `mutate()`.
  - Souhrny: `summarise()` (i `summarize()`), `n()`, `group_by()`, `ungroup()`, argument `.groups`, `na.rm = TRUE`.
  - Výběr uvnitř skupin: `slice_head()`, `slice_tail()`, `slice_min()`, `slice_max()`, `slice_sample()`, `set.seed()`.
  - Další: `tibble()`, zápis `1:5`, `geom_line()`.
  - Nepovinné oddíly: `all_of()`, `any_of()`, `where()`, argument `.by`, `group_vars()`, převod časů HHMM pomocí `%/%` a `%%`.
- **Osnova:**
  - Co se naučíte — `sec-upravy-cile`
    - Připravte si skript a data — `sec-upravy-priprava`
  - Nejdříve porozumějte tabulce — `sec-upravy-data`
  - Jak navazují kroky za sebou — `sec-upravy-pipe`
    - Dva pipe operátory a nastavení RStudia (bez id)
  - Výběr řádků pomocí `filter()` — `sec-upravy-filter`
    - Dvě chyby, které vypadají nenápadně (bez id)
    - Chybějící hodnota není `FALSE` — `sec-upravy-na`
  - Řazení, různé hodnoty a četnosti — `sec-upravy-radky`
    - `arrange()`: mění pořadí, ne počet řádků (bez id)
    - `distinct()` a `count()`: seznam možností, nebo jejich četnosti? (bez id)
  - Výběr a uspořádání sloupců — `sec-upravy-sloupce`
    - Přejmenování a přesun (bez id)
  - Nové proměnné pomocí `mutate()` — `sec-upravy-mutate`
  - Souhrny celé tabulky a jednotlivých skupin — `sec-upravy-souhrny`
    - `summarise()` mění, co představuje jeden řádek (bez id)
    - `group_by()` určí, pro které skupiny počítáme — `sec-upravy-mesicni`
    - Více proměnných a rozdíl mezi `mutate()` a `summarise()` — `sec-upravy-skupiny`
  - Výběr řádků uvnitř skupin — `sec-upravy-slice`
  - Od souhrnné tabulky ke grafu — `sec-upravy-graf`
  - Závěrečná úloha: změna skóru ve dvou skupinách — `sec-upravy-samostatne`
  - Nepovinně: další možnosti výběru sloupců — `sec-upravy-vyber-navic`
  - Nepovinně: trvání seskupení a `.by` — `sec-upravy-by`
  - Nepovinně: proč nelze odečítat časy HHMM — `sec-upravy-cas`
  - Časté potíže — `sec-upravy-potize`
  - Co si odnést — `sec-upravy-shrnuti`
  - Zdroje a další procvičení — `sec-upravy-zdroje`
- **Cvičení:** 10 číslovaných cvičení a závěrečná úloha (11 sbalených řešení).
  1. Lety do Houstonu: `filter()` s `%in%` a `>=`; co se stane s chybějícím zpožděním.
  2. Část zpoždění se podařilo dohnat: kombinace podmínek a sestupné řazení.
  3. Jsou zastoupené všechny dny? Počet různých kombinací roku, měsíce a dne.
  4. Proč chybí sloupec? Pořadí kroků `select()` a `arrange()`.
  5. Které lety mají nejvyšší vypočtenou rychlost? Řazení podle nové proměnné; neobvyklá hodnota není důvod k vyřazení.
  6. Průměr za letiště: skupinový souhrn, `n()` oproti počtu dostupných hodnot.
  7. Co bude představovat řádek? `mutate()`, nebo `summarise()`.
  8. Shoda na nejvyšší hodnotě: `slice_max()` a `with_ties`.
  9. Který dopravce má nejvyšší průměr? Souhrn podle dopravce a meze jeho interpretace.
  10. Co znamená „nejdříve“? Čas na hodinách oproti `time_hour` (v nepovinném oddíle `sec-upravy-cas`).
  - Závěrečná úloha: skript `scripts/03_samostatne.R` se změnou skóru osmi smyšlených účastníků ve dvou skupinách.
- **Předpokládá:** L01: `sec-skript`, `sec-argumenty`, vektory a `sec-balicky`; pipe operátor z L02 kapitola krátce připomíná; v závěru navazuje na grafy (`sec-grafy-cile`).
- **Navazuje se na ni:**
  - L04: `sec-upravy-filter`, `sec-upravy-na`, `sec-upravy-pipe`, `sec-upravy-sloupce`, `sec-upravy-souhrny`.
  - L05: odkaz na kapitolu, `sec-upravy-sloupce`.
  - L06: odkaz na kapitolu, `sec-upravy-mutate`, `sec-upravy-slice`, `sec-upravy-sloupce`, `sec-upravy-souhrny`.
  - L07: odkaz na kapitolu, `sec-upravy-by`, `sec-upravy-filter`, `sec-upravy-na`.
  - L08, L09 a L10: odkaz na kapitolu, `sec-upravy-filter`, `sec-upravy-mutate`, `sec-upravy-by`.
  - L11: `sec-upravy-by`.
  - Na oddíl `sec-upravy-by`, v kapitole označený jako nepovinný, se odvolávají všechny lekce 7 až 11.
- **Odkládá na později / nepokrývá:** import vlastních souborů a spojování několika tabulek („zatím nepotřebujeme“).

## Lekce 04: Vektory, faktory, seznamy a datové tabulky

- **Soubor, název, podtitul:** `quarto/lekce_04.qmd` · „Vektory, faktory, seznamy a datové tabulky“ · „Jak jsou data v R uspořádána a co z toho plyne pro jejich zpracování“. Datové struktury R, typy a jejich převody, výběr částí objektů v základním R a srovnání s dplyr.
- **Data:** žádný soubor; všechny objekty vznikají v lekci. Psychologické údaje jsou podle kapitoly „ručně vytvořené výukové příklady, nikoli data ze skutečného výzkumu“; závěrečná úloha pracuje s osmi „fiktivními“ účastníky.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: žádný nově načítaný (jen tidyverse); zmíněny rlang (`rlang::is_logical()`, `rlang::is_double()`) a purrr (`purrr::set_names()`).
  - Typy: `typeof()`, `length()`, `as.numeric()`, `as.integer()`, `as.character()`, `as.logical()`, `is.logical()`, `is.integer()`, `is.double()`, `is.character()`, `is.numeric()`, `near()`.
  - Výběr: `[`, `[[`, `$`, záporné a logické indexy, `which()`, `names()`, `attributes()`.
  - Faktory: `factor()` s argumenty `levels`, `labels` a `ordered`, `levels()`, `class()`, `is.ordered()`.
  - Seznamy a tabulky: `list()`, `str()`, `data.frame()`, `dim()`, `ncol()`, zápis `tabulka[radky, sloupce]`, `drop = FALSE`, `as_tibble()`; nepovinně `subset()` a `runif()`.
- **Osnova:**
  - Co se naučíte — `sec-struktury-cile`
    - Příprava — `sec-struktury-priprava`
  - Vektor: hodnoty jednoho typu — `sec-struktury-vektory`
    - Logické, číselné a textové hodnoty (bez id)
    - Proč si dvě vypočtená čísla nemusejí být přesně rovna — `sec-struktury-presnost`
  - Převod a kontrola typů — `sec-struktury-prevody`
    - Výslovný převod: funkce `as.*()` (bez id)
    - Automatický převod: společný typ a logické souhrny (bez id)
    - Jak se na typ zeptat přímo (bez id)
  - Výpočty po prvcích a recyklace — `sec-struktury-recyklace`
  - Výběr prvků vektoru — `sec-struktury-vyber`
    - Výběr podle pozice (jiného číselného vektoru) (bez id)
    - Výběr podle podmínky (logického vektoru) (bez id)
    - Jména prvků (bez id)
  - Faktory: kategorie a jejich úrovně — `sec-struktury-faktory`
    - Vnitřní typ není totéž co třída (bez id)
    - Číselné kódy a slovní popisky (bez id)
    - Změna pořadí úrovní — `sec-struktury-faktory-poradi`
    - Faktor v tabulce četností a grafu (bez id)
    - Nepovinně: když faktor obsahuje číselné popisky — `sec-struktury-faktor-cisla`
  - Seznamy: různé objekty pohromadě — `sec-struktury-seznamy`
    - `[` zachová seznam, `[[` vytáhne obsah, `$` použije jméno (bez id)
    - Přidání položky a vnořené seznamy (bez id)
  - Datová tabulka: sloupce propojené po řádcích — `sec-struktury-tabulky`
    - Řádky a sloupce v hranatých závorkách — `sec-struktury-tabulky-vyber`
    - Podmínka pro výběr řádků a srovnání s dplyr (bez id)
    - Nepovinně: funkce `subset()` (bez id)
  - Tibble: datová tabulka používaná v tidyverse — `sec-struktury-tibble`
    - Nepovinně: zkrácený výpis velké tabulky (bez id)
  - Závěrečná úloha: připravte údaje k souhrnu — `sec-struktury-samostatne`
  - Časté potíže — `sec-struktury-potize`
  - Co si odnést — `sec-struktury-shrnuti`
  - Zdroje a další procvičení — `sec-struktury-zdroje`
- **Cvičení:** 9 číslovaných cvičení a závěrečná úloha (10 sbalených řešení).
  1. Tři různé vektory: typy a délky číselného, logického a textového vektoru.
  2. Další odmocnina: `==` oproti `near()`.
  3. Čísla, nebo text? Převod textových čísel pomocí `as.numeric()`.
  4. Varování při výpočtu: recyklace u `1:10 + 1:4`.
  5. Vyberte dostupné reakční časy: výběr podmínkou, jménem a pomocí `[[`.
  6. Pořadí kategorií: faktor s vlastním pořadím úrovní.
  7. Výsledky jednoho účastníka: seznam, `[` oproti `[[`.
  8. Dvě cesty ke stejné tabulce: výběr v základním R a v dplyr.
  9. Vektor, nebo tabulka? Výběr sloupce z `data.frame` a z tibble.
  - Závěrečná úloha: převod typů, faktor a souhrn podle skupin u osmi fiktivních účastníků.
- **Předpokládá:** L01 (objekty, funkce, skript), `sec-grafy-cile`, `sec-upravy-filter`, `sec-upravy-sloupce` a `sec-upravy-pipe`.
- **Navazuje se na ni:**
  - L05: odkaz na kapitolu, `sec-struktury-faktory`, `sec-struktury-seznamy`.
  - L06: `sec-struktury-recyklace`.
  - L07: odkaz na kapitolu, `sec-struktury-faktory`, `sec-struktury-recyklace`.
  - L08: odkaz na kapitolu, `sec-struktury-faktory`.
  - L09: odkaz na kapitolu, `sec-struktury-faktory`, `sec-struktury-recyklace`.
  - L12: `sec-struktury-faktory`.
  - L11: odkaz na kapitolu, `sec-struktury-faktory` (indikátorové proměnné), `sec-struktury-presnost` (`near()`).
  - L13: `sec-struktury-prevody` (součet a průměr logických hodnot), `sec-struktury-vyber` (výběr prvku hranatými závorkami).
- **Odkládá na později / nepokrývá:** podrobný výklad kontrastů („patří až k regresi“) a další atomické typy, například komplexní čísla.

## Lekce 05: Import dat a jejich základní příprava

- **Soubor, název, podtitul:** `quarto/lekce_05.qmd` · „Import dat a jejich základní příprava“ · „Od souboru k přehledné tabulce s popisky a zkontrolovanými hodnotami“. Načtení textových souborů, Excelu a SPSS, kontrola typů a kódů chybění, popisky a datový slovník, uložení připravených dat.
- **Data:** pět souborů ke stažení do `data/raw`:
  - `data/raw/students.txt`: malý výukový příklad z R4DS (Data import).
  - `data/raw/international.sav`: kurzový soubor s údaji o zemích, jen k nácviku importu.
  - `data/raw/help_seeking.xlsx`: data malého studentského seminárního projektu o ochotě vyhledat psychologickou pomoc a emoční otevřenosti (listy `data` a `codebook`); podle kapitoly „výzkumná data, nikoli simulace“.
  - `data/raw/four_countries_teaching.xlsx`: výukový výřez dat k článku Marmolejo-Ramos a kol. (2025) s víceřádkovou hlavičkou.
  - `data/raw/ceske_odpovedi.csv`: šest fiktivních odpovědí v kódování Windows-1250.
  - Další malé ukázky vznikají přímo v kódu a jsou označeny jako fiktivní. Kapitola ukládá výstupy do `data/clean` (například `help_seeking_prepared.rds`). Soubory lze načíst i z URL.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: readxl, haven, janitor, labelled; z tidyverse readr a stringr (`str_c()`).
  - Cesty a stahování: `file.exists()`, `download.file()`.
  - Textové soubory (readr): `read_csv()`, `read_csv2()`, `read_tsv()`, `read_delim()`, argumenty `na`, `col_types`, `locale`, funkce `cols()` a `col_*()`, `problems()`, `guess_encoding()`, `I()`.
  - Názvy a hodnoty: `clean_names()`, `if_else()`, `pull()`, `setdiff()`, `across()`, `table()`.
  - SPSS a popisky: `read_sav()`, `var_label()`, `val_labels()`, `to_factor()`, `haven::as_factor()`, `set_variable_labels()`, `haven::labelled()`, `look_for()`, `generate_dictionary()`, `remove_val_labels()`; nepovinně `haven::labelled_spss()`, `na_values()`, `user_na_to_na()`.
  - Excel: `excel_sheets()`, `read_excel()` s argumenty `sheet`, `range`, `skip`, `col_names`; nepovinně `remove_empty()`, `remove_constant()`, `excel_numeric_to_date()`.
  - Ukládání: `write_rds()`, `read_rds()`, `write_csv()`; nepovinně `save()` a `load()`; kontrola shody `identical()` a `all.equal()`.
- **Osnova:**
  - Co se naučíte — `sec-import-cile`
  - Příprava projektu a stažení dat — `sec-import-priprava`
    - Soubory k této lekci — `sec-import-data`
    - Balíčky a kontrola cest (bez id)
    - Alternativa: přímé načtení z URL (bez id)
  - Textové soubory: nejprve správně přečíst — `sec-import-csv`
    - Oddělovač a desetinný znak (bez id)
    - Chybějící hodnoty a názvy sloupců — `sec-import-csv-upravy`
  - Typy sloupců a problémy při importu — `sec-import-typy`
    - Varování má být podnětem ke kontrole (bez id)
    - Když se špatně načte čeština — `sec-import-kodovani`
  - SPSS a význam popisků — `sec-import-spss`
    - Popisek proměnné není popisek hodnoty — `sec-import-labels`
  - Excel: data a datový slovník — `sec-import-excel`
    - Sjednocení názvů v datech i slovníku (bez id)
  - Základní příprava dotazníkových proměnných — `sec-import-priprava-promennych`
    - Kategorie převádíme podle známého kódování (bez id)
    - Stejná úprava více sloupců pomocí `across()` — `sec-import-across`
  - Popisky a datový slovník s `labelled` — `sec-import-labelled`
    - Přiřazení popisku proměnné (bez id)
    - Přiřazení popisků hodnot (bez id)
    - Převzetí popisků ze slovníku (bez id)
    - Vyhledávání v datech (bez id)
    - Příprava pro konkrétní analýzu — `sec-import-analyza`
    - Nepovinně: zvláštní kódy chybění v SPSS (bez id)
  - Excel s víceřádkovou hlavičkou — `sec-import-excel-hlavicka`
    - Názvy, popisky a hodnoty načteme odděleně (bez id)
    - Nepovinně: prázdné sloupce a data z Excelu — `sec-import-excel-navic`
  - Uložení připravených dat — `sec-import-ulozeni`
    - RDS: jeden objekt včetně metadat (bez id)
    - CSV: přenosná tabulka s menším množstvím informací (bez id)
    - Nepovinně: více objektů přes `save()` a `load()` (bez id)
  - Závěrečná úloha: od Excelu k doložené tabulce — `sec-import-samostatne`
  - Časté potíže — `sec-import-potize`
  - Co si odnést — `sec-import-shrnuti`
  - Zdroje a další procvičení — `sec-import-zdroje`
- **Cvičení:** 8 číslovaných cvičení a závěrečná úloha (9 sbalených řešení).
  1. Soubor a objekt: soubor na disku není objekt v paměti; kontrola cesty.
  2. Kontrola po opravě: chybějící údaje a četnosti v tabulce `students`.
  3. Český textový export: středník, desetinná čárka, tečka jako chybějící hodnota, ID s počátečními nulami.
  4. Co nám říká popisek? `var_label()` a kdy sloupec s popisky nepřevádět na faktor.
  5. Neodpověď a neplatný kód: četnosti a kódy mimo datový slovník.
  6. Popisek, který přežije přejmenování: popisek proměnné a `rename()`.
  7. Proč nestačí přidat popisek? Popisek hodnoty není definice chybění.
  8. O jeden řádek vedle: `skip` a `col_names` u víceřádkové hlavičky.
  - Závěrečná úloha: z `help_seeking.xlsx` připravit a uložit malou tabulku s popisky.
- **Předpokládá:** `sec-projekt`; `select()`, `rename()`, `mutate()` a `count()` z L03; vektory, faktory a seznamy z L04.
- **Navazuje se na ni:**
  - L06: odkaz na kapitolu (stejná data), `sec-import-across`, `sec-import-excel`, `sec-import-labelled`, `sec-import-ulozeni`.
  - L07: odkaz na kapitolu, `sec-import-spss`, `sec-import-labelled`.
  - L09: odkaz na kapitolu, `sec-import-ulozeni`, `sec-import-labels`, `sec-import-across`.
  - L12: `sec-import-csv` (`read_csv2()`).
  - L13: `sec-import-across`.
- **Odkládá na později / nepokrývá:** obrácení reverzních položek a výpočet celkového skóru („další transformace, kterým se budeme věnovat později“).

## Lekce 06: Práce se skóry dotazníkových škál

- **Soubor, název, podtitul:** `quarto/lekce_06.qmd` · „Práce se skóry dotazníkových škál“ · „Od reverzních položek přes reliabilitu k bodovému grafu a rozdělení skórů“. Obrácení reverzních položek, Cronbachovo alfa, průměrné skóry s pravidlem pro chybějící odpovědi, bodový graf dvou skórů a posouzení tvaru rozdělení.
- **Data:** `data/clean/help_seeking_data.rds` (172 osob, 34 sloupců: demografické údaje, položky `help_01` až `help_10` s odpověďmi 1–4 a `emo_01` až `emo_17` s odpověďmi 1–6) a `data/clean/help_seeking_codebook.rds` (datový slovník). Tytéž odpovědi jako v `help_seeking.xlsx` z L05, už připravené (kód `-99` je `NA`, faktory, popisky hodnot; kategorie a popisky anglicky). Podle kapitoly nejde o simulaci ani o reprezentativní vzorek. Soubory lze načíst i z URL.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: psych, qqplotr.
  - Položky a reliabilita: `psych::alpha()`, `str_pad()`, obrácení pomocí `across()` se vzorcem „maximum plus minimum minus odpověď“.
  - Skóry: `rowwise()`, `c_across()`, `drop_na()`; v řešení závěrečné úlohy `min()`, `max()` a `median()`.
  - Grafy: `geom_jitter()` a `position_jitter()`, `theme_classic()`, `theme_set()`, `theme()`, `scale_x_continuous()` s `limits`, `coord_cartesian()`, `after_stat()`, `stat_function()` s `dnorm()`, `geom_qq()`, `geom_qq_line()`, z qqplotr `stat_qq_band()`, `stat_qq_line()`, `stat_qq_point()` a `geom_qq_band()`; zmíněna `scale()`.
- **Osnova:**
  - Co se naučíte — `sec-skory-cile`
  - Příprava projektu a dat — `sec-skory-priprava`
    - Soubory k této lekci — `sec-skory-data`
    - Balíčky a načtení dat (bez id)
    - Alternativa: načtení dat z URL — `sec-skory-url`
  - Reverzní položky — `sec-skory-reverzni`
    - Proč některé položky obracíme (bez id)
    - Cronbachovo alfa jako první kontrola (bez id)
    - Které položky jsou reverzní: datový slovník (bez id)
    - Jak obrátit odpovědi na škále 1–4 (bez id)
    - Vektor s názvy položek (bez id)
    - Stejný výpočet pro všechny reverzní položky (bez id)
    - Co se při obrácení stane s popisky — `sec-skory-popisky`
  - Reliabilita po obrácení položek — `sec-skory-alfa`
  - Celkový skór pro každou osobu — `sec-skory-skor`
    - Průměr položek místo součtu (bez id)
    - Průměr uvnitř řádku: tři časté chyby (bez id)
    - Výpočet po řádcích pomocí `rowwise()` (bez id)
    - Kolik chybějících odpovědí připustíme? (bez id)
    - Společný výchozí bod pro další oddíly — `sec-skory-vychozi`
  - Vztah dvou skórů v grafu — `sec-skory-graf`
    - Bodový graf a chybějící hodnoty (bez id)
    - Překrývající se body a rozptýlení (jitter) (bez id)
    - Vzhled grafu: motiv (bez id)
    - Trendová křivka a přímka (bez id)
    - Dokončený graf: popisky a osy (bez id)
    - Přiblížení grafu: `coord_cartesian()`, nebo `limits`? — `sec-skory-priblizeni`
  - Tvar rozdělení skórů — `sec-skory-rozdeleni`
    - Histogram se standardizovanými hodnotami (bez id)
    - Q-Q graf (bez id)
    - Q-Q graf s pásmem spolehlivosti — `sec-skory-qqplotr`
  - Závěrečná úloha: věk a postoj k odborné pomoci — `sec-skory-samostatne`
  - Časté potíže — `sec-skory-potize`
  - Co si odnést — `sec-skory-shrnuti`
  - Zdroje a další procvičení — `sec-skory-zdroje`
- **Cvičení:** 6 číslovaných cvičení a závěrečná úloha (7 sbalených řešení).
  1. Obrácení na jiné škále: vzorec pro škály 0–4 a 1–7 a kontrola pomocí `count()`.
  2. Reliabilita škály emoční otevřenosti: reverzní položky `emo_` podle slovníku a alfa.
  3. Přísnější pravidlo: skór jen při nejvýše jedné chybějící odpovědi.
  4. Skór emoční otevřenosti: `tot_emo` a počet chybějících odpovědí.
  5. Kdy jitter škodí? Příliš velký náhodný posun bodů.
  6. Rozdělení postoje k pomoci: histogram z-skóru a Q-Q graf se simultánním pásem.
  - Závěrečná úloha: skór `tot_help`, alfa a vztah postoje k pomoci s věkem v nové relaci R.
- **Předpokládá:** L02 (zejména `sec-vrstvy`), `mutate()`, `summarise()`, `count()` a `group_by()` z L03, data, popisky hodnot a `across()` z L05 (`sec-import-across`); ze statistiky průměr, směrodatnou odchylku, normální rozdělení a interval spolehlivosti.
- **Navazuje se na ni:**
  - L07: odkaz na kapitolu, `sec-skory-skor`, `sec-skory-graf`, `sec-skory-qqplotr`, `sec-skory-reverzni`, `sec-skory-alfa`, `sec-skory-url`.
  - L08: odkaz na kapitolu, `sec-skory-graf`, `sec-skory-rozdeleni`.
  - L09: odkaz na kapitolu, `sec-skory-graf`, `sec-skory-rozdeleni`, `sec-skory-qqplotr`, `sec-skory-alfa`, `sec-skory-url`.
  - L13: `sec-skory-skor` (`drop_na()`), `sec-skory-rozdeleni` (`stat_function()`).

## Lekce 07: Základní statistické testy

- **Soubor, název, podtitul:** `quarto/lekce_07.qmd` · „Základní statistické testy“ · „Levenův test, *t*-test, velikost účinku, korelace a χ² test na datech o rodičovském monitoringu“. Jedna souvislá analýza od kontroly dat po závěr: liší se rodičovský monitoring mezi chlapci a dívkami a nezkresluje rozdíl věk?
- **Data:** `data/raw/monitoring_teaching.sav` (768 dospívajících, 13 sloupců: identifikátor, pohlaví, kohorta, věk a položky `c01_99` až `c09_99` s odpověďmi 1–4). Podle kapitoly skutečná, nesimulovaná data ze dvou věkových kohort z roku 1999 z longitudinálního projektu Cesty do dospělosti (FSS MU); pro výuku jen výřez proměnných. Soubor lze načíst i z URL.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: rstatix, ggh4x; fitdistrplus se jen instaluje (potřebuje jej ggh4x).
  - Kontrola a příprava: `tabyl()` s `adorn_totals()`, `adorn_percentages()`, `adorn_pct_formatting()` a `adorn_ns()`, `pivot_longer()`, `cor()`, `case_when()`, `scales::percent()`.
  - Popis rozdělení: `psych::skew()`, `psych::kurtosi()`, `stat_theodensity()` z ggh4x, `stat_summary()`, `facet_grid()`.
  - Testy (rstatix): `shapiro_test()`, `levene_test()`, `t_test()`, `cohens_d()`, `cor_test()`, `chisq_test()`, `expected_freq()`; ze základního R `cor.test()` a `chisq.test()` (nad tabulkou z `table()`), zmíněny `t.test()`, `shapiro.test()` a `fisher.test()`.
- **Osnova:**
  - Co se naučíte — `sec-testy-cile`
  - Příprava projektu a dat — `sec-testy-priprava`
    - Soubor k této lekci — `sec-testy-data`
    - Balíčky a načtení dat (bez id)
    - Alternativa: načtení dat z URL — `sec-testy-url`
  - Kontrola kategoriálních proměnných — `sec-testy-kategorie`
    - Četnosti a nečekaná hodnota (bez id)
    - Oprava chybné hodnoty: kdy a jak (bez id)
    - Převod na faktory s českými názvy kategorií (bez id)
  - Kontrola věku — `sec-testy-vek`
  - Skór rodičovského monitoringu — `sec-testy-skor`
    - Kontrola položek (bez id)
    - Výpočet skóru a pravidlo pro chybějící odpovědi (bez id)
    - Rozdělení skóru (bez id)
  - Chlapci a dívky: popis rozdílu — `sec-testy-popis-skupin`
  - Předpoklady *t*-testu — `sec-testy-predpoklady`
    - Shapirův–Wilkův test normality — `sec-testy-shapiro`
    - Levenův test shody rozptylů — `sec-testy-levene`
  - *t*-test pro dva nezávislé výběry — `sec-testy-ttest`
  - Velikost účinku: Cohenovo *d* — `sec-testy-cohen`
    - Zápis výsledku (bez id)
  - Korelace věku a monitoringu — `sec-testy-korelace`
    - Test Pearsonovy korelace — `sec-testy-pearson`
  - Může být rozdíl mezi pohlavími zkreslen věkem? — `sec-testy-zkresleni`
    - Kontingenční tabulka — `sec-testy-tabulka`
    - χ² test nezávislosti — `sec-testy-chi`
    - Graf podílů — `sec-testy-graf-podilu`
    - Vlastní kategorie podle věku: `case_when()` — `sec-testy-case-when`
  - Rozdíl mezi pohlavími uvnitř kohort — `sec-testy-uvnitr`
  - Závěr analýzy — `sec-testy-zaver`
  - Závěrečná úloha: kohorty u chlapců a u dívek — `sec-testy-samostatne`
  - Rozhodnutí a jejich důvody — `sec-testy-rozhodnuti`
  - Časté potíže — `sec-testy-potize`
  - Co si odnést — `sec-testy-shrnuti`
  - Zdroje a další procvičení — `sec-testy-zdroje`
- **Cvičení:** 7 číslovaných cvičení a závěrečná úloha (8 sbalených řešení).
  1. Složení kohort podle pohlaví: procenta uvnitř kohorty s `.by`.
  2. Skór sečtením a vydělením: ruční výpočet oproti `rowwise()` a chybějící odpovědi.
  3. Porovnání kohort: popis, boxplot, Levenův test, Welchův *t*-test a Cohenovo *d*.
  4. Korelace uvnitř kohort: `cor()` s `.by` a `cor_test()` po `group_by()`.
  5. Hranice bez mezer: úprava podmínek v `case_when()`.
  6. Histogramy ve čtyřech skupinách: `facet_grid()`.
  7. Q-Q grafy ve čtyřech skupinách se simultánním pásem.
  - Závěrečná úloha: rozdíl mezi kohortami zvlášť u chlapců a u dívek v nové relaci R.
- **Předpokládá:** `sec-boxplot`, `sec-panely` a `sec-legenda-modelu` (L02); `count()`, `summarise()` a `.by` (`sec-upravy-by`, L03); `sec-struktury-faktory` (L04); `sec-import-spss` (L05); `sec-skory-skor`, Cronbachovo alfa a `sec-skory-qqplotr` (L06). Ze statistiky průměr, směrodatnou odchylku, normální rozdělení a interval spolehlivosti; principy testování hypotéz kapitola připomíná u prvního testu.
- **Navazuje se na ni:**
  - L08: odkaz na kapitolu, `sec-testy-levene`, `sec-testy-shapiro`, `sec-testy-pearson`.
  - L09: odkaz na kapitolu, `sec-testy-skor`, `sec-testy-pearson`, `sec-testy-levene` (rovnice modelu), `sec-testy-shapiro`, `sec-testy-ttest`, `sec-testy-cohen`, `sec-testy-kategorie`.
  - L10: odkaz na kapitolu, `sec-testy-skor` (`pivot_longer()`).
  - L11: odkaz na kapitolu, `sec-testy-ttest`, `sec-testy-levene`, `sec-testy-skor`, `sec-testy-shapiro`.
  - L12: `sec-testy-case-when`, `sec-testy-levene`.
  - L13: odkaz na kapitolu, `sec-testy-skor` (`pivot_longer()`), `sec-testy-tabulka` (`tabyl()`), `sec-testy-chi`.
- **Odkládá na později / nepokrývá:** smíšený (víceúrovňový) lineární model pro závislost pozorování uvnitř tříd a škol („nad rámec této lekce“).

## Lekce 08: Čtecí týden

- **Soubor a název:** `quarto/lekce_08.qmd` · „Čtecí týden“ (bez podtitulu). Bez nové látky, kódu, dat a cvičení.
- **Osnova:**
  - V tomto týdnu není nová lekce — `sec-cteni-tyden`
  - Doporučené opakování — `sec-cteni-opakovani`
- **Doporučuje zopakovat před regresí:** `sec-upravy-filter`, `sec-upravy-mutate`, `sec-upravy-by` (L03); `sec-struktury-faktory` (L04); `sec-skory-graf`, `sec-skory-rozdeleni` (L06); `sec-testy-levene`, `sec-testy-shapiro`, `sec-testy-pearson` (L07).
- **Navazuje se na ni:** jen odkaz z `index.qmd`.

## Lekce 09: Lineární regrese

- **Soubor, název, podtitul:** `quarto/lekce_09.qmd` · „Lineární regrese“ · „Regresní model, interpretace koeficientů, předpoklady a diagnostika na datech o závazku v partnerském vztahu“. Jedna souvislá regresní analýza: souvisí závazek se spokojeností, investicemi a kvalitou alternativ při zohlednění délky vztahu?
- **Data:** `data/clean/vztahy_zavazek.rds` (124 mladých dospělých v partnerském vztahu, 12 sloupců; skóry spokojenosti, alternativ, investic a závazku na škále 0–6, délka vztahu v měsících). Data pocházejí z bakalářské práce Lucie Mikulíkové (2008); podle kapitoly jsou „některé hodnoty pro didaktické účely upraveny“ a jde o výřez proměnných. Soubor lze načíst i z URL.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: broom (načítá se), car, performance, see, betaDelta, betaSandwich, effectsize (volají se s předponou `::`).
  - Popis a korelace: `geom_vline()`, `everything()` v `pivot_longer()`, `cor_mat()`, `cor_mark_significant()`, `cor_get_pval()`.
  - Model: `lm()`, `summary()` modelu, `tidy()`, `glance()`, `confint()`, `anova()` pro vnořené modely, `betaDelta::BetaDelta()`, `effectsize::r2_semipartial()`.
  - Diagnostika: `plot()` modelu s argumentem `which`, `augment()`, `car::residualPlots()`, `car::crPlots()`, `car::avPlots()`, `car::vif()`, `performance::check_model()`, `dfbetas()`; zmíněny `car::ncvTest()` a `car::durbinWatsonTest()`.
  - Nejistota a predikce: `car::Boot()`, `betaSandwich::BetaHC()`, `augment()` s argumenty `newdata` a `interval = "confidence"` nebo `"prediction"` (interval spolehlivosti a predikční interval), `predict()` s `newdata` (jen nepovinný oddíl `sec-regrese-ocistene`), `bind_cols()`, `bind_rows()`, `geom_abline()`, `coord_equal()`, `geom_ribbon()`, `str_detect()`.
- **Osnova:**
  - Co se naučíte — `sec-regrese-cile`
  - Příprava projektu a dat — `sec-regrese-priprava`
    - Soubor k této lekci — `sec-regrese-data`
    - Balíčky a načtení dat — `sec-regrese-balicky`
    - Alternativa: načtení dat z URL — `sec-regrese-url`
  - Kontext výzkumu — `sec-regrese-kontext`
    - Investiční model závazku — `sec-regrese-investicni-model`
    - Vzorek, metody a design — `sec-regrese-vzorek`
  - Délka vztahu a výběr osob do analýzy — `sec-regrese-filtr`
    - Proměnná `filtr` — `sec-regrese-promenna-filtr`
  - Popisné statistiky a kontrola dat — `sec-regrese-popis`
    - Závislá a nezávislé proměnné — `sec-regrese-promenne`
    - Popisné statistiky všech pěti proměnných — `sec-regrese-deskriptivy`
    - Kontrola rozsahu škál — `sec-regrese-rozsah`
    - Rozdělení proměnných v grafu — `sec-regrese-histogramy`
  - Korelace mezi proměnnými — `sec-regrese-korelace`
  - Připomenutí: lineární regresní model — `sec-regrese-principy`
    - Jednoduchá regrese — `sec-regrese-jednoducha-princip`
    - Vícenásobná regrese — `sec-regrese-vicenasobna-princip`
    - Jak dobře model vysvětluje data — `sec-regrese-r2-princip`
  - Model 1: závazek a investice — `sec-regrese-model1`
    - Odhad modelu pomocí `lm()` — `sec-regrese-lm`
    - Jak číst výstup `summary()` — `sec-regrese-summary`
    - Výsledky jako tabulka: `tidy()` a `glance()` — `sec-regrese-broom`
    - Model v grafu — `sec-regrese-model1-graf`
  - Model 2: všechny složky investičního modelu — `sec-regrese-model2`
    - Přidání prediktorů — `sec-regrese-model2-odhad`
    - Proč se směrnice investic změnila — `sec-regrese-zmena-koeficientu`
    - Přírůstek vysvětleného rozptylu — `sec-regrese-prirustek`
    - Standardizované koeficienty — `sec-regrese-beta`
    - Semiparciální *R*²: jedinečný podíl každého prediktoru — `sec-regrese-sr2`
  - Délka vztahu v letech — `sec-regrese-roky`
  - Předpoklady lineární regrese — `sec-regrese-predpoklady`
  - Diagnostické grafy — `sec-regrese-diagnostika`
    - Rezidua a predikované hodnoty — `sec-regrese-rvf`
    - Q-Q graf reziduí — `sec-regrese-qq`
    - Rozptyl reziduí: *Scale-Location* — `sec-regrese-scale-location`
    - Odlehlá a vlivná pozorování — `sec-regrese-vlivne`
    - Rezidua podle jednotlivých prediktorů — `sec-regrese-car-rezidua`
    - Multikolinearita — `sec-regrese-vif`
    - Souhrnná kontrola: `check_model()` — `sec-regrese-check-model`
  - Jak přesně model předpovídá — `sec-regrese-presnost`
  - Bootstrap: ověření intervalů spolehlivosti — `sec-regrese-bootstrap`
    - Robustní intervaly standardizovaných koeficientů — `sec-regrese-beta-hc`
  - Analýza citlivosti — `sec-regrese-citlivost`
  - Intervaly spolehlivosti a predikční intervaly — `sec-regrese-intervaly`
    - Nepovinně: naměřené hodnoty očištěné od ostatních prediktorů — `sec-regrese-ocistene`
  - Nepovinně: vliv jednotlivých osob na koeficienty — `sec-regrese-dfbetas`
  - Zápis výsledků a závěr — `sec-regrese-zaver`
  - Závěrečná úloha: model zvlášť pro muže a ženy — `sec-regrese-samostatne`
  - Rozhodnutí a jejich důvody — `sec-regrese-rozhodnuti`
  - Časté potíže — `sec-regrese-potize`
  - Co si odnést — `sec-regrese-shrnuti`
  - Zdroje a další procvičení — `sec-regrese-zdroje`
- **Cvičení:** 8 číslovaných cvičení a závěrečná úloha (9 sbalených řešení).
  1. Přísnější hranice: výběr vztahů trvajících alespoň rok.
  2. Osoby s nízkou spokojeností: neobvyklá hodnota není chybná hodnota.
  3. Intervaly spolehlivosti korelací se závazkem: `cor_test()` s argumenty `vars` a `vars2`.
  4. Spokojenost jako jediný prediktor: jednoduchý model a jeho interpretace.
  5. Nejprve kontrolní proměnná: hierarchické srovnání modelů funkcí `anova()`.
  6. Smysluplná konstanta: centrování prediktorů.
  7. Proč má osoba 33 vysokou leverage: hodnoty prediktorů a Cookova vzdálenost.
  8. Jiný seed a méně opakování: stabilita bootstrapových intervalů.
  - Závěrečná úloha: stejný model zvlášť pro muže a ženy v nové relaci R; nepovinné rozšíření testuje rozdíl směrnic interakcí.
- **Předpokládá:** `sec-upravy-filter`, `sec-upravy-mutate`, `sec-upravy-by` (L03); `sec-struktury-faktory` (L04); `sec-import-ulozeni` (L05); `sec-skory-graf`, `sec-skory-rozdeleni` (L06); zápis s vlnovkou, *p*-hodnoty, intervaly spolehlivosti, `sec-testy-skor` a `sec-testy-pearson` (L07). Ze statistiky průměr, směrodatnou odchylku, korelaci a princip testování hypotéz. Opakování před lekcí doporučuje L08.
- **Navazuje se na ni:**
  - L11: odkaz na kapitolu, `sec-regrese-lm`, `sec-regrese-prirustek`, `sec-regrese-predpoklady`, `sec-regrese-diagnostika`, `sec-regrese-beta-hc`, `sec-regrese-balicky`, `sec-regrese-url`, `sec-regrese-r2-princip`, `sec-regrese-sr2`, `sec-regrese-rvf`, `sec-regrese-qq`, `sec-regrese-vlivne`, `sec-regrese-citlivost`.
  - L12: odkaz na kapitolu, `sec-regrese-lm`, `sec-regrese-broom`, `sec-regrese-prirustek`, `sec-regrese-roky` (centrování), `sec-regrese-diagnostika`, `sec-regrese-vlivne`, `sec-regrese-citlivost`, `sec-regrese-predpoklady`, `sec-regrese-intervaly`, `sec-regrese-beta-hc`, `sec-regrese-bootstrap`, `sec-regrese-vif`, `sec-regrese-balicky`, `sec-regrese-url`.
  - L13: odkaz na kapitolu, `sec-regrese-lm`, `sec-regrese-summary`, `sec-regrese-broom`, `sec-regrese-intervaly`, `sec-regrese-prirustek`, `sec-regrese-zmena-koeficientu`, `sec-regrese-diagnostika`, `sec-regrese-rvf`, `sec-regrese-vif`, `sec-regrese-vlivne`, `sec-regrese-citlivost`, `sec-regrese-balicky`, `sec-regrese-url`.
- **Odkládá na později / nepokrývá:** formální srovnání dvou závislých korelací („zde neprovádíme“); Durbinův–Watsonův test jen zmiňuje, protože pořadí řádků nemá věcný význam; interakci uvádí pouze v nepovinném rozšíření závěrečné úlohy.

## Lekce 10: Sloučení a změna struktury dat

- **Soubor a název:** `quarto/lekce_10.qmd` · „Sloučení a změna struktury dat“ (bez podtitulu). Bez vlastního výkladu, kódu, dat a cvičení; odkazuje na dva kurzy DataCamp v angličtině.
- **Osnova:**
  - Dva kurzy místo nové lekce — `sec-datacamp-uvod`
  - Sloučení tabulek: Joining Data with dplyr — `sec-datacamp-joins`
  - Změna struktury dat: Reshaping Data with tidyr — `sec-datacamp-reshape`
  - Jak s kurzy pracovat — `sec-datacamp-postup`
- **Funkce, které kapitola jen jmenuje:** `inner_join()`, `left_join()`, `right_join()`, `full_join()`, `semi_join()`, `anti_join()`, `bind_rows()`, `pivot_longer()`, `pivot_wider()`. V kódu ostatních kapitol se z nich vyskytují jen `pivot_longer()` (od L07), `bind_rows()` (L09, L12, L13) a `pivot_wider()` (L11, L12, L13); funkce `*_join()` žádná jiná kapitola nepoužívá.
- **Předpokládá:** `sec-upravy-filter`, `sec-upravy-mutate`, `sec-upravy-by` (L03) a `sec-testy-skor` (L07).
- **Navazuje se na ni:** jen odkaz z `index.qmd`; podle kapitoly na ni L11 „přímo nenavazuje“.

## Lekce 11: Analýza rozptylu (ANOVA)

- **Soubor, název, podtitul:** `quarto/lekce_11.qmd` · „Analýza rozptylu (ANOVA)“ · „Jednofaktorová a faktoriální ANOVA, transformace, odhadnuté marginální průměry a podmíněné efekty na datech o předjíždění cyklistů“. Jedna souvislá analýza: souvisí vzdálenost, ve které řidiči míjejí cyklistu, s typem vozidla, helmou a vzdáleností cyklisty od okraje silnice?
- **Data:** `data/clean/cykliste.rds` (2355 předjetí, 9 sloupců; řádky seřazené podle `id`, kategoriální proměnné jako faktory s českými úrovněmi). Data pocházejí ze studie Iana Walkera (2007); podle kapitoly jsou „pro didaktické účely upravena“ a výsledky se s článkem neshodují. Soubor lze načíst i z URL.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: emmeans (načítá se), sandwich a ggdist (volají se s předponou `::`).
  - Popis a grafy: `quantile()`, `qt()`, `pivot_wider()`, `ggdist::stat_slab()`, `position_nudge()`, `guides()`, `fct_relevel()`, `log()`, `geom_pointrange()`, `position_dodge()`.
  - Jednofaktorový model: `lm()` s faktorem, `anova()` jako tabulka analýzy rozptylu, `effectsize::eta_squared()`, `effectsize::omega_squared()`, `oneway.test()`, `nobs()`.
  - Faktoriální model a emmeans: zápis `helma * okraj`, `joint_tests()`, `effectsize::F_to_eta2()`, `effectsize::F_to_omega2()`, `sigma()`, `emmeans()` se zápisem `~ helma | okraj` a `type = "response"`, `regrid()`, `pairs()`, `contrast()`, `summary()` s `adjust = "holm"` a `by = NULL`; zmíněna `car::Anova()`.
  - Diagnostika a nezávislost: `residuals()`, `coef()`, `consecutive_id()`, `lag()`, `car::durbinWatsonTest()`, nepovinně `sandwich::NeweyWest()` s argumentem `vcov.`.
- **Osnova:**
  - Co se naučíte — `sec-anova-cile`
  - Příprava projektu a dat — `sec-anova-priprava`
    - Soubor k této lekci — `sec-anova-data`
    - Balíčky a načtení dat — `sec-anova-balicky`
    - Alternativa: načtení dat z URL — `sec-anova-url`
  - Kontext výzkumu — `sec-anova-kontext`
    - Studie o předjíždění cyklistů — `sec-anova-studie`
    - Design a výzkumné otázky — `sec-anova-design`
  - Popisné statistiky a kontrola dat — `sec-anova-popis`
    - Četnosti a chybějící hodnoty — `sec-anova-kontrola`
    - Vzdálenost předjetí — `sec-anova-deskriptivy`
    - Je design vyvážený? — `sec-anova-vyvazenost`
    - Průměry v buňkách designu — `sec-anova-prumery`
    - Graf: jednotlivá předjetí, boxplot a hustota — `sec-anova-raincloud`
  - Odmocninová transformace — `sec-anova-odmocnina`
  - ANOVA jako lineární model — `sec-anova-linearni-model`
    - Faktor jako sada indikátorových proměnných — `sec-anova-indikatory`
    - *F*-test jako srovnání dvou modelů — `sec-anova-f-test`
  - Jednofaktorová ANOVA: typ vozidla — `sec-anova-jednofaktorova`
    - Tabulka analýzy rozptylu — `sec-anova-vozidlo-test`
    - Velikost účinku: η² a ω² — `sec-anova-velikost-ucinku`
    - Průměry typů vozidel v metrech — `sec-anova-vozidlo-prumery`
    - Welchova ANOVA — `sec-anova-welch`
    - Co celkový *F*-test neříká — `sec-anova-omnibus`
  - Faktoriální model: helma, vzdálenost od okraje a typ vozidla — `sec-anova-faktorialni`
    - Rovnice modelu s interakcí — `sec-anova-model-helma`
    - Proč nestačí `anova()`: na pořadí členů záleží — `sec-anova-sekvencni`
    - Testy efektů: `joint_tests()` — `sec-anova-joint-tests`
    - Velikosti účinku ve faktoriálním modelu — `sec-anova-velikosti`
  - Odhadnuté marginální průměry — `sec-anova-emm`
    - Průměry buněk z modelu — `sec-anova-emm-bunky`
    - Proč se liší od surových průměrů — `sec-anova-emm-surove`
    - Graf odhadnutých průměrů — `sec-anova-emm-graf`
  - Podmíněné efekty helmy — `sec-anova-podminene`
    - Rozdíl s helmou a bez helmy při každé vzdálenosti od okraje — `sec-anova-efekt-helmy`
    - Korekce pro pět testů — `sec-anova-holm`
    - Interpretace — `sec-anova-efekty-interpretace`
  - Předpoklady a diagnostika — `sec-anova-predpoklady`
    - Rezidua a predikované hodnoty — `sec-anova-rvf`
    - Normalita reziduí — `sec-anova-qq`
    - Shoda rozptylů — `sec-anova-rozptyly`
    - Odlehlá pozorování — `sec-anova-odlehle`
  - Nezávislost pozorování — `sec-anova-nezavislost`
    - Proč je zde nezávislost v ohrožení — `sec-anova-bloky`
    - Durbinův–Watsonův test — `sec-anova-dw`
    - Nepovinně: směrodatné chyby odolné vůči autokorelaci — `sec-anova-nw`
  - Zápis výsledků a závěr — `sec-anova-zaver`
  - Závěrečná úloha: jen osobní auta — `sec-anova-samostatne`
  - Rozhodnutí a jejich důvody — `sec-anova-rozhodnuti`
  - Časté potíže — `sec-anova-potize`
  - Co si odnést — `sec-anova-shrnuti`
  - Zdroje a další procvičení — `sec-anova-zdroje`
- **Cvičení:** 8 číslovaných cvičení a závěrečná úloha (9 sbalených řešení).
  1. Liší se města? Popisné statistiky podle města a zkreslení složením podmínek.
  2. Logaritmus místo odmocniny: šikmost po transformaci `log()`.
  3. Souvisí vzdálenost předjetí s barvou vozidla? Jednofaktorový model, η² a počet pozorování v modelu.
  4. Profesionální řidiči oproti ostatním: plánovaný kontrast zadaný vahami.
  5. Interakce jako srovnání dvou modelů: `anova()` oproti `joint_tests()`.
  6. Efekt vzdálenosti od okraje s helmou a bez helmy: podmíněné efekty z druhé strany.
  7. Model bez transformace: Q-Q graf, šikmost reziduí a stabilita závěrů.
  8. Co když řádky zamícháme? Durbinův–Watsonův test závisí na pořadí řádků.
  - Závěrečná úloha: faktoriální model jen pro osobní auta v nové relaci R.
- **Předpokládá:** hlavně L09: `sec-regrese-lm`, `sec-regrese-prirustek`, `sec-regrese-predpoklady`, `sec-regrese-diagnostika`, `sec-regrese-beta-hc`; z L07 `sec-testy-ttest`, `sec-testy-levene`, `sec-testy-skor`; z L04 `sec-struktury-faktory`. Ze statistiky princip analýzy rozptylu (rozklad variability a *F*-test).
- **Navazuje se na ni:**
  - L12: odkaz na kapitolu, `sec-anova-indikatory`, `sec-anova-model-helma`, `sec-anova-emm`, `sec-anova-emm-surove`, `sec-anova-podminene`, `sec-anova-efekty-interpretace`, `sec-anova-nw` (argument `vcov.`), `sec-anova-balicky`.
  - L13: odkaz na kapitolu, `sec-anova-indikatory`, `sec-anova-model-helma`, `sec-anova-emm`, `sec-anova-emm-surove`, `sec-anova-podminene`, `sec-anova-efekt-helmy` (`regrid()`), `sec-anova-balicky`.
- **Odkládá na později / nepokrývá:** smíšený (víceúrovňový) model pro závislá pozorování („přesahuje rámec této kapitoly“).

## Lekce 12: Moderace v lineární regresi

- **Soubor, název, podtitul:** `quarto/lekce_12.qmd` · „Moderace v lineární regresi“ · „Interakce kategoriálního a spojitého prediktoru, plánované kontrasty, podmíněné efekty a Johnsonův–Neymanův interval na datech o protestu proti diskriminaci“. Jedna souvislá analýza: je právnička, která protestuje proti diskriminaci, hodnotitelkám sympatičtější, a závisí to na tom, nakolik vnímají diskriminaci žen jako rozšířenou?
- **Data:** `data/raw/Garcia_v5_2026.csv` (130 řádků, 7 sloupců; středník a desetinná čárka, proto `read_csv2()`). Data vycházejí ze studie Garcia et al. (2010); podle kapitoly jsou „pro didaktické účely upravena“ a výsledky se s článkem neshodují. Proměnná `level` (pozice ve firmě) je doplněná pro výuku, jedna hodnota skupiny je chybná (`protest = 22`) a jedno pozorování je vlivné (id 93); obojí má student odhalit sám. Soubor lze načíst i z URL.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: interactions a betaselectr (volají se s předponou `::`).
  - Import a příprava: `read_csv2()` (z L05), `na_if()`, převod kódu na faktor pod stejným názvem (`protest`, úrovně „žádný“, „individuální“, „kolektivní“) s upozorněním na opakované spuštění, kontrasty jako číselné proměnné přes `case_when()`.
  - Model a podmíněné efekty: zápis `(k_protest + k_typ) * sexism_c`, `fitted()`, `emtrends()`, `emmeans()` s argumentem `at` (také `~ protest | sexism + pozice`), `contrast()` se seznamem vlastních vah, `interactions::johnson_neyman()` (argumenty `pred`, `modx`, `plot`, `control.fdr`, `vmat`).
  - Grafy: `geom_ribbon()` (i druhá vrstva s vlastním `data` pro oblast významnosti), `geom_hline()`, `geom_rug()` s `position_jitter()` (z L06), argument `inherit.aes`, `annotate("text", ...)` pro popisky svislých čar; `geom_vline()` (z L09) a `facet_wrap(labeller = label_both)` (z L07) jsou připomenuty.
  - Diagnostika: `sandwich::vcovHC(type = "HC3")` předané argumentem `vcov.`; `IQR()` reziduí a `slice_min()` nejnižších standardizovaných reziduí; Cookova vzdálenost, `car::vif()` a `car::Boot()` jsou připomenuty z L09. Volba `car::vif(type = "predictor")` je výslovně nedoporučena.
  - Standardizované koeficienty: `betaselectr::lm_betaselect()` (argumenty `to_standardize`, `bootstrap`, `iseed`, `progress`) se standardizací jen závislé proměnné a moderátoru a bootstrapovými intervaly; `betaDelta::BetaDelta()` z L09 jen zmíněna jako nevhodná pro model s interakcí.
  - Nepovinně (různorodost hodnocení): `cut_number()` (tercily moderátoru), absolutní rezidua `abs(.resid)` v grafu s `geom_smooth(method = "loess", se = FALSE)` a jako závislá proměnná modelu se stejnými prediktory (rozšíření Levenova testu na spojitý moderátor), analýza citlivosti bez id 93; modely polohy a měřítka (GAMLSS) jen zmíněny.
- **Osnova:**
  - Co se naučíte — `sec-moderace-cile`
  - Příprava projektu a dat — `sec-moderace-priprava`
    - Soubor k této lekci — `sec-moderace-data`
    - Balíčky a načtení dat — `sec-moderace-balicky`
    - Alternativa: načtení dat z URL — `sec-moderace-url`
  - Kontext výzkumu — `sec-moderace-kontext`
    - Studie o reakcích na protest proti diskriminaci — `sec-moderace-studie`
    - Co je moderace — `sec-moderace-pojem`
    - Design a výzkumné otázky — `sec-moderace-design`
  - Kontrola a příprava dat — `sec-moderace-priprava-dat`
    - Rozsah hodnot a chybějící údaje — `sec-moderace-rozsah`
    - Faktory s českými názvy — `sec-moderace-faktory`
    - Popisné statistiky — `sec-moderace-popis`
    - Je pozice ve firmě ve skupinách zastoupená stejně? — `sec-moderace-vyvazenost`
    - První pohled na interakci — `sec-moderace-bodovy-graf`
  - Model s indikátorovými proměnnými — `sec-moderace-indikatory`
    - Model bez interakce — `sec-moderace-bez-interakce`
    - Model s interakcí — `sec-moderace-s-interakci`
    - Centrování moderátoru — `sec-moderace-centrovani`
  - Plánované kontrasty — `sec-moderace-kontrasty`
    - Proč nezůstat u indikátorových proměnných — `sec-moderace-proc-kontrasty`
    - Kódy kontrastů — `sec-moderace-kody`
    - Model moderace — `sec-moderace-model`
    - Test interakce jako celku — `sec-moderace-test-interakce`
    - Jeden model, čtyři zápisy — `sec-moderace-zapisy`
  - Podmíněné efekty — `sec-moderace-podminene`
    - Směrnice vnímaného sexismu v každé skupině — `sec-moderace-smernice`
    - Efekt protestu při nízkém, průměrném a vysokém vnímaném sexismu — `sec-moderace-efekt-protestu`
    - Graf predikovaných hodnot — `sec-moderace-graf-predikci`
  - Johnsonův–Neymanův interval — `sec-moderace-jn`
    - Od tří bodů k celému rozsahu moderátoru — `sec-moderace-jn-princip`
    - Výpočet — `sec-moderace-jn-vypocet`
    - Graf efektu protestu — `sec-moderace-jn-graf`
    - Co interval říká a co ne — `sec-moderace-jn-omezeni`
  - Předpoklady a diagnostika — `sec-moderace-diagnostika`
    - Rezidua — `sec-moderace-rezidua`
    - Rozdílné rozptyly ve skupinách — `sec-moderace-rozptyly`
    - Vlivná pozorování — `sec-moderace-vlivne`
    - Robustní směrodatné chyby — `sec-moderace-robustni`
    - Analýza citlivosti bez vlivného pozorování — `sec-moderace-citlivost`
    - Multikolinearita a centrování — `sec-moderace-vif`
  - Standardizované koeficienty moderace — `sec-moderace-beta`
    - Které proměnné standardizovat — `sec-moderace-beta-vyber`
    - Výpočet — `sec-moderace-beta-vypocet`
  - Nepovinně: liší se různorodost hodnocení mezi skupinami? — `sec-moderace-variabilita`
    - Rozptyl sympatií podle skupiny a vnímaného sexismu — `sec-moderace-variabilita-popis`
    - Graf absolutních reziduí — `sec-moderace-variabilita-graf`
    - Model velikosti reziduí — `sec-moderace-variabilita-model`
    - Jak výsledek číst — `sec-moderace-variabilita-cteni`
  - Zápis výsledků a závěr — `sec-moderace-zaver`
  - Závěrečná úloha: přiměřenost reakce — `sec-moderace-samostatne`
  - Rozhodnutí a jejich důvody — `sec-moderace-rozhodnuti`
  - Časté potíže — `sec-moderace-potize`
  - Co si odnést — `sec-moderace-shrnuti`
  - Zdroje a další procvičení — `sec-moderace-zdroje`
- **Cvičení:** 8 číslovaných cvičení a závěrečná úloha (9 sbalených řešení).
  1. Lišily se skupiny ve vnímaném sexismu? Kontrola náhodného rozdělení.
  2. Predikce z koeficientů: ruční dosazení do rovnice modelu s interakcí.
  3. Centrování jinou hodnotou: co se v koeficientech změní a co ne.
  4. Stačila by jedna proměnná „protestovala, nebo ne“? Dichotomický prediktor místo dvou kontrastů.
  5. Efekt protestu při vnímaném sexismu 4 a 6.
  6. Interval pro typ protestu a korekce na počet testů (`control.fdr`).
  7. Bootstrapový interval pro moderaci.
  8. Standardizace jen závislé proměnné.
  - Závěrečná úloha: stejná analýza se závislou proměnnou `respappr` (přiměřenost reakce) v nové relaci R.
- **Předpokládá:** hlavně L09: `sec-regrese-lm`, `sec-regrese-broom`, `sec-regrese-prirustek`, `sec-regrese-roky`, `sec-regrese-diagnostika`, `sec-regrese-vlivne`, `sec-regrese-citlivost`, `sec-regrese-beta`; z L11 `sec-anova-indikatory`, `sec-anova-model-helma`, `sec-anova-emm`, `sec-anova-podminene`, `sec-anova-nw`; z L05 `sec-import-csv`; dále L09 `sec-regrese-predpoklady`, L07 `sec-testy-uvnitr` (`label_both`), `sec-testy-cohen` a `sec-testy-levene`, L06 `sec-skory-graf` (`position_jitter()`) a L02 `sec-boxplot` (IQR) a `sec-vrstvy` (loess). Ze statistiky vícenásobnou lineární regresi.
- **Navazuje se na ni:**
  - L13: odkaz na kapitolu, `sec-moderace-efekt-protestu` (argument `at`), `sec-moderace-centrovani`, `sec-moderace-vif`.
- **Odkládá na později / nepokrývá:** analýzu mediace („mimo rámec této lekce“); interakci dvou spojitých prediktorů a ověření, zda se efekt s moderátorem mění lineárně (jen upozornění s odkazem na Hainmueller et al., 2019).

## Lekce 13: Logistická regrese

- **Soubor, název, podtitul:** `quarto/lekce_13.qmd` · „Logistická regrese“ · „Šance a poměr šancí, model po blocích, predikované pravděpodobnosti, klasifikace a diagnostika na datech o depresivních symptomech vysokoškoláků“. Jedna souvislá analýza: souvisí pozitivní screening depresivních symptomů s tepem a krevním tlakem, s finančními potížemi, potížemi zapamatovat si učivo, nepravidelným stravováním a úzkostnými symptomy, a je souvislost s potížemi se zapamatováním stejná u studentů s úzkostnými symptomy a bez nich?
- **Data:** `data/clean/zdravi_studentu.rds` (4184 studentů, 16 sloupců; kategoriální proměnné jako faktory s českými úrovněmi `ne`/`ano`, krevní tlak ponechán v centimetrech rtuťového sloupce, chybějící hodnoty u tepu, obou tlaků a spokojenosti s podmínkami). Skutečná data ze studie Tran et al. (2017), zveřejněná na Dryadu (Tran et al., 2018); výřez 16 z 62 proměnných s přeloženými názvy a kategoriemi, hodnoty beze změny. Převod tlaku na mmHg a průzkum chybějících hodnot dělá student v kapitole. Analytický vzorek tvoří 3001 studentů s úplným tepem a diastolickým tlakem. Soubor lze načíst i z URL.
- **Nově zavedené balíčky a funkce:**
  - Balíčky: yardstick (volá se s předponou `::`); pROC jen pro `pROC::ci.auc()`; mgcv jen jako zdroj spline křivky v `geom_smooth()`; statmod jen pro `statmod::qresid()` v nepovinném bloku o druzích reziduí (DHARMa jen zmíněn).
  - Příprava a popis: `count()` s výrazy (vzorce chybění), z-skóry ručně v `mutate()`, podíl jako `mean(podmínka)`, šance `p / (1 - p)`, `cut_number()` (z nepovinného oddílu L12; v hlavním textu poprvé u kalibrace), nepovinně `round(digits = -1)` (zaokrouhlení na desítky) a `chisq.test()` (z L07) při porovnání studentů s úplnými a neúplnými údaji a `cut()` s argumentem `breaks`, `expand_grid()`; řádková procenta přes `adorn_percentages()`, `adorn_pct_formatting()` a `adorn_ns()` (z L07); `as.integer()` pro kódování 0/1 (z L04); `case_when()` (z L07) a `factor(levels = )` pro proměnnou `kombinace` (čtyři kombinace úzkostných symptomů a potíží se zapamatováním, podle níž se barví grafy).
  - Model: `glm()` s `family = binomial`, `plogis()`, `qlogis()`, `exp()` na koeficienty, `tidy()` s `exponentiate = TRUE`, příspěvky k devianci ručně (`-2 * log()` pravděpodobnosti skutečného výsledku), `anova()` s `test = "Chisq"` (test poměru věrohodností), model jen s konstantou (`~ 1`), `performance::r2_nagelkerke()`, `performance::r2_tjur()`.
  - Predikce: `augment()` s `type.predict = "response"` a s `type.predict = "link"`, `se_fit = TRUE` (interval v logitech převedený funkcí `plogis()`); `emmeans()` s `type = "response"` a `at` u modelu z `glm()`, `pairs()` jako poměry šancí, `regrid()` pro rozdíly pravděpodobností.
  - Klasifikace: klasifikační tabulka přes `if_else()` a `count()`, senzitivita, specificita a prediktivní hodnoty pozitivního a negativního testu přes `mean()` s výběrem v hranatých závorkách, `yardstick::roc_curve()` a `yardstick::roc_auc()` s `event_level = "second"`, výběr kulatých hranic přes `floor()` a `slice_min(by = )`, intervaly spolehlivosti podílů `binom.test()$conf.int` a AUC `pROC::ci.auc()` se vzorcem, `levels` a `direction`, kalibrace po desetinách.
  - Diagnostika: rezidua po intervalech ručně, nepovinně `performance::binned_residuals()` s `residuals = "response"`, logity pozorovaných podílů v intervalech, `geom_smooth(method = "gam", formula = y ~ s(x, bs = "cs"), method.args = list(family = binomial))`, Cookova vzdálenost a `car::vif()` (z L09) u modelu z `glm()`, separace (výklad v hlavním textu, ukázka v nepovinném bloku), nepovinně Boxův–Tidwellův test zápisem `tep:log(tep)`. Nepovinný sbalený blok „Nepovinně: druhy reziduí v logistické regresi“ v `sec-logit-rezidua`: odezvová, Pearsonova, deviační, pracovní, standardizovaná, randomizovaná kvantilová a parciální rezidua; `residuals()` s `type = "response"`, `"pearson"`, `"deviance"`, `"working"`, `rstandard()` s `type = "deviance"`, `fitted()`, `deviance()`, `df.residual()`, `statmod::qresid()` se `set.seed()` a Q-Q graf (`geom_qq()`, `geom_qq_line()` z L06).
  - Grafy: `scale_x_log10()`, `geom_path()`, `geom_text()` s `check_overlap = TRUE`, `scale_linetype_manual()`, `guides(fill = guide_legend(ncol = 2))`; pojmenovaný vektor barev `barvy_kombinace` pro `scale_fill_manual()` a `scale_color_manual()` (z L02); `geom_rug()` se `sides = "t"` a `"b"` (z L12) pro pozorované hodnoty pod spline křivkou; `position_jitter(height = 0)` (z L06) pro vodorovné rozptýlení bodů v grafu predikovaných logitů; barva jen v `aes()` jedné vrstvy, aby `geom_smooth()` kreslil jedinou křivku; `geom_pointrange()`, `geom_ribbon()`, `stat_function()`, `coord_equal()`, `geom_abline()` a `geom_vline()` s vlastními `data` jsou připomenuty z dřívějších lekcí.
- **Osnova:**
  - Co se naučíte — `sec-logit-cile`
  - Příprava projektu a dat — `sec-logit-priprava`
    - Soubor k této lekci — `sec-logit-data`
    - Balíčky a načtení dat — `sec-logit-balicky`
    - Alternativa: načtení dat z URL — `sec-logit-url`
  - Kontext výzkumu — `sec-logit-kontext`
    - Studie o zdraví vysokoškoláků — `sec-logit-studie`
    - Design a výzkumné otázky — `sec-logit-design`
  - Kontrola a čištění dat — `sec-logit-kontrola`
    - Četnosti kategoriálních proměnných — `sec-logit-cetnosti`
    - Tep a krevní tlak: rozsah a jednotky — `sec-logit-jednotky`
  - Chybějící hodnoty — `sec-logit-chybejici`
    - Kolik hodnot chybí a kde — `sec-logit-chybejici-kolik`
    - Vzorce chybění — `sec-logit-vzorce`
    - Souvisí chybění s tím, co zkoumáme? — `sec-logit-chybejici-souvislosti` (analýza úplných případů; porovnání skupin a χ² test ve sbaleném bloku „Nepovinně: liší se studenti s neúplnými údaji?“)
    - Analytický vzorek — `sec-logit-analyza`
  - Popisné statistiky — `sec-logit-popis`
    - Tep a diastolický tlak — `sec-logit-deskriptivy`
    - Podíl studentů s depresivními symptomy podle prediktorů — `sec-logit-podily` (podíly podle tepu a tlaku ve sbaleném bloku „Nepovinně: podíly podle tepu a tlaku“)
  - Pravděpodobnost, šance a poměr šancí — `sec-logit-sance`
    - Kontingenční tabulka — `sec-logit-tabulka`
    - Od pravděpodobnosti k šanci — `sec-logit-vypocet`
    - Poměr šancí — `sec-logit-or`
  - Od tabulky k modelu — `sec-logit-model`
    - Proč nestačí lineární regrese — `sec-logit-proc-ne-lm`
    - Logit a logistická funkce — `sec-logit-logit`
    - Model s jedním prediktorem — `sec-logit-glm`
  - Model 1: tep a krevní tlak — `sec-logit-model1`
    - Odhad a výstup `summary()` — `sec-logit-summary`
    - Deviance a test poměru věrohodností — `sec-logit-lr-test`
    - Poměry šancí s intervaly spolehlivosti — `sec-logit-tidy`
  - Model 2: potíže a úzkostné symptomy — `sec-logit-model2`
    - Přidání prediktorů a přírůstek modelu — `sec-logit-prirustek`
    - Pseudo-*R*² — `sec-logit-r2`
    - Koeficienty a poměry šancí — `sec-logit-koeficienty`
    - Adjustovaný a neadjustovaný poměr šancí — `sec-logit-adjustovane` (blok „Nepovinně: proč se poměr šancí mění i bez zkreslení“, Mood, 2010)
    - Graf poměrů šancí — `sec-logit-graf-or` (blok „Nepovinně: srovnání spojitých a dichotomických prediktorů“)
  - Predikované pravděpodobnosti — `sec-logit-predikce`
    - Stejný poměr šancí, různý rozdíl pravděpodobností — `sec-logit-skaly`
    - Pravděpodobnost pro konkrétního studenta — `sec-logit-studenti`
    - Graf predikovaných pravděpodobností — `sec-logit-graf-predikci` (blok „Nepovinně: co udělá emmeans bez argumentu at“)
  - Model 3: závisí souvislost na úzkostných symptomech? — `sec-logit-model3`
    - Proč interakci zkoušet — `sec-logit-motivace`
    - Model s interakcí — `sec-logit-interakce`
    - Podmíněné poměry šancí a pravděpodobnosti — `sec-logit-emm`
    - Interakce v grafu a její omezení — `sec-logit-interakce-graf`
  - Jak dobře model předpovídá — `sec-logit-klasifikace`
    - Predikované pravděpodobnosti podle skutečného stavu — `sec-logit-rozlozeni`
    - Klasifikační tabulka — `sec-logit-klasifikacni-tabulka`
    - ROC křivka a AUC — `sec-logit-roc`
    - Nejistota ukazatelů — `sec-logit-nejistota`
    - Jiná klasifikační hranice — `sec-logit-hranice`
    - Kalibrace — `sec-logit-kalibrace`
    - K čemu model je a k čemu ne — `sec-logit-uziti`
  - Předpoklady a diagnostika — `sec-logit-diagnostika`
    - Co logistická regrese předpokládá — `sec-logit-predpoklady`
    - Proč nestačí běžný graf reziduí — `sec-logit-rezidua` (se sbaleným blokem „Nepovinně: druhy reziduí v logistické regresi“, bez id)
    - Rezidua po intervalech — `sec-logit-binned` (blok „Nepovinně: hotová funkce binned_residuals()“)
    - Linearita v logitu: graf predikcí — `sec-logit-linearita`
    - Linearita v logitu: pozorované podíly v intervalech — `sec-logit-linearita-intervaly`
    - Linearita v logitu: spline křivka — `sec-logit-linearita-spline` (blok „Nepovinně: Boxův–Tidwellův test“)
    - Multikolinearita — `sec-logit-vif`
    - Vlivná pozorování a málo obsazené skupiny — `sec-logit-vlivne` (blok „Nepovinně: separace“)
    - Nezávislost pozorování — `sec-logit-nezavislost`
  - Analýza citlivosti — `sec-logit-citlivost` (závěr v hlavním textu, výpočet v bloku „Nepovinně: model na všech 4184 studentech“)
  - Zápis výsledků a závěr — `sec-logit-zaver`
  - Závěrečná úloha: úzkostné symptomy — `sec-logit-samostatne`
  - Rozhodnutí a jejich důvody — `sec-logit-rozhodnuti`
  - Časté potíže — `sec-logit-potize`
  - Co si odnést — `sec-logit-shrnuti`
  - Zdroje a další procvičení — `sec-logit-zdroje`
- **Cvičení:** 8 číslovaných cvičení a závěrečná úloha (9 sbalených řešení).
  1. Systolický tlak: převod jednotek bez přepsání tabulky a společné chybění obou tlaků.
  2. Šance a poměr šancí pro úzkostné symptomy: poměr šancí oproti poměru pravděpodobností.
  3. Model s nepravidelným stravováním: šance, poměr šancí a pravděpodobnosti z koeficientů.
  4. Tep a tlak po deseti jednotkách: co změna jednotek prediktoru změní a co ne.
  5. Finanční potíže před adjustací a po ní.
  6. Student se všemi potížemi podle dvou modelů: predikce s intervalem a extrapolace.
  7. Hranice podle podílu v datech: senzitivita, specificita a prediktivní hodnota pozitivního testu.
  8. Linearita diastolického tlaku: podíly ve skupinách a spline křivka.
  - Závěrečná úloha: stejná analýza se závislou proměnnou `uzkost` (úzkostné symptomy) a pohlavím jako prediktorem v nové relaci R.
- **Předpokládá:** hlavně L09: `sec-regrese-lm`, `sec-regrese-summary`, `sec-regrese-broom`, `sec-regrese-intervaly`, `sec-regrese-prirustek`, `sec-regrese-zmena-koeficientu`, `sec-regrese-diagnostika`, `sec-regrese-rvf`, `sec-regrese-vif`, `sec-regrese-vlivne`, `sec-regrese-citlivost`; z L11 `sec-anova-indikatory`, `sec-anova-model-helma`, `sec-anova-emm`, `sec-anova-emm-surove`, `sec-anova-podminene`, `sec-anova-efekt-helmy`; z L12 `sec-moderace-efekt-protestu`, `sec-moderace-centrovani`, `sec-moderace-vif`, `sec-moderace-jn-graf`; z L07 `sec-testy-skor`, `sec-testy-tabulka`, `sec-testy-chi`, `sec-testy-case-when`; dále L06 `sec-skory-skor`, `sec-skory-graf` (jitter) a `sec-skory-rozdeleni`, L09 `sec-regrese-car-rezidua` (nepovinný blok o reziduích), L05 `sec-import-across`, L04 `sec-struktury-prevody`, `sec-struktury-vyber` a `sec-struktury-seznamy`, L02 `sec-vrstvy` a `sec-legenda-modelu`, L01 `sec-balicky`. Ze statistiky lineární regresi a pojem pravděpodobnosti.
- **Navazuje se na ni:** zatím jen odkaz z `index.qmd`.
- **Odkládá na později / nepokrývá:** vícenásobnou imputaci chybějících hodnot a smíšené modely pro shluky pozorování (obojí „mimo rámec této lekce“); ověření predikcí na nových datech jen zmiňuje; modely pro závislou proměnnou s více než dvěma kategoriemi neuvádí.
