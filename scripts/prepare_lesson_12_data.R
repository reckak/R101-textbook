# Příprava veřejného výukového souboru pro dvanáctou lekci (moderace), druhá analýza.
# Spouští se ručně z kořene projektu: Rscript --vanilla scripts/prepare_lesson_12_data.R
# Vyžaduje místní soubor data/raw/video_games.jasp, který se do Gitu neukládá,
# a balíčky DBI, RSQLite, jsonlite a tibble (viz scripts/read_jasp.R).
# Není součástí renderu ani studentského postupu.
#
# První datový soubor lekce, data/raw/Garcia_v5_2026.csv, se zveřejňuje beze změny
# a generátor nemá.

stopifnot(isTRUE(l10n_info()[["UTF-8"]]))

source("scripts/read_jasp.R", encoding = "UTF-8")

source_file <- "data/raw/video_games.jasp"
target_file <- "data/clean/videohry.rds"

# Identifikátor v JASP má smíšený typ (čísla i text) a RSQLite na to upozorní varováním;
# do výukového souboru se nepřebírá, takže varování potlačujeme jen pro tento sloupec.
original <- withCallingHandlers(
  read_jasp(source_file),
  warning = function(w) {
    if (grepl("Column_1_DBL.*mixed type", conditionMessage(w))) invokeRestart("muffleWarning")
  }
)

# Zdroj obsahuje tři měřené proměnné a pět sloupců dopočítaných v JASP
# (callous_cut, vg_cen, callous_cen, callous_21, vg_X_call). Ty lekce vytváří sama v R.
stopifnot(
  nrow(original) == 442L,
  identical(names(original),
            c("ID", "aggression", "video_games", "callous", "callous_cut",
              "vg_cen", "callous_cen", "callous_21", "vg_X_call")),
  !anyNA(original$aggression), !anyNA(original$video_games), !anyNA(original$callous)
)

videohry <- tibble::tibble(
  # Pořadové číslo řádku ve zdroji; původní identifikátor není jednotného typu.
  id = seq_len(nrow(original)),
  agresivita = as.numeric(original$aggression),
  videohry = as.numeric(original$video_games),
  bezcitnost = as.numeric(original$callous)
)

# Bez metadat JASP: žádné popisky ani místní cesty k souborům.
stopifnot(
  is.null(attr(videohry, "jasp")),
  all(vapply(videohry, function(x) is.null(attr(x, "label")) &&
               is.null(attr(x, "jasp_type")) && is.null(attr(x, "na_values")), logical(1))),
  range(videohry$agresivita) == c(9, 82),
  range(videohry$videohry) == c(1, 38),
  range(videohry$bezcitnost) == c(0, 43)
)

dir.create(dirname(target_file), recursive = TRUE, showWarnings = FALSE)
saveRDS(videohry, target_file)

# Kontrola po uložení: stejné hodnoty a pořadí řádků jako ve zdroji.
check <- readRDS(target_file)
stopifnot(
  identical(check, videohry),
  identical(check$agresivita, as.numeric(original$aggression)),
  identical(check$videohry, as.numeric(original$video_games)),
  identical(check$bezcitnost, as.numeric(original$callous))
)

# Je-li místně k dispozici i původní soubor SPSS, musí mít stejné hodnoty ve stejném pořadí.
sav_file <- "data/raw/Video Games.sav"
if (file.exists(sav_file) && requireNamespace("haven", quietly = TRUE)) {
  sav <- haven::zap_labels(haven::read_sav(sav_file))
  stopifnot(
    nrow(sav) == 442L,
    identical(as.numeric(sav$Aggress), check$agresivita),
    identical(as.numeric(sav$Vid_Game), check$videohry),
    identical(as.numeric(sav$CaUnTs), check$bezcitnost)
  )
  cat("Values match", sav_file, "\n")
}

cat("Written", target_file, "with", nrow(check), "rows and", ncol(check), "columns.\n")
