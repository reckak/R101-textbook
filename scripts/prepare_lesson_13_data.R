# Příprava veřejného výukového souboru pro třináctou lekci (logistická regrese).
# Spouští se ručně z kořene projektu: Rscript --vanilla scripts/prepare_lesson_13_data.R
# Vyžaduje místní soubor data/raw/Data_French_students.xls, který se do Gitu neukládá,
# a balíčky readxl a tibble. Není součástí renderu ani studentského postupu.
#
# Zdroj: Tran, A., Tran, L., Geghre, N., et al. (2018). Data from: Health assessment of French
# university students and risk factors associated with mental health disorders [Dataset]. Dryad.
# https://doi.org/10.5061/dryad.54qt7 (licence CC0 1.0)

stopifnot(isTRUE(l10n_info()[["UTF-8"]]))

source_file <- "data/raw/Data_French_students.xls"
target_file <- "data/clean/zdravi_studentu.rds"

original <- as.data.frame(
  readxl::read_excel(source_file, guess_max = 5000),
  check.names = FALSE
)
stopifnot(
  nrow(original) == 4184L, ncol(original) == 62L,
  is.numeric(original[["Heart rate (bpm)"]]),
  is.numeric(original[["Diastolic blood pressure (mmHg)"]]),
  is.numeric(original[["Systolic blood pressure (mmHg)"]])
)

# Překlad kategorií: kontroluje, že zdroj obsahuje přesně očekávané anglické hodnoty.
# Pořadí úrovní faktoru určuje pořadí položek slovníku; chybějící hodnoty zůstávají NA.
prelozit <- function(x, slovnik) {
  stopifnot(is.character(x), setequal(unique(x[!is.na(x)]), names(slovnik)))
  factor(unname(slovnik[x]), levels = unname(slovnik))
}
ne_ano <- c("no" = "ne", "yes" = "ano")

zdravi <- data.frame(
  id = seq_len(nrow(original)),
  pohlavi = prelozit(original[["Gender"]], c("male" = "muž", "female" = "žena")),
  # Neuspořádaný faktor, aby modely použily indikátorové proměnné, nikoli polynomické kontrasty.
  vek = prelozit(original[["Age (4 levels)"]], c(
    "less 18" = "méně než 18", "18" = "18", "19" = "19", "20 and more" = "20 a více"
  )),
  # Pořadí oborů podle tabulek článku (Tran et al., 2017).
  obor = prelozit(original[["Field of study"]], c(
    "sciences"                     = "přírodní vědy",
    "humanities"                   = "humanitní obory",
    "sports science"               = "sportovní vědy",
    "law and political sciences"   = "právo a politologie",
    "medicine and allied programs" = "lékařství a příbuzné obory",
    "other programs"               = "jiné obory"
  )),
  rocnik = prelozit(original[["Year of university"]], c(
    "first" = "první", "second" = "druhý", "third" = "třetí"
  )),
  poruchy_uceni = prelozit(original[["Learning disabilities"]], ne_ano),
  potize_zapamatovani = prelozit(original[["Difficulty memorizing lessons"]], ne_ano),
  spokojenost_s_podminkami = prelozit(original[["Satisfied with living conditions"]], ne_ano),
  financni_potize = prelozit(original[["Financial difficulties"]], ne_ano),
  nepravidelne_jidlo = prelozit(original[["Irregular rhythm of meals"]], ne_ano),
  # Hodnoty tlaku zůstávají v jednotkách zdroje (cmHg, ačkoli název sloupce ve zdroji uvádí mmHg);
  # převod na mmHg je součástí kontroly dat v lekci.
  tlak_systolicky = as.numeric(original[["Systolic blood pressure (mmHg)"]]),
  tlak_diastolicky = as.numeric(original[["Diastolic blood pressure (mmHg)"]]),
  tep = as.numeric(original[["Heart rate (bpm)"]]),
  uzkost = prelozit(original[["Anxiety symptoms"]], ne_ano),
  panika = prelozit(original[["Panic attack symptoms"]], ne_ano),
  deprese = prelozit(original[["Depressive symptoms"]], ne_ano)
)
zdravi <- tibble::as_tibble(zdravi)

dir.create(dirname(target_file), recursive = TRUE, showWarnings = FALSE)
saveRDS(zdravi, target_file)

# Kontrola po uložení: stejné hodnoty, četnosti a chybějící údaje jako ve zdroji, řádky v pořadí zdroje.
check <- readRDS(target_file)
ano <- function(x) sum(x == "ano", na.rm = TRUE)
# Křížová tabulka nové a původní proměnné má právě tolik neprázdných buněk, kolik má zdroj různých hodnot.
stejne_kategorie <- function(novy, puvodni) {
  krizeni <- table(novy, puvodni, useNA = "ifany")
  sum(krizeni > 0) == length(unique(puvodni))
}
stopifnot(
  identical(check, zdravi),
  nrow(check) == 4184L, ncol(check) == 16L,
  identical(check$id, seq_len(4184L)),
  identical(check$tep, as.numeric(original[["Heart rate (bpm)"]])),
  identical(check$tlak_diastolicky, as.numeric(original[["Diastolic blood pressure (mmHg)"]])),
  identical(check$tlak_systolicky, as.numeric(original[["Systolic blood pressure (mmHg)"]])),
  sum(is.na(check$tep)) == 386L,
  sum(is.na(check$tlak_diastolicky)) == 1073L,
  sum(is.na(check$tlak_systolicky)) == 1152L,
  sum(is.na(check$spokojenost_s_podminkami)) == 514L,
  sum(is.na(check[setdiff(names(check), c("tep", "tlak_diastolicky", "tlak_systolicky",
                                          "spokojenost_s_podminkami"))])) == 0L,
  # Každá česká úroveň odpovídá právě jedné anglické hodnotě zdroje.
  stejne_kategorie(check$pohlavi, original[["Gender"]]),
  stejne_kategorie(check$vek, original[["Age (4 levels)"]]),
  stejne_kategorie(check$obor, original[["Field of study"]]),
  stejne_kategorie(check$rocnik, original[["Year of university"]]),
  stejne_kategorie(check$spokojenost_s_podminkami, original[["Satisfied with living conditions"]]),
  identical(check$pohlavi == "žena", original[["Gender"]] == "female"),
  identical(check$deprese == "ano", original[["Depressive symptoms"]] == "yes"),
  identical(check$uzkost == "ano", original[["Anxiety symptoms"]] == "yes"),
  identical(check$panika == "ano", original[["Panic attack symptoms"]] == "yes"),
  identical(check$financni_potize == "ano", original[["Financial difficulties"]] == "yes"),
  identical(check$potize_zapamatovani == "ano", original[["Difficulty memorizing lessons"]] == "yes"),
  identical(check$nepravidelne_jidlo == "ano", original[["Irregular rhythm of meals"]] == "yes"),
  identical(check$poruchy_uceni == "ano", original[["Learning disabilities"]] == "yes"),
  # Četnosti shodné s článkem (Tran et al., 2017, tabulky 1 až 3).
  ano(check$deprese) == 528L, ano(check$uzkost) == 317L, ano(check$panika) == 43L,
  ano(check$financni_potize) == 26L, ano(check$potize_zapamatovani) == 81L,
  ano(check$nepravidelne_jidlo) == 1400L, ano(check$poruchy_uceni) == 23L,
  sum(check$pohlavi == "žena") == 2403L,
  identical(unname(c(table(check$obor))), c(697L, 622L, 221L, 491L, 1156L, 997L)),
  identical(unname(c(table(check$vek))), c(218L, 1503L, 1151L, 1312L)),
  identical(unname(c(table(check$rocnik))), c(3676L, 320L, 188L)),
  !is.ordered(check$vek), !is.ordered(check$rocnik),
  all(vapply(check, function(x) is.null(attr(x, "label")), logical(1)))
)
cat("Written", target_file, "with", nrow(check), "rows and", ncol(check), "columns.\n")
