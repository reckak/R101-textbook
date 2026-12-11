# Terminologie učebnice R101

Slovník shrnuje termíny, které kapitoly učebnice (`index.qmd`, `quarto/lekce_01.qmd` až `quarto/lekce_13.qmd`) zavádějí a vysvětlují, aby je další kapitoly používaly ve stejné podobě. Když nová kapitola zavede nový termín, doplňte jej do příslušné tabulky; když změní už zavedený, upravte zde záznam i dřívější kapitoly. Učebnice termín při prvním výskytu vysvětlí česky a tam, kde to pomáhá orientaci v dokumentaci, uvede kurzivou i anglický ekvivalent.

Jak číst tabulky:

- **Termín** je česká podoba, kterou kniha používá.
- **Anglicky** je ekvivalent uvedený v knize; kde jej kniha neuvádí, je doplněn obvyklý anglický termín.
- **Zavedeno** uvádí lekci a id oddílu s prvním výkladem ve tvaru L09 · sec-regrese-lm. Leží-li výklad v pododdíle bez vlastního id, je uvedeno id nadřazeného oddílu. V první lekci nemají některé oddíly žádné id; pak je uvedeno jen číslo lekce a název oddílu stojí v poznámce.
- **Poznámka** zaznamenává varianty, kterým se kniha vyhýbá nebo které používá jen okrajově, symbol a upozornění k užití.

Funkce a balíčky slovník nevyjmenovává; jejich první výskyt po lekcích uvádí [mapa učebnice](mapa_ucebnice.md). Pravidla pro jazyk a terminologii stanoví [AGENTS.md](../AGENTS.md), historii jednotlivých rozhodnutí [autorská dokumentace](../quarto/README.md).

## R a RStudio

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| R | R | L01 | Oddíl „R počítá, RStudio pomáhá s prací“ (bez id). Výpočet provádí R, nikoli RStudio. |
| RStudio | RStudio (IDE) | L01 | Tamtéž; „integrované vývojové prostředí (IDE)“. |
| relace | session | L01 | Oddíl „Čtyři hlavní oblasti RStudia“ (bez id). Jeden běh R; „čistá“ nebo „nová relace“ = po restartu R. |
| editor | Source | L01 | Tamtéž. Názvy panelů a voleb RStudia zůstávají anglicky a tučně (**Console**, **Environment**, **Files**, **Plots**, **Help**). |
| konzole | Console | L01 | Tamtéž. |
| pracovní prostředí | workspace (panel Environment) | L01 · sec-skript | Objekty v paměti relace. Panel se v textu jmenuje Environment; jednou i „globální prostředí“ (řešení cvičení 1 v L01). |
| RStudio projekt | RStudio project | L01 · sec-projekt | Dále jen „projekt“; kurzový projekt se jmenuje `r101`. |
| pracovní adresář | working directory | L01 · sec-projekt | |
| relativní cesta | relative path | L01 · sec-projekt | V cestách se píše `/` i ve Windows. |
| skript | script | L01 · sec-skript | |
| komentář | comment | L01 | Oddíl „Komentáře vysvětlují záměr“ (bez id). |
| nadpis sekce | heading | L01 · nadpisy-skriptu | Nadpisy tvoří „osnovu skriptu“ (Document Outline). |
| funkce | function | L01 | Oddíl „Základní výpočty“ (bez id). Funkci „voláme“. |
| argument | argument | L01 | Tamtéž; zadání jménem a podle pořadí, výchozí hodnota: L01 · sec-argumenty. |
| objekt | object | L01 | Oddíl „Pojmenujte výsledek: přiřazení a objekty“ (bez id). |
| přiřazení | assignment (assignment operator) | L01 | Tamtéž; operátor `<-`. |
| snake_case | snake_case | L01 | Tamtéž; znovu u názvů sloupců v L05 · sec-import-csv-upravy. |
| nápověda | help | L01 · sec-argumenty | Oddíly nápovědy se uvádějí anglicky s českým vysvětlením. |
| balíček | package | L01 · sec-balicky | |
| instalace (balíčku) | installation | L01 · sec-balicky | Jednorázově v konzoli, odděleně od skriptu. |
| připojení (balíčku) | attaching, loading | L01 · sec-balicky | Kniha výslovně připouští i „načtení balíčku“; pozdější lekce píší převážně „načtení“. |
| knihovna | library | L01 · sec-balicky | Místo na disku s nainstalovanými balíčky; není synonymem balíčku. |
| tidyverse | tidyverse | L01 · sec-balicky | „Soubor vzájemně sladěných balíčků“. |
| pipe operátor | pipe | L02 · sec-grafy-pipe | Nikoli „operátor roury“. Nativní `\|>` (v knize převažuje) a `%>%` z magrittr: L03 · sec-upravy-pipe. Zkráceně i „pipe“. |
| varování | warning | L02 · sec-bodovy-graf | Odlišeno od „chyby“ (error), která výpočet přeruší, a od informační „zprávy“. |
| základní R | base R | L03 · sec-upravy-pipe | Funkce dodané s R, protějšek tidyverse. |
| seed | seed | L03 · sec-upravy-slice | Ponecháno anglicky; vysvětleno jako počáteční stav generátoru pseudonáhodných čísel (`set.seed()`). |
| závislost | dependency | L04 · sec-struktury-prevody | Balíček, který jiný balíček potřebuje ke svému fungování. |
| maskování (funkcí) | masking (masked) | L06 · sec-skory-priprava | Stejnojmenná funkce ve dvou načtených balíčcích; L01 · sec-balicky mluví o „konfliktech jmen funkcí“. |
| rovnice modelu | formula | L07 · sec-testy-levene | Zápis s vlnovkou, například `y ~ x`. Poprvé zmíněna v L02 · sec-vrstvy, znovu v L09 · sec-regrese-lm. |
| mrtvá klávesa | dead key | L01 · specialni-znaky | |

## Datové struktury a typy

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| datová struktura | data structure | L04 · sec-struktury-cile | |
| vektor | vector | L01 | Oddíl „Vektory: více hodnot v jednom objektu“ (bez id); soustavně L04 · sec-struktury-vektory. |
| vektorizace | vectorization | L01 | Tamtéž; „vektorizovaný výpočet“ v L04 · sec-struktury-recyklace. |
| atomický vektor | atomic vector | L04 · sec-struktury-vektory | |
| typ | type | L04 · sec-struktury-vektory | Též „vnitřní typ“. Názvy typů se nepřekládají: `logical`, `integer`, `double`, `character`. |
| textový řetězec | character string | L01 | Oddíl „Komentáře vysvětlují záměr“ (bez id); též „textová hodnota“. |
| logický vektor | logical vector | L04 · sec-struktury-vektory | |
| chybějící hodnota | missing value (`NA`, Not Available) | L02 · sec-penguins | Značka `NA`. Chování v podmínkách: L03 · sec-upravy-na. Též „chybějící údaj“, „chybění“. |
| převod typu | conversion, coercion | L04 · sec-struktury-prevody | „Výslovný převod“ funkcemi `as.*()` a „automatický převod“ na společný typ. |
| recyklace | recycling | L04 · sec-struktury-recyklace | |
| index | index | L04 · sec-struktury-vyber | |
| atribut | attribute | L04 · sec-struktury-vyber | Zaveden u jmen prvků; popisky jako atribut v L05 · sec-import-labelled. |
| faktor | factor | L02 · sec-cetnosti | Soustavně L04 · sec-struktury-faktory. V analýze rozptylu má slovo i význam kategoriální nezávislé proměnné (viz níže). |
| úrovně (faktoru) | levels | L02 · sec-cetnosti | Anglický ekvivalent uveden v L04 · sec-struktury-faktory. |
| uspořádaný faktor | ordered factor | L04 · sec-struktury-faktory | |
| třída | class | L04 · sec-struktury-faktory | Odlišena od vnitřního typu. |
| seznam | list | L04 · sec-struktury-seznamy | Tamtéž „vnořený seznam“; „pojmenovaný seznam“ v L05 · sec-import-labelled. |
| datová tabulka | data frame | L02 · sec-penguins | Anglický ekvivalent uveden v L04 · sec-struktury-tabulky. Třída se píše `data.frame`; „datový rámec“ kniha nepoužívá. |
| tibble | tibble | L02 · sec-penguins | Soustavně L04 · sec-struktury-tibble. |
| pozorování, proměnná | observation, variable | L02 · sec-penguins | Řádek tabulky je pozorování, sloupec proměnná. |

## Import a příprava dat

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| URL | URL | L05 · sec-import-priprava | |
| oddělovač | delimiter | L05 · sec-import-csv | |
| CSV, TSV | comma-separated values, tab-separated values | L05 · sec-import-csv | |
| desetinný znak | decimal mark | L05 · sec-import-csv | L01 píše „desetinný oddělovač“. |
| kód chybění | missing-value code | L05 · sec-import-csv-upravy | Též „kód pro chybějící hodnoty“. |
| kódování textu | encoding | L05 · sec-import-kodovani | |
| metadata | metadata | L05 · sec-import-labels | |
| popisek proměnné | variable label | L05 · sec-import-labels | Vždy „popisek“, nikoli „štítek“. |
| popisky hodnot | value labels | L05 · sec-import-labels | |
| vektor s popisky | labelled vector | L05 · sec-import-labelled | Třída `haven_labelled`. Poprvé jako „číselný sloupec s popisky“ v L05 · sec-import-spss. |
| list (sešitu) | sheet | L05 · sec-import-excel | |
| datový slovník | codebook | L05 · sec-import-excel | Zaveden jako „datový slovník neboli *codebook*“; `codebook` je i název listu a objektu. |
| víceřádková hlavička | multi-row header | L05 · sec-import-excel-hlavicka | |
| sériové číslo dne | serial date number | L05 · sec-import-excel-navic | Nepovinný oddíl. |
| RDS | RDS | L05 · sec-import-ulozeni | |

## Úpravy dat (dplyr, tidyr)

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| výběrové funkce | selection helpers | L03 · sec-upravy-sloupce | V témže oddíle i „pomocná funkce“. |
| souhrn | summary | L03 · sec-upravy-souhrny | „Skupinový souhrn“; u každého souhrnu se uvádí, co představuje jeden řádek. |
| seskupení | grouping | L03 · sec-upravy-mesicni | „Seskupovací proměnné“ (*grouping variables*); trvání seskupení a `.by`: L03 · sec-upravy-by. |
| výpočet po řádcích | row-wise computation | L06 · sec-skory-skor | |
| dlouhý formát | long format | L07 · sec-testy-skor | „Široký formát“ teprve v L10 · sec-datacamp-reshape. |
| sloučení tabulek | join | L10 · sec-datacamp-joins | L03 mluví o „spojování několika tabulek“. |
| změna struktury dat | reshaping | L10 · sec-datacamp-reshape | |
| uspořádaná data | tidy data | L10 · sec-datacamp-reshape | |

## Grafy (ggplot2)

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| vizuální (estetické) mapování | aesthetic mapping | L02 · sec-bodovy-graf | Dále jen „mapování“; protějškem je „pevné nastavení“ mimo `aes()` (L02 · sec-graf-objekt). |
| vrstva | layer | L02 · sec-bodovy-graf | „Geometrická vrstva“, též „geom“. |
| bodový graf | scatterplot | L02 · sec-bodovy-graf | |
| trendová křivka | trend line, smoother | L02 · sec-vrstvy | „Vyhlazená křivka“ (loess) a „regresní přímka“. |
| sloupcový graf četností | bar chart | L02 · sec-cetnosti | |
| histogram | histogram | L02 · sec-histogram | „Šířka intervalu“ odpovídá argumentu `binwidth`. |
| křivka hustoty | density curve | L02 · sec-hustota | Osa y je „hustota“, nikoli počet ani pravděpodobnost. |
| boxplot | boxplot | L02 · sec-boxplot | „Krabicový graf“ jen jako vysvětlení při prvním výskytu. Části: box, vousy. |
| mezikvartilové rozpětí | interquartile range (IQR) | L02 · sec-boxplot | |
| výplň, průhlednost | fill, alpha | L02 · sec-vztahy | |
| barevná škála | colour scale | L02 · sec-vztahy | Slovo „škála“ kniha používá i pro dotazníkovou škálu a pro „odmocninovou škálu“ (L11). |
| panely | facets | L02 · sec-panely | „Facety“ jen při zavedení; dále „panely“ a „rozdělení do panelů“. |
| překrývání bodů | overplotting | L06 · sec-skory-graf | |
| jitter | jitter | L06 · sec-skory-graf | Ponecháno anglicky; v nadpisu „rozptýlení (jitter)“. |
| motiv | theme | L06 · sec-skory-graf | Stejné slovo označuje i vzhled editoru RStudia (L01 · sec-skript). |
| podmíněný průměr | conditional mean | L06 · sec-skory-graf | U křivky loess. |
| přiblížení grafu | zooming | L06 · sec-skory-priblizeni | `coord_cartesian()` oproti `limits`. |
| Q-Q graf | quantile-quantile plot | L06 · sec-skory-rozdeleni | |
| pás spolehlivosti | confidence band | L06 · sec-skory-qqplotr | „Bodový“ a „simultánní“ pás. Nadpis oddílu a věta o balíčku qqplotr v šesté lekci píší „pásmo spolehlivosti“. |
| raincloud plot | raincloud plot | L11 · sec-anova-raincloud | Ponecháno anglicky kurzivou. |

## Škály a psychometrie

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| celkový skór | total score | L06 · sec-skory-cile | Tvar „skór“ (mužský rod). Počítá se jako průměr položek: L06 · sec-skory-skor. |
| reverzní položka | reverse-keyed item, reversed item | L06 · sec-skory-reverzni | Úprava se nazývá „obrácení“ položky, též „překódování“. |
| reliabilita | reliability | L06 · sec-skory-reverzni | |
| Cronbachovo alfa | Cronbach's alpha | L06 · sec-skory-reverzni | Střední rod. Čtení výstupu: L06 · sec-skory-alfa. |
| z-skór | z-score | L06 · sec-skory-rozdeleni | Též „standardizované hodnoty“. |
| úroveň měření | level of measurement | L07 · sec-testy-predpoklady | Skóry se považují za „přibližně intervalovou proměnnou“; odpovědi na položky za „ordinální“ (L05 · sec-import-labels). |

## Popisná statistika a statistické testy

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| průměr | mean | L01 | Oddíl „Vektory: více hodnot v jednom objektu“ (bez id). Symbol *M*. |
| směrodatná odchylka | standard deviation | L01 | Tamtéž („výběrová směrodatná odchylka“). Symbol *SD*. |
| zešikmení | skew | L06 · sec-skory-rozdeleni | „Zešikmené doleva“ a „levostranné zešikmení“ se v knize střídají; v L11 „pravostranně zešikmený“. |
| šikmost | skewness | L07 · sec-testy-skor | |
| špičatost | kurtosis | L07 · sec-testy-skor | Uváděna jako „nadbytečná špičatost (exces)“. |
| korelační matice | correlation matrix | L07 · sec-testy-skor | |
| nezávislost pozorování | independence of observations | L07 · sec-testy-predpoklady | V regresi L09 · sec-regrese-predpoklady, u dat seřazených v čase L11 · sec-anova-nezavislost. |
| odlehlá hodnota | outlier | L07 · sec-testy-predpoklady | U jedné proměnné. V modelu „odlehlé pozorování“ (viz Lineární regrese). |
| homoskedasticita | homoscedasticity | L07 · sec-testy-predpoklady | Uváděna jako „shoda rozptylů (homoskedasticita)“. Její porušení popisujeme jako „rozdílné rozptyly“, ne „nestejné rozptyly“ (L12 · sec-moderace-rozptyly). |
| centrální limitní věta | central limit theorem | L07 · sec-testy-predpoklady | |
| smíšený (víceúrovňový) lineární model | mixed (multilevel) model | L07 · sec-testy-predpoklady | Jen zmíněn jako postup nad rámec knihy; znovu v L11 · sec-anova-nw. |
| *t*-test pro dva nezávislé výběry | independent-samples *t*-test | L07 · sec-testy-predpoklady | Varianty „Studentův“ a „Welchův *t*-test“ (L07 · sec-testy-ttest); výchozí je Welchův. |
| nulová hypotéza, alternativní hypotéza | null hypothesis, alternative hypothesis | L07 · sec-testy-shapiro | |
| *p*-hodnota | *p*-value | L07 · sec-testy-shapiro | Vždy s kurzivou a spojovníkem. |
| hladina významnosti | significance level | L07 · sec-testy-shapiro | Symbol α; tamtéž „chyba I. druhu“. |
| statisticky významný | statistically significant | L07 · sec-testy-shapiro | Jednou „signifikantní“ (L07 · sec-testy-uvnitr). |
| Shapirův–Wilkův test | Shapiro–Wilk test | L07 · sec-testy-shapiro | Statistika *W*. Slouží jen jako doplněk grafů. |
| Levenův test | Levene's test | L07 · sec-testy-levene | Varianta s mediánem je označena i jako Brownův–Forsytheův test. |
| stupně volnosti | degrees of freedom | L07 · sec-testy-levene | |
| směrodatná chyba | standard error | L07 · sec-testy-ttest | Kniha je sjednocena na „směrodatná chyba“; u výkladu v L07, L09 a L11 stojí poznámka „česky též standardní chyba“. Symbol *SE*. |
| interval spolehlivosti | confidence interval | L07 · sec-testy-ttest | Poprvé zmíněn u pásu `geom_smooth()` (L02 · sec-vrstvy). V zápisu výsledků zkratka „95% CI“. |
| velikost účinku | effect size | L07 · sec-testy-cohen | „Účinek“ jen v tomto spojení a v hodnocení velikosti („malý účinek“); u faktorů kniha píše „efekt“. |
| Cohenovo *d* | Cohen's *d* | L07 · sec-testy-cohen | |
| bootstrap | bootstrap | L07 · sec-testy-cohen | Soustavně L09 · sec-regrese-bootstrap. |
| Pearsonův korelační koeficient | Pearson correlation coefficient | L07 · sec-testy-pearson | Symbol *r*; krátce „Pearsonova korelace“. |
| zavádějící proměnná | confounder | L07 · sec-testy-zkresleni | |
| kontingenční tabulka | contingency table | L07 · sec-testy-tabulka | Tamtéž „řádková procenta“; „čtyřpolní tabulka“ (2 × 2) v L07 · sec-testy-chi. |
| χ² test nezávislosti | chi-squared test of independence | L07 · sec-testy-chi | Čte se „chí-kvadrát“. |
| očekávaná četnost | expected frequency | L07 · sec-testy-chi | |
| Yatesova korekce na spojitost | Yates' continuity correction | L07 · sec-testy-chi | |
| Fisherův exaktní test | Fisher's exact test | L07 · sec-testy-chi | Jen zmíněn jako alternativa. |

## Lineární regrese

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| kontrolní proměnná | control variable | L09 · sec-regrese-vzorek | Znovu v L11 · sec-anova-model-helma. |
| závislá proměnná | dependent variable, outcome | L09 · sec-regrese-promenne | Kniha jmenuje i „vysvětlovaná proměnná“ a „kritérium“, sama píše „závislá proměnná“. |
| nezávislá proměnná | independent variable, predictor | L09 · sec-regrese-promenne | V textu převážně „prediktor“; též „vysvětlující proměnná“. |
| lineární regrese | linear regression | L09 · sec-regrese-jednoducha-princip | „Jednoduchá“ a „vícenásobná regrese“ (L09 · sec-regrese-vicenasobna-princip); „regresní model“. |
| reziduum | residual | L09 · sec-regrese-jednoducha-princip | Množné číslo „rezidua“. Poprvé zmíněno v L06 · sec-skory-qqplotr. |
| predikovaná hodnota | fitted value | L09 · sec-regrese-jednoducha-princip | Symbol Ŷ; krátce „predikce“. |
| konstanta | intercept | L09 · sec-regrese-jednoducha-princip | Symbol *b*₀. Nikoli „úsek“. |
| regresní směrnice | slope | L09 · sec-regrese-jednoducha-princip | Symbol *b*₁; krátce „směrnice“. „Sklon přímky“ jen v grafickém smyslu. |
| regresní koeficienty | regression coefficients | L09 · sec-regrese-jednoducha-princip | Souhrnné označení konstanty a směrnic. |
| metoda nejmenších čtverců | least squares | L09 · sec-regrese-jednoducha-princip | |
| parciální směrnice | partial slope | L09 · sec-regrese-vicenasobna-princip | Vztah „při kontrole ostatních prediktorů“. |
| koeficient determinace | coefficient of determination | L09 · sec-regrese-r2-princip | Symbol *R*². |
| adjustované *R*² | adjusted *R*² | L09 · sec-regrese-r2-princip | Nikoli „upravené“. |
| reziduální směrodatná odchylka | residual standard error | L09 · sec-regrese-r2-princip | Symbol σ. |
| vnořené modely | nested models | L09 · sec-regrese-prirustek | Srovnávají se funkcí `anova()`. |
| standardizované koeficienty | standardized coefficients | L09 · sec-regrese-beta | Symbol β; protějškem je „nestandardizovaná směrnice“ *b*. |
| semiparciální *R*² | semipartial *R*² | L09 · sec-regrese-sr2 | Symbol *sr*². |
| centrování | centering | L09 · sec-regrese-roky | Ve cvičení 6 („centrované“ prediktory). Centrování moderátoru v modelu s interakcí: L12 · sec-moderace-centrovani. |
| linearita | linearity | L09 · sec-regrese-predpoklady | |
| heteroskedasticita | heteroscedasticity | L09 · sec-regrese-predpoklady | |
| normalita reziduí | normality of residuals | L09 · sec-regrese-predpoklady | |
| multikolinearita | multicollinearity | L09 · sec-regrese-predpoklady | Měří ji VIF (*variance inflation factor*, ponecháno anglicky): L09 · sec-regrese-vif. |
| diagnostické grafy | diagnostic plots | L09 · sec-regrese-diagnostika | Názvy grafů z výstupu R zůstávají anglicky kurzivou: *Residuals vs Fitted*, *Q-Q Residuals*, *Scale-Location*, *Residuals vs Leverage*. |
| standardizované reziduum | standardized residual | L09 · sec-regrese-qq | U logistické regrese `rstandard(type = "deviance")` (typ vždy výslovně, výchozí se v R 4.6 změnil na Pearsonova) a sloupec `.std.resid` (L13 · sec-logit-vlivne, nepovinný blok v L13 · sec-logit-rezidua). |
| odlehlé pozorování | outlier | L09 · sec-regrese-vlivne | Pozorování s velkým reziduem. |
| leverage | leverage | L09 · sec-regrese-vlivne | Ponecháno anglicky, vysvětleno slovem „páka“. „Vliv“ je vyhrazen vlivným pozorováním. |
| vlivné pozorování | influential observation | L09 · sec-regrese-vlivne | |
| Cookova vzdálenost | Cook's distance | L09 · sec-regrese-vlivne | |
| parciální reziduum | partial residual | L09 · sec-regrese-car-rezidua | „Grafy parciálních reziduí“ (*component + residual plots*); *added-variable plots* se nepřekládají. |
| percentilový interval | percentile interval | L09 · sec-regrese-bootstrap | |
| sendvičový odhad | sandwich estimator (heteroskedasticity-consistent, HC) | L09 · sec-regrese-beta-hc | „Robustní směrodatné chyby“; varianta HC3. |
| analýza citlivosti | sensitivity analysis | L09 · sec-regrese-citlivost | |
| predikční interval | prediction interval | L09 · sec-regrese-intervaly | Odlišen od intervalu spolehlivosti pro průměr. |
| DFBETAS | DFBETAS | L09 · sec-regrese-dfbetas | Nepovinný oddíl. |

## Analýza rozptylu

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| *F*-test | *F*-test | L09 · sec-regrese-r2-princip | Test celého modelu. Jako srovnání dvou modelů v L11 · sec-anova-f-test; „celkový *F*-test“ v L11 · sec-anova-omnibus. |
| analýza rozptylu | analysis of variance (ANOVA) | L11 · sec-anova-linearni-model | V nadpisech i zkratka ANOVA. „Jednofaktorová“ (L11 · sec-anova-jednofaktorova) a „faktoriální“ (L11 · sec-anova-model-helma). |
| faktor (v analýze rozptylu) | factor | L11 · sec-anova-design | Kategoriální nezávislá proměnná; její hodnoty jsou „úrovně“. |
| jednotka pozorování | unit of observation | L11 · sec-anova-design | L04 píše „pozorovací jednotka“. |
| buňky designu | design cells | L11 · sec-anova-vyvazenost | Kombinace úrovní faktorů. |
| vyvážený design | balanced design | L11 · sec-anova-vyvazenost | Opakem je „nevyvážený design“. |
| odmocninová transformace | square-root transformation | L11 · sec-anova-odmocnina | Tamtéž „zpětný převod“ na původní jednotky a „odmocninová škála“. |
| indikátorové proměnné | dummy variables | L11 · sec-anova-indikatory | Poprvé zmíněny v nepovinné poznámce L04 · sec-struktury-faktory („indikátorové neboli *dummy* proměnné“). |
| referenční kategorie | reference category | L11 · sec-anova-indikatory | Rovněž poprvé v L04 · sec-struktury-faktory. |
| reziduální součet čtverců | residual sum of squares | L11 · sec-anova-f-test | Ve výstupu `RSS`. |
| průměrné čtverce | mean squares | L11 · sec-anova-vozidlo-test | |
| η² | eta squared | L11 · sec-anova-velikost-ucinku | Čte se „éta kvadrát“. „Parciální“ a „neparciální“ η²: L11 · sec-anova-velikosti. |
| ω² | omega squared | L11 · sec-anova-velikost-ucinku | Čte se „omega kvadrát“. |
| Welchova ANOVA | Welch's ANOVA | L11 · sec-anova-welch | |
| post hoc testy | post hoc tests | L11 · sec-anova-omnibus | |
| plánované kontrasty | planned contrasts | L11 · sec-anova-omnibus | Kontrast se zadává „vahami“ (cvičení 4). Jako číselné proměnné přímo v modelu: L12 · sec-moderace-proc-kontrasty. |
| hlavní efekt | main effect | L11 · sec-anova-model-helma | |
| interakce | interaction | L11 · sec-anova-model-helma | Poprvé v nepovinném rozšíření závěrečné úlohy L09 · sec-regrese-samostatne. |
| sekvenční testy | sequential tests (type I) | L11 · sec-anova-sekvencni | |
| součty čtverců typu III | type III sums of squares | L11 · sec-anova-joint-tests | Též „testy typu III“. |
| odhadnuté marginální průměry | estimated marginal means (EMM) | L11 · sec-anova-emm-bunky | Krátce „odhadnuté průměry“. |
| podmíněný efekt | simple effect | L11 · sec-anova-efekt-helmy | Český termín není doslovným překladem anglického. U spojitého moderátoru: L12 · sec-moderace-podminene. |
| Holmova korekce | Holm correction | L11 · sec-anova-holm | Srovnána s Bonferroniho korekcí. |
| autokorelace | autocorrelation | L11 · sec-anova-bloky | |
| Durbinův–Watsonův test | Durbin–Watson test | L11 · sec-anova-dw | Poprvé zmíněn v L09 · sec-regrese-predpoklady. |
| Neweyho–Westův odhad | Newey–West estimator (HAC) | L11 · sec-anova-nw | Nepovinný oddíl. |

## Moderace

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| moderace | moderation | L12 · sec-moderace-pojem | Efekt jedné proměnné závisí na hodnotě jiné; v modelu ji vyjadřuje součin proměnných, tedy „interakce“ (L11). Kniha ji odlišuje od mediace, kterou jen zmiňuje. |
| moderátor | moderator | L12 · sec-moderace-pojem | Proměnná, na jejíž hodnotě efekt závisí. Která proměnná je moderátorem, plyne z teorie a designu; interakce je symetrická. |
| hlavní prediktor | focal predictor | L12 · sec-moderace-pojem | Proměnná, jejíž efekt nás zajímá především. Anglický ekvivalent kniha neuvádí. Nezaměňovat s „hlavním efektem“ (L11). |
| kód (kontrastu) | contrast code | L12 · sec-moderace-kody | Hodnota, kterou má skupina v číselné proměnné kontrastu (například −2/3, 1/3, 1/3). Liší se od „vah“ zadávaných funkci `contrast()`: L12 · sec-moderace-smernice („Váhy nejsou kódy“). |
| směrnice ve skupině | simple slope | L12 · sec-moderace-smernice | Směrnice moderátoru v jedné skupině, počítaná funkcí `emtrends()`. Kniha používá opis („směrnice vnímaného sexismu v každé skupině“), ne termín „podmíněná směrnice“. |
| Johnsonův–Neymanův interval | Johnson–Neyman interval | L12 · sec-moderace-jn-princip | Rozmezí hodnot moderátoru ohraničené hodnotami, na kterých se efekt mění ze statisticky nevýznamného na významný; efekt může být významný mimo rozmezí i uvnitř něj. Přídavné jméno „Johnsonův–Neymanův“ s pomlčkou, hranice „Johnsonovy–Neymanovy“. |
| oblast významnosti | region of significance | L12 · sec-moderace-jn-princip | Hodnoty moderátoru, pro které je efekt statisticky významný. |
| efekt stropu | ceiling effect | L09 · sec-regrese-rvf | Odpovědi u horního okraje škály omezují rezidua shora. Jako pojem (tučně) v L12 · sec-moderace-rezidua. Varianta „stropový efekt“ se nepoužívá. |
| nepodstatná multikolinearita | nonessential multicollinearity | L12 · sec-moderace-vif | Korelace součinu s jeho složkami daná polohou nuly moderátoru; centrování ji odstraní, model se nemění. |
| podstatná multikolinearita | essential multicollinearity | L12 · sec-moderace-vif | Multikolinearita, která zůstává po centrování: skutečná souvislost prediktorů a korelace součinu se složkami daná nesouměrným rozdělením. VIF centrovaného modelu ukazuje jen ji. |
| standardizace vybraných proměnných | selective standardization | L12 · sec-moderace-beta-vyber | Standardizují se jen spojité proměnné (zde závislá proměnná a moderátor) a součin se vytvoří až z nich; kódy kontrastů a kategorie zůstávají v původních jednotkách. Funkce `betaselectr::lm_betaselect()`. |
| model polohy a měřítka | location-scale model | L12 · sec-moderace-variabilita-cteni | Model, který odhaduje zároveň průměr i rozptyl závislé proměnné, každý s vlastními prediktory (například GAMLSS); v knize jen zmíněn v nepovinném oddílu. |

## Logistická regrese

| Termín | Anglicky | Zavedeno | Poznámka |
|:---|:---|:---|:---|
| logistická regrese | logistic regression | L13 · sec-logit-logit | Model pro závislou proměnnou se dvěma hodnotami; odhaduje ji `glm()` s `family = binomial` (L13 · sec-logit-glm). |
| dichotomická proměnná | dichotomous (binary) variable | L13 · sec-logit-design | Proměnná se dvěma hodnotami. Nikoli „binární“. |
| depresivní symptomy, úzkostné symptomy | depressive symptoms, anxiety symptoms | L13 · sec-logit-studie | Pozitivní screening, ne diagnóza; kniha proto nepíše „deprese“ ani „úzkostná porucha“. Úrovně faktorů `ne` a `ano`. |
| analýza úplných případů | complete-case analysis | L13 · sec-logit-chybejici-souvislosti | Vyřazení pozorování s chybějící hodnotou některé proměnné modelu; zbylí tvoří „analytický vzorek“ (L13 · sec-logit-analyza). Vícenásobná imputace je jen zmíněna. |
| šance | odds | L13 · sec-logit-vypocet | Podíl *p* / (1 − *p*). Nezaměňovat s pravděpodobností; v L13 se slovo používá jen v tomto technickém významu. |
| poměr šancí | odds ratio | L13 · sec-logit-or | Zkratka *OR*. Protějškem je „poměr pravděpodobností“ (relativní riziko), který kniha počítá jen pro srovnání. |
| relativní riziko | relative risk, risk ratio | L13 · sec-logit-or | Poměr pravděpodobností jevu ve dvou skupinách; v epidemiologii se pravděpodobnost jevu nazývá riziko. Zkratka *RR*. |
| adjustovaný poměr šancí | adjusted odds ratio | L13 · sec-logit-koeficienty | Při stejných hodnotách ostatních prediktorů; „neadjustovaný“ je z tabulky nebo z modelu s jediným prediktorem. Nikoli „upravený“ (stejně jako adjustované *R*²). |
| logit | logit, log-odds | L13 · sec-logit-logit | Přirozený logaritmus šance; škála, na které je model lineární. |
| logistická funkce | logistic function | L13 · sec-logit-logit | Převod logitu na pravděpodobnost, v R `plogis()`; opačný převod `qlogis()`. |
| metoda maximální věrohodnosti | maximum likelihood | L13 · sec-logit-logit | |
| zobecněný lineární model | generalized linear model (GLM) | L13 · sec-logit-glm | Jen jako vysvětlení názvu funkce `glm()`. |
| Waldův test | Wald test | L13 · sec-logit-summary | Test jednoho koeficientu (sloupec `z value`). |
| deviance | deviance | L13 · sec-logit-lr-test | Obdoba reziduálního součtu čtverců; ve výstupu *Null deviance* a *Residual deviance*. |
| test poměru věrohodností | likelihood-ratio test | L13 · sec-logit-lr-test | Srovnání vnořených modelů funkcí `anova()` s `test = "Chisq"`; zapisuje se jako χ²(*df*). Nikoli „test poměrem věrohodností“. |
| profilová věrohodnost | profile likelihood | L13 · sec-logit-tidy | Způsob výpočtu intervalů spolehlivosti v `tidy()`; jen zmíněna. |
| pseudo-*R*² | pseudo-*R*² | L13 · sec-logit-r2 | Souhrnné označení; kniha používá „Nagelkerkeho *R*²“ a „Tjurovo *R*²“ (koeficient diskriminace, L13 · sec-logit-rozlozeni). |
| predikovaná pravděpodobnost | predicted probability | L13 · sec-logit-skaly | Predikce převedená z logitu; intervaly se počítají v logitech (L13 · sec-logit-studenti). |
| klasifikační hranice | cut-off, threshold | L13 · sec-logit-klasifikacni-tabulka | Krátce „hranice“. |
| klasifikační tabulka | classification table, confusion matrix | L13 · sec-logit-klasifikacni-tabulka | Buňky: správně a falešně pozitivní, správně a falešně negativní. |
| senzitivita, specificita | sensitivity, specificity | L13 · sec-logit-klasifikacni-tabulka | |
| podíl správně zařazených | accuracy | L13 · sec-logit-klasifikacni-tabulka | Nikoli „přesnost“, která v knize označuje přesnost odhadu. |
| prediktivní hodnota pozitivního testu, prediktivní hodnota negativního testu | positive predictive value (PPV), negative predictive value (NPV) | L13 · sec-logit-klasifikacni-tabulka | „Testem“ je označení studenta modelem. Nikoli „pozitivní/negativní prediktivní hodnota“. Intervaly spolehlivosti ukazatelů: L13 · sec-logit-nejistota. |
| ROC křivka | receiver operating characteristic curve | L13 · sec-logit-roc | Na vodorovné ose „podíl falešně pozitivních“ (1 − specificita). |
| AUC | area under the curve | L13 · sec-logit-roc | Zkratka ponechána anglicky; „plocha pod křivkou“. |
| kalibrace | calibration | L13 · sec-logit-kalibrace | Shoda predikovaných pravděpodobností s pozorovanými podíly; odlišena od „rozlišení“ (*discrimination*). |
| deviační reziduum | deviance residual | L13 · sec-logit-lr-test | Odmocnina příspěvku k devianci se znaménkem podle skutečného výsledku; sloupec `.resid` z `augment()` u modelu z `glm()` (L13 · sec-logit-rezidua). |
| odezvové reziduum | response residual | L13 · sec-logit-rezidua | Rozdíl skutečnosti (0/1) a predikované pravděpodobnosti, `residuals(type = "response")`; v textu i „surové“. Nepovinný blok o druzích reziduí. |
| Pearsonovo reziduum | Pearson residual | L13 · sec-logit-rezidua | Odezvové reziduum dělené $\sqrt{\hat{p}(1-\hat{p})}$; součet čtverců je Pearsonova statistika $X^2$. Nepovinný blok. |
| pracovní reziduum | working residual | L13 · sec-logit-rezidua | Reziduum výpočtu IRLS na škále logitu; jen zmíněno. Nepovinný blok. |
| randomizované kvantilové reziduum | randomized quantile residual | L13 · sec-logit-rezidua | Krátce „kvantilové reziduum“, `statmod::qresid()`. Nepovinný blok. |
| rezidua po intervalech | binned residuals | L13 · sec-logit-binned | Průměrný rozdíl mezi skutečností a predikovanou pravděpodobností ve skupinách. |
| linearita v logitu | linearity in the logit | L13 · sec-logit-predpoklady | Ověření: L13 · sec-logit-linearita-intervaly a L13 · sec-logit-linearita-spline. |
| rozdělení do intervalů | binning | L13 · sec-logit-linearita-intervaly | V hlavním textu poprvé u kalibrace (L13 · sec-logit-kalibrace, `cut_number()`); u tepu v nepovinném bloku L13 · sec-logit-podily. |
| spline | spline | L13 · sec-logit-linearita-spline | Ponecháno anglicky („spline křivka“); odhaduje ji „zobecněný aditivní model“ (GAM), který kniha jen jmenuje. |
| separace | separation | L13 · sec-logit-vlivne | Skupina, ve které mají všichni stejnou hodnotu závislé proměnné; koeficient nelze odhadnout. Ukázka v nepovinném bloku. |
| Boxův–Tidwellův test | Box–Tidwell test | L13 · sec-logit-linearita-spline | Nepovinný blok. |

## Zápis a ustálené konvence

Konvence jsou odvozené z kapitol; u příkladů je uvedeno, odkud pocházejí.

**Čísla a statistické výsledky**

- V textu se píše desetinná čárka, v kódu a v hodnotách citovaných ve formátu kódu desetinná tečka. Pravidlo pro zápis výsledků formuluje L07 · sec-testy-cohen: „V češtině píšeme desetinnou čárku a hodnoty v závorkách oddělujeme středníkem.“
- *p*-hodnoty: „*p* = 0,53“, velmi malé hodnoty podle APA jako „*p* < 0,001“ (L07 · sec-testy-cohen: „Hodnotu *p* = 0,000976 zapisujeme podle APA jako *p* < 0,001“).
- Intervaly spolehlivosti: v zápisu výsledků zkratka CI, meze v hranatých závorkách oddělené středníkem, například „95% CI [0,06; 0,22]“ (L07 · sec-testy-cohen) nebo „*b* = 0,21, 95% CI [0,07; 0,36], β = 0,24“ (L09 · sec-regrese-zaver). Ve výkladu se píše „95% interval spolehlivosti“.
- Testové statistiky se stupni volnosti v závorce: „Welchův *t*(681,95) = 3,31, *p* < 0,001“ (L07 · sec-testy-cohen), „χ²(1) = 0,40, *p* = 0,53“ (L07 · sec-testy-zaver), „*F*(4, 115) = 12,09, *p* < 0,001“ (L09 · sec-regrese-zaver), „*F*(6, 2348) = 9,30, *p* < 0,001, η² = 0,023“ (L11 · sec-anova-zaver). Mají-li stupně volnosti desetinnou část, odděluje je středník: „*F*(6; 175,8) = 9,58“ (L11 · sec-anova-zaver).
- Popisné statistiky v závorce: „(*M* = 2,86; *SD* = 0,58; *n* = 442)“ (L07 · sec-testy-cohen). V běžném textu kolísá zápis mezi „(*SD* 0,58)“ v L07 a „(*SD* = 0,83)“ v L09 a L11.
- Statistické symboly psané latinkou jsou kurzivou: *M*, *SD*, *SE*, *n*, *p*, *t*, *F*, *W*, *r*, *d*, *b*, *R*², *sr*². Řecká písmena se kurzivou nepíší: α, β, η², ω², χ², σ. Ve zdroji lekcí 9 a 11 se horní index zapisuje jako `^2^`, v lekci 7 je u χ² použit přímo znak ².
- Tisíce odděluje v lekcích 2 až 7 mezera („336 776 řádků“, „1 000krát“), čtyřmístná čísla v lekcích 9 a 11 jsou bez mezery („5000krát“, „2355 předjetí“).
- Složená pojmenování: „*t*-test“, „*F*-test“, „*p*-hodnota“, „Q-Q graf“ a „z-skór“ se spojovníkem; testy se dvěma jmény s pomlčkou („Shapirův–Wilkův“, „Durbinův–Watsonův“, „Neweyho–Westův“).

**Kód, balíčky a funkce**

- Funkce se píší ve formátu kódu se závorkami (`filter()`), názvy objektů, sloupců a argumentů ve formátu kódu bez závorek.
- Funkce z balíčku, který skript nenačítá, se volá s předponou: obecně `balicek::funkce()` (L09 · sec-regrese-balicky), například `psych::alpha()` nebo `car::vif()`. Význam `::` vysvětluje L01 · sec-balicky.
- Názvy balíčků stojí v běžném textu většinou bez zvýraznění (dplyr, ggplot2); lekce 1 a 5 je častěji píší ve formátu kódu. Při zavedení nového balíčku ve větě „Nově použijeme…“ jsou tučně ve formátu kódu, například **`psych`** (lekce 6, 7, 9 a 11).
- Instalace balíčků je vždy v samostatném bloku s `eval: false` a s pokynem spustit ji jednorázově v konzoli; `library()` následuje v dalším bloku.
- Názvy panelů, nabídek a kláves RStudia jsou tučně: **Tools → Global Options**, **Ctrl + Enter**.
- Záměrně chybný kód má volbu `error: true` a text jej předem označí („záměrně chybné“, „záměrná chyba“). Očekávaná varování text výslovně oznamuje.
- Simulovaná a ručně vytvořená data jsou v textu tučně označena („uměle vytvořené pro výuku“, „fiktivní“); upravená skutečná data rovněž („Některé hodnoty jsou pro didaktické účely upraveny“).

**Opakující se oddíly**

- Každá výkladová kapitola začíná oddílem „Co se naučíte“ (cíle, předpoklady s odkazy na dřívější oddíly, povaha dat). Lekce 6, 7, 9 a 11 pokračují oddílem „Příprava projektu a dat“ s pododdíly „Soubory k této lekci“ nebo „Soubor k této lekci“, „Balíčky a načtení dat“ a „Alternativa: načtení dat z URL“; lekce 5 má obdobný oddíl „Příprava projektu a stažení dat“.
- Kapitoly s jednou souvislou analýzou (lekce 7, 9 a 11) končí oddíly v tomto pořadí: „Závěr analýzy“ (lekce 7) nebo „Zápis výsledků a závěr“ (lekce 9 a 11), „Závěrečná úloha: …“, „Rozhodnutí a jejich důvody“, „Časté potíže“, „Co si odnést“, „Zdroje a další procvičení“. Lekce 9 a 11 mají po přípravě dat oddíl „Kontext výzkumu“.
- Ostatní kapitoly končí oddíly „Časté potíže“ (tabulka projevu a kontroly), „Co si odnést“ a „Zdroje a další procvičení“. V lekcích 1 a 2 se poslední oddíl jmenuje „Doporučená četba“ a oddíl potíží „Časté potíže a co zkontrolovat“, respektive „Časté potíže při tvorbě grafů“.
- Lekce 7 vykládá každý test podle stejného schématu s tučnými návěštími: „K čemu slouží.“, „Princip.“, „Předpoklady.“, „Funkce v R.“, „Výstup.“, případně „Rozhodnutí.“ Lekce 9 popisuje diagnostické grafy návěštími „Co graf ukazuje:“, „Jaký předpoklad ověřuje:“, „Jak jej číst:“, „Co je problém:“ a „Co vidíme:“.

**Identifikátory a odkazy**

- Id oddílů se skládají z předpony `sec`, tématu kapitoly a označení oddílu, spojených spojovníkem. Témata: grafy (lekce 2), upravy (3), struktury (4), import (5), skory (6), testy (7), cteni (8), regrese (9), datacamp (10), anova (11), moderace (12), logit (13). Opakující se oddíly mají ustálená zakončení, například `sec-regrese-cile`, `sec-regrese-priprava`, `sec-regrese-data`, `sec-regrese-url`, `sec-regrese-samostatne`, `sec-regrese-rozhodnuti`, `sec-regrese-potize`, `sec-regrese-shrnuti` a `sec-regrese-zdroje`.
- Výjimky: první lekce má id bez tématu (`sec-projekt`, `sec-skript`, `sec-argumenty`, `sec-balicky`, `sec-samostatny-skript`), dvě id bez předpony (`specialni-znaky`, `nadpisy-skriptu`) a několik oddílů bez id. Ve druhé lekci nese téma jen část id (`sec-grafy-cile`, ale `sec-bodovy-graf`, `sec-vrstvy`, `sec-boxplot`).
- Popisky bloků kódu: v lekcích 1 a 2 popisné bez předpony (`prvni-prikaz`, `kontrola-dat`), od lekce 3 s číslem lekce (`l03-instalace`, `l03-balicky`, `l09-nacteni`, `l09-url-rds`); bloky řešení mají v popisku slovo reseni (`l03-reseni-houston`).
- Popisky bloků s grafem začínají předponou `fig` a každý graf má český titulek a alternativní text: `fig-prvni-body` (lekce 2), `fig-l03-hodiny`, `fig-l04-narocnost`, od lekce 6 s tématem kapitoly (`fig-skory-bodovy`, `fig-testy-vek`, `fig-regrese-rvf`, `fig-anova-raincloud`). Tabulky s titulkem mají id s předponou `tbl` (`tbl-regrese-promenne`, `tbl-anova-promenne`).
- Odkazy na oddíly: v lekcích 1 až 3 přímo `@sec-balicky`; od lekce 4 ve tvaru „oddíl `[-@sec-upravy-filter]`“ se slovem „oddíl“ v textu a s odkazem na kapitolu typu `[třetí lekce](lekce_03.qmd)`. Čísla kapitol, oddílů a obrázků se do textu ručně nevpisují.
- Širší tabulky jsou od lekce 5 uzavřeny v bloku `::: table-responsive`.

**Cvičení a řešení**

- Průběžná cvičení mají nadpis třetí úrovně s třídou `.exercise`, například `### Cvičení 1: Lety do Houstonu {.exercise}`; číslování začíná v každé kapitole od jedné. Lekce 1 a 2 obsahují navíc nečíslovaná „Procvičení: …“.
- Kapitolu uzavírá úloha s nadpisem druhé úrovně, například `## Závěrečná úloha: jen osobní auta {#sec-anova-samostatne .exercise}`; zadání většinou požaduje samostatný skript nebo postup spustitelný v nové relaci R.
- Řešení následuje bezprostředně pod zadáním ve sbaleném bloku `::: {.callout-note collapse="true" title="Ukázat řešení"}` a obsahuje celé řešení včetně slovního vysvětlení.
- U cvičení vycházejících z R4DS stojí pod zadáním věta s odkazem, například „Úloha inspirovaná R4DS, oddílem 2.5“ nebo „Vlastní zadání inspirované R4DS – …“.

## Nejednotnosti zjištěné při sestavování slovníku

Následující rozdíly mezi kapitolami slovník jen zaznamenává; neopravuje je. Sjednocení je samostatné redakční rozhodnutí a po něm se záznam z tohoto oddílu odstraní. Čísla řádků odpovídají zdrojům kapitol k 29. 11. 2026.

**Termíny**

| Pojem | Varianty a místa výskytu |
|:---|:---|
| pás spolehlivosti | „pásmo spolehlivosti“ (lekce 6, ř. 37 a nadpis na ř. 908) × „pás spolehlivosti“ (lekce 6, ř. 910, tučná definice; také lekce 7 a úvod knihy). |
| kategoriální proměnná | „kategorická proměnná“ (lekce 4, ř. 447 a 755) × „kategoriální“ (lekce 2, 4, 7 a 11). |
| skór | „skóre“ (lekce 1, ř. 364) × „skór“ (lekce 1, ř. 244, a celá lekce 6). |
| statisticky významný | „signifikantní“ (lekce 7, ř. 1016) × „statisticky významný“ (lekce 7, ř. 621, a jinde). |
| datový slovník | „dataset“ a samotné „codebook“ (lekce 5, ř. 650 a 910; lekce 6, ř. 20) × „datový slovník neboli *codebook*“ (lekce 5, ř. 449). |
| desetinný znak | „desetinný oddělovač“ (lekce 1, ř. 212) × „desetinný znak“ (lekce 5, ř. 123). |
| konec rozdělení | „konec“ i „chvost“ rozdělení v témže odstavci (lekce 7, ř. 360; lekce 11, ř. 246); „levým koncem“ (lekce 6, ř. 973) × „dlouhý chvost“ (lekce 9, ř. 234). |
| zešikmení | „zešikmené doleva“ (lekce 6, ř. 906; lekce 9, ř. 632) × „levostranné zešikmení“ (lekce 6, ř. 931; lekce 9, ř. 234). |
| jednotka pozorování | „pozorovací jednotka“ (lekce 4, ř. 1055) × „jednotka pozorování“ (lekce 11, ř. 116). |
| sloučení tabulek | „spojování tabulek“ (lekce 3, ř. 10) × „sloučení tabulek“ (lekce 10, ř. 11). |
| výběrové funkce | „výběrové funkce“ (lekce 3, ř. 325) × „pomocná funkce“ (lekce 3, ř. 338). |
| pracovní prostředí | „globální prostředí“ (lekce 1, ř. 44) × „pracovní prostředí“ (jinde v lekci 1). |

**Zápis**

- Oddělovač tisíců: mezera v lekcích 3 a 7 („336 776“, „1 000krát“) × bez mezery v lekcích 9 a 11 („5000krát“, „2355“).
- *SD* v závorce: „(*SD* 0,58“ v lekci 7 (ř. 377) × „(*SD* = …)“ v lekcích 9 a 11.
- *n* v titulcích grafů: „(n = 166)“ bez kurzivy v lekci 6 (ř. 729) × „(*n* = …)“ v lekcích 7 a 9.
- Názvy balíčků: ve formátu kódu v lekcích 1 a 5 × běžným písmem v lekcích 2 a 6 a dalších.
