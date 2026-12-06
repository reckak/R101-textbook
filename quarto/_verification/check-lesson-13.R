# Run from the project root in a separate Rscript --vanilla process.
lines <- readLines("quarto/lekce_13.qmd", encoding = "UTF-8")
starts <- which(grepl("^```\\{r\\}", lines))
chunks <- lapply(starts, function(start) {
  end <- start + which(lines[(start + 1):length(lines)] == "```")[1]
  text <- lines[(start + 1):(end - 1)]
  label <- sub("#\\| label: ", "", text[grepl("^#\\| label:", text)])
  stopifnot(length(label) == 1L)
  list(label = label, code = text[!grepl("^#\\|", text)],
       skip = any(text == "#| eval: false"),
       expected_error = any(text == "#| error: true"))
})
names(chunks) <- vapply(chunks, function(chunk) chunk$label, character(1))
stopifnot(!anyDuplicated(names(chunks)),
          !any(vapply(chunks, function(x) x$expected_error, logical(1))),
          identical(names(chunks)[vapply(chunks, function(x) x$skip, logical(1))],
                    c("l13-instalace", "l13-url-rds", "l13-url-download")))

# Package-build notes from the local R installation are allowed only where a package is first loaded.
loading_chunks <- c("l13-nacteni", "l13-tabulka", "l13-nagelkerke", "l13-roc", "l13-auc-ci", "l13-binned-residuals",
                    "fig-logit-linearita-spline", "fig-logit-kvantilova-rezidua", "l13-vif", "l13-reseni-samostatne")
grDevices::pdf(file = NULL)
for (chunk in chunks) {
  if (chunk$skip) next
  cat("\nCHUNK:", chunk$label, "\n")
  seen_warnings <- character()
  error <- tryCatch(withCallingHandlers({
    for (expression in parse(text = chunk$code)) {
      value <- withVisible(eval(expression, envir = .GlobalEnv))
      if (!value$visible) next
      # Printing ggplot objects builds and draws them, so plot warnings are checked too.
      print(value$value)
    }
    NULL
  }, warning = function(w) {
    seen_warnings <<- c(seen_warnings, conditionMessage(w))
    invokeRestart("muffleWarning")
  }), error = identity)
  if (inherits(error, "error")) stop("Unexpected error in ", chunk$label, ": ", conditionMessage(error))
  relevant <- if (chunk$label %in% loading_chunks) {
    seen_warnings[!grepl("was built under R version", seen_warnings, fixed = TRUE)]
  } else seen_warnings
  if (length(relevant)) stop("Unexpected warning in ", chunk$label, ": ", paste(relevant, collapse = "; "))
}
grDevices::dev.off()

near <- function(x, value, tol = 0.005) isTRUE(all(abs(x - value) < tol))
# Odds ratio with profile-likelihood interval and p-value for one term.
or <- function(model, term) {
  out <- broom::tidy(model, exponentiate = TRUE, conf.int = TRUE)
  unlist(out[out$term == term, c("estimate", "conf.low", "conf.high", "p.value")])
}
lr <- function(...) {
  out <- as.data.frame(anova(..., test = "Chisq"))
  list(df = out$Df[-1], chisq = out$Deviance[-1], p = out$`Pr(>Chi)`[-1], dev = out$`Resid. Dev`)
}
share <- function(x) mean(x == "ano")

# Source file: frequencies, units of blood pressure, extreme values.
surova <- readr::read_rds("data/clean/zdravi_studentu.rds")
dich <- c("uzkost", "financni_potize", "potize_zapamatovani", "nepravidelne_jidlo")
stopifnot(identical(dim(surova), c(4184L, 16L)),
          all(vapply(surova[c("deprese", dich)], function(x) identical(levels(x), c("ne", "ano")), logical(1))),
          !anyNA(surova[c("deprese", dich)]),
          sum(surova$deprese == "ano") == 528L, near(share(surova$deprese), 0.126, 0.0005),
          near(528 / 4184, 1 / 8, 0.002),
          identical(unname(colSums(surova[dich] == "ano")), c(317, 26, 81, 1400)),
          near(c(1400, 317, 81, 26) / 4184, c(0.335, 0.076, 0.019, 0.006), 0.0005),
          identical(range(surova$tep, na.rm = TRUE), c(40, 124)), median(surova$tep, na.rm = TRUE) == 73,
          identical(range(surova$tlak_diastolicky, na.rm = TRUE), c(4, 11)),
          identical(range(surova$tlak_systolicky, na.rm = TRUE), c(8, 17)),
          mean(surova$tlak_diastolicky %in% 5:8) / mean(!is.na(surova$tlak_diastolicky)) > 0.95,
          any(abs(surova$tlak_diastolicky - 6.4) < 1e-8, na.rm = TRUE),
          # The lesson converts diastolic pressure exactly once and leaves systolic pressure alone.
          isTRUE(all.equal(zdravi$tlak_diastolicky, surova$tlak_diastolicky * 10)),
          identical(zdravi$tlak_systolicky, surova$tlak_systolicky),
          identical(range(zdravi$tlak_diastolicky, na.rm = TRUE), c(40, 110)),
          near(mean(zdravi$tlak_diastolicky, na.rm = TRUE), 67.5, 0.05),
          mean(zdravi$tlak_diastolicky %in% c(50, 60, 70, 80)) / mean(!is.na(zdravi$tlak_diastolicky)) > 0.95,
          sum(zdravi$tep <= 45, na.rm = TRUE) == 12L, sum(zdravi$tep >= 115, na.rm = TRUE) == 7L,
          sum(zdravi$tlak_diastolicky <= 40, na.rm = TRUE) == 3L,
          sum(zdravi$tlak_diastolicky >= 100, na.rm = TRUE) == 6L)

# Missing values: counts, patterns, relation to the outcome and to the field of study.
chybi <- colSums(is.na(surova))
vzorce <- table(is.na(zdravi$tep), is.na(zdravi$tlak_diastolicky))
uplni <- tapply(zdravi$deprese == "ano", zdravi$uplny, mean)
test_uplni <- chisq.test(table(zdravi$uplny, zdravi$deprese), correct = FALSE)
obory <- sort(tapply(zdravi$uplny, zdravi$obor, mean), decreasing = TRUE)
stopifnot(identical(names(chybi)[chybi > 0],
                    c("spokojenost_s_podminkami", "tlak_systolicky", "tlak_diastolicky", "tep")),
          identical(unname(chybi[chybi > 0]), c(514, 1152, 1073, 386)),
          near(c(386, 1073, 1152, 514) / 4184, c(0.092, 0.256, 0.275, 0.123), 0.0005),
          identical(c(vzorce), c(3001L, 110L, 797L, 276L)), near(3001 / 4184, 0.717, 0.0005),
          110 + 797 + 276 == 1183, 1183 / 4184 > 0.25,
          identical(zdravi$uplny, !is.na(zdravi$tep) & !is.na(zdravi$tlak_diastolicky)),
          near(uplni[["TRUE"]], 0.132, 0.0005), near(uplni[["FALSE"]], 0.112, 0.0005),
          near(tapply(zdravi$uzkost == "ano", zdravi$uplny, mean), 0.076, 0.0005),
          near(tapply(zdravi$pohlavi == "žena", zdravi$uplny, mean), c(0.554, 0.582), 0.0005),
          near(test_uplni$statistic, 2.84), test_uplni$parameter == 1, near(test_uplni$p.value, 0.092, 0.0005),
          names(obory)[1] == "humanitní obory", near(obory[[1]], 0.826, 0.0005),
          names(obory)[length(obory)] == "jiné obory", near(obory[[length(obory)]], 0.638, 0.0005))

# Analytic sample, z-scores and descriptives.
stopifnot(nrow(analyza) == 3001L, !anyNA(analyza[c("tep", "tlak_diastolicky")]),
          sum(analyza$deprese == "ano") == 395L, near(share(analyza$deprese), 0.132, 0.0005),
          near(c(mean(analyza$tep_z), mean(analyza$tlak_z)), 0, 1e-12),
          near(c(sd(analyza$tep_z), sd(analyza$tlak_z)), 1, 1e-12),
          near(mean(analyza$tep), 73.6, 0.05), near(sd(analyza$tep), 11.0, 0.05),
          near(mean(analyza$tlak_diastolicky), 67.3, 0.05), near(sd(analyza$tlak_diastolicky), 9.4, 0.05),
          near(tapply(analyza$tep, analyza$deprese, mean), c(73.8, 72.6), 0.05),
          near(tapply(analyza$tlak_diastolicky, analyza$deprese, mean), c(67.2, 68.4), 0.05),
          near((73.8 - 72.6) / 11.0, 0.1, 0.02), near((68.4 - 67.2) / 9.4, 0.1, 0.03),
          near(cor(analyza$tep, analyza$tlak_diastolicky), 0.24),
          identical(analyza$deprese_01, as.integer(analyza$deprese == "ano")))

# Groups by anxiety symptoms and memory difficulties used to colour the plots.
kombinace_deprese <- table(analyza$kombinace, analyza$deprese)
stopifnot(identical(levels(analyza$kombinace), names(barvy_kombinace)),
          identical(as.integer(table(analyza$kombinace)), c(2732L, 42L, 207L, 20L)),
          identical(as.integer(kombinace_deprese[, "ano"]), c(269L, 25L, 87L, 14L)),
          sum(kombinace_deprese[-1, "ano"]) == 126L, sum(kombinace_deprese[-1, "ne"]) == 143L)

# Exercise 1: systolic pressure.
syst <- surova$tlak_systolicky * 10
oba <- table(is.na(surova$tlak_systolicky), is.na(surova$tlak_diastolicky))
stopifnot(identical(range(syst, na.rm = TRUE), c(80, 170)), near(mean(syst, na.rm = TRUE), 114, 0.5),
          identical(c(oba), c(2650L, 461L, 382L, 691L)),
          sum(complete.cases(surova[c("tep", "tlak_diastolicky", "tlak_systolicky")])) == 2545L,
          3001 - 2545 == 456)

# Shares of students with depressive symptoms by predictor and by heart-rate quarter.
p_ano <- podily[podily$hodnota == "ano", ]
p_ne <- podily[podily$hodnota == "ne", ]
ctvrtiny <- tapply(analyza$deprese == "ano", ggplot2::cut_number(analyza$tep, n = 4), mean)
se_ano <- sqrt(p_ano$podil * (1 - p_ano$podil) / p_ano$n)
stopifnot(identical(p_ano$prediktor, c("financni_potize", "nepravidelne_jidlo", "potize_zapamatovani", "uzkost")),
          identical(p_ano$n[c(1, 3, 4)], c(20L, 62L, 227L)), identical(p_ano$s_depresi[c(1, 3, 4)], c(13L, 39L, 101L)),
          near(p_ano$podil, c(0.65, 0.153, 0.629, 0.445), 0.0005),
          near(p_ne$podil, c(0.128, 0.121, 0.121, 0.106), 0.0005),
          near(p_ano$podil[c(1, 3, 4)] - 1.96 * se_ano[c(1, 3, 4)], c(0.44, 0.51, 0.38)),
          near(p_ano$podil[c(1, 3, 4)] + 1.96 * se_ano[c(1, 3, 4)], c(0.86, 0.75, 0.51)),
          "(65,74]" %in% names(ctvrtiny), near(ctvrtiny, c(0.14, 0.14, 0.12, 0.12)),
          inherits(try(ggplot2::cut_number(analyza$tlak_diastolicky, n = 4), silent = TRUE), "try-error"))

# Diastolic pressure rounded to tens.
tlak_desitky <- round(analyza$tlak_diastolicky, digits = -1)
n_desitky <- table(tlak_desitky)
p_desitky <- tapply(analyza$deprese == "ano", tlak_desitky, mean)
stretd <- c("50", "60", "70", "80", "90")
stopifnot(identical(names(n_desitky), c("40", "50", "60", "70", "80", "90", "100", "110")),
          identical(as.integer(n_desitky[stretd]), c(225L, 1058L, 1069L, 587L, 54L)),
          near(p_desitky[stretd], c(0.111, 0.116, 0.138, 0.150, 0.167), 0.0006),
          near(p_desitky[["90"]] - p_desitky[["50"]], 0.06, 0.005),
          all(n_desitky[c("40", "100", "110")] %in% 2:3),
          near(p_desitky[c("40", "100", "110")], c(1 / 3, 2 / 3, 0), 1e-8))

# Probability, odds and odds ratio from the contingency table; exercise 2.
tab <- table(analyza$potize_zapamatovani, analyza$deprese)
tab_u <- table(analyza$uzkost, analyza$deprese)
su <- prop.table(tab_u, 1)[, "ano"]
stopifnot(identical(c(tab), c(2583L, 23L, 356L, 39L)), identical(as.integer(rowSums(tab)), c(2939L, 62L)),
          near(sance$pravdepodobnost, c(0.121, 0.629), 0.0005), near(sance$sance, c(0.138, 1.70), 0.005),
          near(c(356 / 2583, 39 / 23), sance$sance, 1e-12), near(1 / sance$sance[1], 7, 0.3),
          near(sance$pravdepodobnost[2] / sance$pravdepodobnost[1], 5.19),
          near(sance$sance[2] / sance$sance[1], 12.3, 0.05),
          near(c(0.1, 0.2, 0.5, 0.8, 0.9) / (1 - c(0.1, 0.2, 0.5, 0.8, 0.9)), c(0.11, 0.25, 1, 4, 9)),
          identical(c(tab_u), c(2480L, 126L, 294L, 101L)), near(su, c(0.106, 0.445), 0.0005),
          near(su / (1 - su), c(0.119, 0.802), 0.0005), near(su[2] / su[1], 4.20),
          near(c(2583 / 2939, 356 / 2939, 23 / 62, 39 / 62, 395 / 3001), c(0.879, 0.121, 0.371, 0.629, 0.132), 0.0005),
          near((su[2] / (1 - su[2])) / (su[1] / (1 - su[1])), 6.76),
          isTRUE(all.equal(sance_uzkost$sance, unname(su / (1 - su)))))

# Linear model as a warning, the logistic function, one-predictor models and exercise 3.
stopifnot(near(predict(model_linearni, newdata = student_vse), 1.16),
          near(plogis(c(-2, 0, 2)), c(0.12, 0.5, 0.88)), near(qlogis(c(0.1, 0.5, 0.9)), c(-2.197, 0, 2.197), 0.001),
          near(plogis(1) - plogis(0), 0.23), near(plogis(4) - plogis(3), 0.03),
          identical(levels(analyza$deprese), c("ne", "ano")),
          near(coef(model_zapamatovani), c(-1.98, 2.51)), near(exp(coef(model_zapamatovani)), c(0.138, 12.3), 0.05),
          near(exp(coef(model_zapamatovani))[1], 0.138, 0.0005), near(0.138 * 12.3, 1.70),
          near(plogis(-1.98), 0.121, 0.0005), near(plogis(-1.98 + 2.51), 0.629, 0.0006),
          abs(plogis(-1.98 + 2.51) - 39 / 62) > 0.00005,
          near(plogis(sum(coef(model_zapamatovani))), 39 / 62, 1e-8),
          near(coef(model_jidlo), c(-1.98, 0.269), 0.005), near(exp(coef(model_jidlo)), c(0.138, 1.31)),
          near(plogis(cumsum(coef(model_jidlo))), c(0.121, 0.153), 0.0005))

# Model 1: coefficients, deviance, likelihood-ratio test, odds ratios and exercise 4.
s1 <- summary(model_1)
lr1 <- lr(model_0, model_1)
student <- function(i) prispevky[prispevky$id == i, ]
znamenko <- ifelse(prispevky$deprese == "ano", 1, -1)
stopifnot(all(c(1, 12, 211, 3, 3068, 511) %in% prispevky$id),
          near(c(student(211)$.fitted, student(211)$p_skutecneho, student(211)$prispevek), c(0.073, 0.927, 0.15), 0.006),
          student(211)$deprese == "ne", student(211)$tep > quantile(analyza$tep, 0.9),
          student(511)$deprese == "ano",
          near(c(student(511)$.fitted, student(511)$prispevek), c(0.080, 5.05), c(0.0006, 0.006)),
          student(511)$prispevek / student(211)$prispevek > 30,
          near(max(prispevky$.fitted[prispevky$deprese == "ano"]), 0.20, 0.0015),
          near(sum(prispevky$prispevek), deviance(model_1), 1e-6),
          near(sum(-2 * log(ifelse(analyza$deprese == "ano", p_vzorek, 1 - p_vzorek))), model_1$null.deviance, 1e-6),
          near(znamenko * sqrt(prispevky$prispevek), unname(residuals(model_1, type = "deviance")), 1e-8),
          near(model_1$null.deviance - deviance(model_1), 13.3, 0.05))
stopifnot(near(coef(model_1), c(-1.90, -0.156, 0.166), 0.0015),
          near(s1$coefficients[2:3, "Pr(>|z|)"], c(0.006, 0.003), 0.0005),
          near(c(s1$null.deviance, s1$deviance), c(2337.5, 2324.2), 0.05), model_1$iter == 4L,
          near(lr1$chisq, 13.31), lr1$df == 2, near(lr1$p, 0.001, 0.0005),
          near(plogis(coef(model_0)), 0.132, 0.0005),
          near(exp(coef(model_1))[1], 0.149, 0.0005),
          near(or(model_1, "tep_z")[1:3], c(0.855, 0.765, 0.956), 0.0006),
          near(or(model_1, "tlak_z")[1:3], c(1.18, 1.06, 1.32)),
          near(plogis(-1.90 - 0.156 * c(-2, 0, 2)), c(0.17, 0.13, 0.10)),
          near(mean(analyza$tep) + c(-2, 2) * sd(analyza$tep), c(52, 96), 0.5),
          near(or(model_10, "tep_10")[1:3], c(0.868, 0.784, 0.960), 0.0006),
          near(or(model_10, "tlak_10")[1:3], c(1.19, 1.06, 1.34)),
          near(deviance(model_10), deviance(model_1), 1e-8), near(deviance(model_10), 2324.2, 0.05),
          near(or(model_10, "tep_10")[4], or(model_1, "tep_z")[4], 1e-10),
          near(or(model_10, "tlak_10")[4], or(model_1, "tlak_z")[4], 1e-10),
          isTRUE(all.equal(fitted(model_10), fitted(model_1))),
          near(exp(coef(model_10))[1], 0.129, 0.0005))

# Model 2: block test, pseudo-R2, adjusted odds ratios, overlap of predictors, exercise 5.
lr2 <- lr(model_0, model_1, model_2)
prekryv <- function(by) vapply(c("uzkost", "financni_potize", "potize_zapamatovani", "nepravidelne_jidlo"),
                               function(v) tapply(analyza[[v]] == "ano", analyza[[by]], mean), numeric(2))
pz <- prekryv("potize_zapamatovani")
pf <- prekryv("financni_potize")
stopifnot(near(lr2$chisq, c(13.31, 232.48)), all(lr2$df == c(2, 4)), lr2$p[2] < 0.001,
          near(lr2$dev[3], 2091.8, 0.05), nobs(model_0) == 3001L, nobs(model_1) == 3001L, nobs(model_2) == 3001L,
          near(performance::r2_nagelkerke(model_1), 0.008, 0.0005),
          near(performance::r2_nagelkerke(model_2), 0.145, 0.0005),
          near(or(model_2, "potize_zapamatovaniano")[1:3], c(8.91, 5.08, 15.9), c(0.005, 0.005, 0.05)),
          near(or(model_2, "financni_potizeano")[1:3], c(6.51, 2.27, 19.5), c(0.005, 0.005, 0.05)),
          near(19.5 / 2.27, 9, 0.5),
          near(or(model_2, "uzkostano")[1:3], c(6.21, 4.56, 8.42)),
          near(or(model_2, "nepravidelne_jidloano"), c(1.26, 1.00, 1.60, 0.048), c(0.005, 0.005, 0.005, 0.0005)),
          or(model_2, "nepravidelne_jidloano")[2] > 1,
          near(or(model_2, "tep_z")[1], 0.82), near(or(model_2, "tlak_z")[1], 1.21),
          near(exp(coef(model_2))[1], 0.098, 0.0005), near(plogis(coef(model_2)[1]), 0.089, 0.0006),
          near(pz["ano", c("uzkost", "financni_potize", "nepravidelne_jidlo")], c(0.323, 0.048, 0.419), 0.0005),
          near(pz["ne", c("uzkost", "financni_potize", "nepravidelne_jidlo")], c(0.070, 0.006, 0.332), 0.0005),
          near(or(model_finance, "financni_potizeano")[1:3], c(12.6, 5.14, 33.8), c(0.05, 0.005, 0.05)),
          near(pf["ano", c("uzkost", "potize_zapamatovani", "nepravidelne_jidlo")], c(0.5, 0.15, 0.5), 1e-8),
          near(pf["ne", c("uzkost", "potize_zapamatovani", "nepravidelne_jidlo")], c(0.073, 0.020, 0.333), 0.0005),
          sum(analyza$financni_potize == "ano") == 20L)

# Predicted probabilities: profiles, three students, interval on the logit scale, emmeans.
pp <- broom::augment(model_2, newdata = profily, type.predict = "response")
ne <- pp$.fitted[pp$uzkost == "ne"]
ano <- pp$.fitted[pp$uzkost == "ano"]
st <- broom::augment(model_2, newdata = studenti, type.predict = "link", se_fit = TRUE)
naivni <- predict(model_2, newdata = studenti, type = "response", se.fit = TRUE)
kr <- function(z, u) krivka$prob[abs(krivka$tep_z - z) < 1e-8 & krivka$uzkost == u]
emm_prumer <- as.data.frame(emmeans::emmeans(model_2, ~ uzkost, type = "response"))
emm_at <- as.data.frame(emmeans::emmeans(model_2, ~ uzkost, type = "response",
                                         at = list(financni_potize = "ne", potize_zapamatovani = "ne",
                                                   nepravidelne_jidlo = "ne")))
stopifnot(identical(pp$tep_z, c(-2, -2, 0, 0, 2, 2)),
          near(ne, c(0.127, 0.089, 0.062), 0.0006), near(ano, c(0.475, 0.379, 0.291), 0.0006),
          near((ano - ne)[c(1, 3)], c(0.35, 0.23)), near((ano / ne)[c(1, 3)], c(3.7, 4.7), 0.05),
          near((ano / (1 - ano)) / (ne / (1 - ne)), 6.21),
          near(plogis(st$.fitted), c(0.089, 0.379, 0.978), 0.0006),
          near(plogis(st$.fitted - 1.96 * st$.se.fit), c(0.078, 0.313, 0.930), 0.0006),
          near(plogis(st$.fitted + 1.96 * st$.se.fit), c(0.103, 0.449, 0.993), 0.0006),
          near(naivni$fit[3] + c(-1.96, 1.96) * naivni$se.fit[3], c(0.952, 1.004), 0.0006),
          near(M_tep + c(-3, 4.5) * SD_tep, c(41, 123), 0.5), identical(range(analyza$tep), c(40, 124)),
          near(c(kr(-3, "ano"), kr(0, "ano"), kr(4.5, "ano")), c(0.52, 0.38, 0.20), 0.006),
          near(c(kr(-3, "ne"), kr(0, "ne"), kr(4.5, "ne")), c(0.15, 0.09, 0.04), 0.006),
          all(c("prob", "asymp.LCL", "asymp.UCL") %in% names(krivka)),
          near(emm_prumer$prob, c(0.457, 0.839), 0.0006), near(emm_at$prob[1], 0.089, 0.0006))

# Model 3: motivation, interaction test, conditional odds ratios and probability differences.
bunky <- aggregate(cbind(pozorovano = deprese_01, m2 = fitted(model_2), m3 = fitted(model_3)) ~
                     potize_zapamatovani + uzkost, data = analyza, FUN = mean)
n_bunky <- c(table(analyza$potize_zapamatovani, analyza$uzkost))
lr3 <- lr(model_2, model_3)
e3 <- as.data.frame(emm_3)
or3 <- as.data.frame(summary(pairs(emm_3, reverse = TRUE), infer = TRUE))
rd3 <- as.data.frame(summary(pairs(emmeans::regrid(emm_3), reverse = TRUE), infer = TRUE))
stopifnot(identical(n_bunky, c(2732L, 42L, 207L, 20L)),
          near(bunky$pozorovano, c(0.099, 0.595, 0.420, 0.70), 0.0006),
          near(bunky$m2, c(0.100, 0.517, 0.404, 0.864), 0.0006), near(6.21 * 8.91, 55, 0.5),
          sum(analyza$deprese[analyza$uzkost == "ano" & analyza$potize_zapamatovani == "ano"] == "ano") == 14L,
          near(bunky$m3, bunky$pozorovano, 1e-6),
          near(lr3$chisq, 5.04), lr3$df == 1, near(lr3$p, 0.025, 0.0005),
          near(performance::r2_nagelkerke(model_3), 0.148, 0.0005), length(coef(model_3)) == 8L,
          near(or(model_3, "potize_zapamatovaniano")[1:3], c(12.5, 6.66, 24.1), c(0.05, 0.005, 0.05)),
          near(or(model_3, "uzkostano")[1:3], c(6.73, 4.92, 9.19)),
          near(or(model_3, "uzkostano:potize_zapamatovaniano"), c(0.235, 0.072, 0.824, 0.019), 0.0006),
          near(12.5 * 0.235, 2.9, 0.05), near(1 / 0.072, 14, 0.2),
          near(or(model_3, "tep_z")[1:3], c(0.82, 0.73, 0.92)), near(or(model_3, "tlak_z")[1:3], c(1.20, 1.07, 1.35)),
          near(or(model_3, "financni_potizeano")[1:3], c(6.51, 2.27, 19.6), c(0.005, 0.005, 0.05)),
          near(or(model_3, "nepravidelne_jidloano")[1:3], c(1.26, 0.99, 1.59)),
          near(e3$prob, c(0.0885, 0.549, 0.3955, 0.658), 0.0006),
          near(c(e3$asymp.LCL[2], e3$asymp.UCL[2]), c(0.39, 0.70)),
          near(c(e3$asymp.LCL[4], e3$asymp.UCL[4]), c(0.42, 0.84)),
          near(or3$odds.ratio, c(12.5, 2.95), c(0.05, 0.005)),
          near(or3$asymp.LCL, c(6.62, 1.06)), near(or3$asymp.UCL, c(23.7, 8.19), c(0.05, 0.005)),
          near(rd3$estimate, c(0.46, 0.26)), near(rd3$asymp.LCL, c(0.30, 0.03)), near(rd3$asymp.UCL, c(0.62, 0.49)))

# Exercise 6: the student with all four difficulties under models 2 and 3.
v2 <- broom::augment(model_2, newdata = student_vse, type.predict = "link", se_fit = TRUE)
v3 <- broom::augment(model_3, newdata = student_vse, type.predict = "link", se_fit = TRUE)
vsichni_ctyri <- analyza[analyza$financni_potize == "ano" & analyza$potize_zapamatovani == "ano" &
                           analyza$nepravidelne_jidlo == "ano" & analyza$uzkost == "ano", ]
stopifnot(near(c(v2$.fitted, v3$.fitted), c(3.79, 2.74)), v3$.se.fit > v2$.se.fit,
          near(plogis(v2$.fitted + c(0, -1.96, 1.96) * v2$.se.fit), c(0.978, 0.930, 0.993), 0.0006),
          near(plogis(v3$.fitted + c(0, -1.96, 1.96) * v3$.se.fit), c(0.940, 0.786, 0.985), 0.0006),
          nrow(vsichni_ctyri) == 1L, vsichni_ctyri$deprese == "ano")

# Classification: distribution of predictions, table at 0.5, ROC, other thresholds, calibration.
prumery <- tapply(predikce$.fitted, predikce$deprese, mean)
mediany <- tapply(predikce$.fitted, predikce$deprese, median)
kt <- table(predikce$deprese, predikce$predikce_05)
auc <- yardstick::roc_auc(predikce, truth = deprese, .fitted, event_level = "second")$.estimate
auc_spatne <- yardstick::roc_auc(predikce, truth = deprese, .fitted)$.estimate
oznaceni <- predikce$.fitted >= hranice_80$.threshold
horni_desetina <- as.integer(ggplot2::cut_number(predikce$.fitted, n = 10)) == 10L
rizikovi <- analyza$uzkost == "ano" | analyza$potize_zapamatovani == "ano" | analyza$financni_potize == "ano"
nad_podilem <- predikce$.fitted > podil_deprese
stopifnot(near(prumery, c(0.116, 0.234), 0.0006), near(mediany, c(0.098, 0.119), 0.0006),
          near(as.numeric(performance::r2_tjur(model_3)), 0.118, 0.0006),
          near(prumery[["ano"]] - prumery[["ne"]], as.numeric(performance::r2_tjur(model_3)), 1e-8),
          identical(c(kt[, c("ne", "ano")]), c(2575L, 345L, 31L, 50L)),
          near(50 / 395, 0.127, 0.0005), near(2575 / 2606, 0.988, 0.0005),
          near((2575 + 50) / 3001, 0.875, 0.0005), near(2606 / 3001, 0.868, 0.0005),
          identical(names(roc), c(".threshold", "specificity", "sensitivity")),
          near(auc, 0.687, 0.0005), near(auc_spatne, 0.313, 0.0005), near(auc + auc_spatne, 1, 1e-10),
          near(hranice_80$.threshold, 0.088, 0.0005), near(hranice_80$sensitivity, 0.80), near(hranice_80$specificity, 0.38),
          plogis(coef(model_3)[1]) >= hranice_80$.threshold, near(plogis(coef(model_3)[1]), 0.0885, 0.00006),
          identical(c(table(predikce$deprese, oznaceni)), c(993L, 78L, 1613L, 317L)),
          sum(oznaceni) == 1930L, near(1930 / 3001, 2 / 3, 0.03), near(317 / 1930, 0.164, 0.0005),
          nrow(kalibrace) == 10L, all(abs(kalibrace$n - 300) <= 50), kalibrace$n[10] == 300L,
          near(c(kalibrace$predikovano[1], kalibrace$pozorovano[1]), c(0.065, 0.064), 0.0006),
          near(c(kalibrace$predikovano[10], kalibrace$pozorovano[10]), c(0.445, 0.443), 0.0006),
          all(kalibrace$predikovano[1:9] > 0.06 & kalibrace$predikovano[1:9] < 0.14),
          all(abs(kalibrace$pozorovano - kalibrace$predikovano) < 1.96 * kalibrace$se),
          sum(predikce$deprese[horni_desetina] == "ano") == 133L,
          max(predikce$.fitted[!horni_desetina]) < 0.165, sum(horni_desetina) == kalibrace$n[10],
          sum(rizikovi) == 278L, sum(rizikovi & analyza$deprese == "ano") == 130L, 395 - 130 > 395 / 2,
          near(podil_deprese, 0.132, 0.0005), sum(nad_podilem) == 508L,
          sum(nad_podilem & predikce$deprese == "ano") == 161L,
          near(161 / 395, 0.408, 0.0005), near(mean(!nad_podilem[predikce$deprese == "ne"]), 0.867, 0.0005),
          near(161 / 508, 0.317, 0.0005), near(mean(nad_podilem == (predikce$deprese == "ano")), 0.806, 0.0005),
          near(0.408 / 0.127, 3, 0.25))

# Groups in the histogram, predictive values, chosen ROC thresholds and uncertainty of the indicators.
seda <- predikce$kombinace == "bez obou potíží"
ci_podil <- function(x, n) as.numeric(binom.test(x, n)$conf.int)
ci_auc <- as.numeric(pROC::ci.auc(deprese ~ .fitted, data = predikce, levels = c("ne", "ano"), direction = "<"))
citlivost_h <- vapply(seq(0.1, 0.5, by = 0.1),
                      function(h) mean(predikce$.fitted[predikce$deprese == "ano"] >= h), numeric(1))
stopifnot(sum(seda & predikce$.fitted > 0.2) == 10L, mean(predikce$.fitted[seda] < 0.2) > 0.99,
          min(predikce$.fitted[!seda]) > 0.25, sum(predikce$.fitted > 0.2 & predikce$.fitted < 0.3) == 7L,
          near(range(predikce$.fitted[!seda & predikce$deprese == "ano"]), c(0.30, 0.96), 0.005),
          nrow(stredni_hodnoty) == 4L,
          near(sort(stredni_hodnoty$hodnota), sort(c(prumery, mediany)), 1e-12),
          near(c(50 / 81, 2575 / 2920), c(0.617, 0.882), 0.0005), near(0.617 / 0.132, 5, 0.35),
          identical(vybrane_hranice$hranice, c(0.1, 0.2, 0.3, 0.4, 0.5)),
          near(vybrane_hranice$specificity, c(0.531, 0.943, 0.945, 0.967, 0.988), 0.0005),
          near(vybrane_hranice$sensitivity, c(0.689, 0.329, 0.324, 0.223, 0.127), 0.0005),
          near(vybrane_hranice$sensitivity, citlivost_h, 1e-12),
          near(1 - vybrane_hranice$specificity[1], 0.47, 0.005), 1 - vybrane_hranice$specificity[2] < 0.06,
          near(ci_podil(50, 395), c(0.095, 0.163), 0.0005), near(ci_podil(2575, 2606), c(0.983, 0.992), 0.0005),
          near(ci_podil(50, 81), c(0.503, 0.723), 0.0005), near(ci_podil(2575, 2920), c(0.870, 0.893), 0.0005),
          near(ci_auc, c(0.656, 0.687, 0.718), 0.0005), near(ci_auc[2], auc, 1e-10))

# Diagnostics: residual bands, binned residuals (own computation and the performance function).
br <- as.data.frame(performance::binned_residuals(model_3, residuals = "response", n_bins = 20))
# Deviance residuals (the default before performance 0.18.0) misreport the fit of this rare outcome.
br_deviance <- as.data.frame(performance::binned_residuals(model_3, residuals = "deviance", n_bins = 20))
mimo <- rezidua_intervaly[abs(rezidua_intervaly$reziduum) > rezidua_intervaly$mez, ]
stopifnot(all(diagnostika$.resid[diagnostika$deprese == "ano"] > 0),
          all(diagnostika$.resid[diagnostika$deprese == "ne"] < 0),
          near(range(diagnostika$.resid), c(-1.8, 2.4), 0.06),
          near(sum(diagnostika$.resid^2), deviance(model_3), 1e-6),
          nrow(rezidua_intervaly) == 20L, sum(abs(rezidua_intervaly$reziduum) <= rezidua_intervaly$mez) == 19L,
          nrow(mimo) == 1L, near(mimo$predikovano, 0.12), near(mimo$reziduum, -0.05),
          abs(mimo$reziduum) - mimo$mez < 0.005,
          sum(rezidua_intervaly$predikovano > 0.059 & rezidua_intervaly$predikovano < 0.15) == 18L,
          identical(range(rezidua_intervaly$n), c(106L, 192L)),
          near(rezidua_intervaly$predikovano[19:20], c(0.34, 0.55)),
          near(range(rezidua_intervaly$mez), c(0.04, 0.08)),
          all(abs(rezidua_intervaly$reziduum[-which.max(abs(rezidua_intervaly$reziduum))]) < 0.025),
          near(mean(br$group == "yes"), 0.95, 1e-8), near(br$ybar, rezidua_intervaly$reziduum, 0.006),
          mean(br_deviance$group == "yes") < 0.8,
          # Colours in the residual plot: students without both difficulties lie on the left.
          all(diagnostika$.fitted[diagnostika$kombinace != "bez obou potíží"] > -1.1),
          mean(diagnostika$.fitted[diagnostika$kombinace == "bez obou potíží"] < -1.4) > 0.99,
          mean(diagnostika$.resid[diagnostika$kombinace == "bez obou potíží" & diagnostika$deprese == "ano"] > 1.8) > 0.97,
          max(diagnostika$.fitted) < 3.25)

# Linearity in the logit: bins of heart rate, spline against the logistic curve, exercise 8.
it <- intervaly_tep
mrizka <- data.frame(tep = seq(40, 124, length.out = 80))
spline_tep <- mgcv::gam(deprese_01 ~ s(tep, bs = "cs"), family = binomial, data = analyza, method = "REML")
logit_tep <- predict(glm(deprese_01 ~ tep, family = binomial, data = analyza), newdata = mrizka, se.fit = TRUE)
p_spline <- plogis(predict(spline_tep, newdata = mrizka))
p_logit <- plogis(logit_tep$fit)
skupiny_tlak <- cut(predikce$tlak_diastolicky, breaks = c(39, 55, 65, 75, 85, 111))
poz_tlak <- tapply(predikce$deprese == "ano", skupiny_tlak, mean)
pred_tlak <- tapply(predikce$.fitted, skupiny_tlak, mean)
mrizka_tlak <- data.frame(tlak_diastolicky = c(40, 110))
spline_tlak <- mgcv::gam(deprese_01 ~ s(tlak_diastolicky, bs = "cs"), family = binomial,
                        data = analyza, method = "REML")
logit_tlak <- glm(deprese_01 ~ tlak_diastolicky, family = binomial, data = analyza)
stopifnot(identical(it$n, c(124L, 287L, 348L, 521L, 345L, 884L, 165L, 162L, 129L, 36L)),
          it$s_depresi[10] == 1L, near(it$pozorovano[10], 0.028, 0.0005), near(it$predikovano[10], 0.10),
          near(c(it$logit_pozorovano[10], it$logit_predikovano[10]), c(-3.56, -2.20), 0.006),
          near(it$tep[c(1, 10)], c(52, 109), 0.5), near(it$logit_predikovano[1], -1.7, 0.05),
          all(it$logit_pozorovano[1:9] > -2.3 & it$logit_pozorovano[1:9] < -1.4),
          all(abs(it$logit_pozorovano - it$logit_predikovano) < 1.96 * it$se_logit),
          near(c(it$logit_pozorovano[10] - 1.96 * it$se_logit[10], it$logit_pozorovano[10] + 1.96 * it$se_logit[10]),
               c(-5.5, -1.6), 0.06),
          max(abs(p_spline - p_logit)) < 0.02,
          all(p_spline > plogis(logit_tep$fit - 1.96 * logit_tep$se.fit)),
          all(p_spline < plogis(logit_tep$fit + 1.96 * logit_tep$se.fit)),
          near(p_logit[c(1, 80)], c(0.18, 0.08), 0.006), near(p_spline[c(1, 80)], c(0.16, 0.09), 0.006),
          identical(as.integer(table(skupiny_tlak)), c(228L, 1058L, 1070L, 586L, 59L)),
          near(poz_tlak, c(0.114, 0.116, 0.137, 0.150, 0.186), 0.0006),
          near(pred_tlak[5], 0.201, 0.0006), all(abs(poz_tlak - pred_tlak)[1:4] < 0.0055),
          near(abs(poz_tlak - pred_tlak)[5], 0.015, 0.0006),
          near(predict(logit_tlak, newdata = mrizka_tlak, type = "response"), c(0.09, 0.21), 0.006),
          near(plogis(predict(spline_tlak, newdata = mrizka_tlak)), c(0.10, 0.19), 0.006),
          mean(analyza$tlak_diastolicky %in% c(50, 60, 70, 80, 90)) > 0.97,
          # Rug marks under the spline curve.
          sum(analyza$tep > 100 & analyza$deprese == "ano") == 1L, max(analyza$tep[analyza$deprese == "ano"]) == 107,
          max(analyza$tep[analyza$deprese == "ne"]) == 124)

# Collinearity, influential cases, refit without them, separation and the Box-Tidwell test.
vif2 <- car::vif(model_2)
top <- diagnostika[order(-diagnostika$.cooksd), ][1:6, ]
dva <- top$uzkost == "ano" & top$potize_zapamatovani == "ano" & top$deprese == "ne"
bez <- or(model_3_bez, "uzkostano:potize_zapamatovaniano")
# Flipping the answers of the two influential students with both difficulties removes the evidence too.
obraceno <- analyza
obraceno$deprese[obraceno$id %in% top$id[dva]] <- "ano"
p_obraceno <- or(update(model_3, data = obraceno), "uzkostano:potize_zapamatovaniano")[["p.value"]]
ridke <- as.data.frame(table(analyza$financni_potize, analyza$potize_zapamatovani, analyza$deprese))
sep <- summary(model_separace)$coefficients["financni_potizeano:potize_zapamatovaniano", ]
bt <- broom::tidy(model_bt)
bt <- bt[grepl("log", bt$term), ]
stopifnot(all(vif2 >= 1 & vif2 < 1.085), near(max(vif2), 1.08),
          near(max(diagnostika$.cooksd), 0.026, 0.0006), max(abs(diagnostika$.std.resid)) < 2.5,
          identical(sort(as.integer(vlivni)), sort(as.integer(top$id))), length(vlivni) == 6L,
          sum(top$financni_potize == "ano") == 4L, sum(dva) == 2L, all(top$financni_potize == "ano" | dva),
          !any(top$tep <= 45 | top$tep >= 115 | top$tlak_diastolicky <= 40 | top$tlak_diastolicky >= 100),
          nobs(model_3_bez) == 2995L, near(bez, c(0.356, 0.10, 1.50, 0.13), c(0.0006, 0.005, 0.005, 0.005)),
          bez[["conf.low"]] < 1 & bez[["conf.high"]] > 1,
          near(or(model_3_bez, "financni_potizeano")[1], or(model_3, "financni_potizeano")[1], 0.6),
          near(or(model_3_bez, "uzkostano")[1], or(model_3, "uzkostano")[1], 0.3),
          near(or(model_3_bez, "potize_zapamatovaniano")[1], or(model_3, "potize_zapamatovaniano")[1], 0.2),
          near(or(model_3_bez, "tep_z")[1], or(model_3, "tep_z")[1], 0.01),
          near(or(model_3_bez, "tlak_z")[1], or(model_3, "tlak_z")[1], 0.01),
          near(or(model_3_bez, "nepravidelne_jidloano")[1], or(model_3, "nepravidelne_jidloano")[1], 0.01),
          sum(analyza$uzkost == "ano" & analyza$potize_zapamatovani == "ano" & analyza$deprese == "ne") == 6L,
          p_obraceno > 0.05,
          sum(ridke$Freq > 0) == 7L,
          ridke$Freq[ridke$Var1 == "ano" & ridke$Var2 == "ano" & ridke$Var3 == "ano"] == 3L,
          ridke$Freq[ridke$Var1 == "ano" & ridke$Var2 == "ano" & ridke$Var3 == "ne"] == 0L,
          near(sep[["Estimate"]], 10.8, 0.05), sep[["Std. Error"]] > 300, near(sep[["Pr(>|z|)"]], 0.97),
          exp(sep[["Estimate"]]) > 10000,
          nrow(bt) == 2L, near(bt$p.value, c(0.99, 0.94)), all(abs(bt$estimate) < 0.05))

# Optional block on residual types: formulas agree with residuals(), sums of squares, chosen students.
dr <- druhy_rezidui
vyber <- dr[match(c(1L, 1542L, 2115L), dr$id), ]
stopifnot(isTRUE(all.equal(dr$deviacni, dr$.resid, check.attributes = FALSE)),
          isTRUE(all.equal(dr$standardizovane, dr$.std.resid, check.attributes = FALSE)),
          isTRUE(all.equal(dr$pearsonovo, dr$odezvove / sqrt(dr$p * (1 - dr$p)), check.attributes = FALSE)),
          isTRUE(all.equal(dr$pracovni, dr$odezvove / (dr$p * (1 - dr$p)), check.attributes = FALSE)),
          near(sum(dr$deviacni^2), deviance(model_3), 1e-6), near(sum(dr$deviacni^2), 2086.7, 0.05),
          near(sum(dr$pearsonovo^2), 2989.9, 0.05), df.residual(model_3) == 2993L,
          sum(abs(dr$standardizovane) > 2) == 239L, all(dr$deprese[abs(dr$standardizovane) > 2] == "ano"),
          dr$id[which.max(dr$deviacni)] == 1542L, dr$id[which.min(dr$deviacni)] == 2115L,
          as.character(vyber$kombinace[1]) == "bez obou potíží", vyber$deprese[1] == "ne",
          near(vyber$p, c(0.093, 0.052, 0.807), 0.0006),
          near(vyber$pearsonovo[2:3], c(4.27, -2.05)), near(vyber$deviacni[2:3], c(2.43, -1.81)),
          near(vyber$pracovni[2], 19.2, 0.05), near(vyber$standardizovane[3], -1.85),
          all(abs(vyber[1, c("odezvove", "pearsonovo", "deviacni", "pracovni", "standardizovane")]) < 1.2),
          near(range(kvantilova$reziduum), c(-3.76, 3.28)))

# Sensitivity analysis: the model without heart rate and pressure on the analytic sample and on everyone.
cit <- function(model, term) or(model, term)[1:3]
neadj <- broom::tidy(glm(deprese ~ potize_zapamatovani, family = binomial, data = zdravi), exponentiate = TRUE)
stopifnot(nobs(model_bez_fyziologie) == 3001L, nobs(model_vsichni) == 4184L,
          near(c(cit(model_vsichni, "uzkostano")[1], cit(model_bez_fyziologie, "uzkostano")[1]), c(6.13, 6.32)),
          near(c(cit(model_vsichni, "potize_zapamatovaniano")[1],
                 cit(model_bez_fyziologie, "potize_zapamatovaniano")[1]), c(14.4, 12.9), 0.05),
          near(c(cit(model_vsichni, "financni_potizeano")[1],
                 cit(model_bez_fyziologie, "financni_potizeano")[1]), c(5.26, 6.28)),
          near(c(cit(model_vsichni, "nepravidelne_jidloano")[1],
                 cit(model_bez_fyziologie, "nepravidelne_jidloano")[1]), c(1.27, 1.28)),
          near(c(cit(model_vsichni, "uzkostano:potize_zapamatovaniano")[1],
                 cit(model_bez_fyziologie, "uzkostano:potize_zapamatovaniano")[1]), c(0.228, 0.237), 0.0006),
          near(cit(model_vsichni, "uzkostano:potize_zapamatovaniano")[2:3], c(0.08, 0.67)),
          near(neadj$estimate[2], 13.66, 0.006))

# Final task: anxiety symptoms.
pohl <- table(studenti_uzkost$pohlavi, studenti_uzkost$uzkost)
lru <- lr(model_u0, model_a, model_b)
eu <- as.data.frame(emmeans::emmeans(model_b, ~ pohlavi, type = "response",
                                     at = list(financni_potize = "ne", potize_zapamatovani = "ne",
                                               nepravidelne_jidlo = "ne")))
ku <- table(predikce_uzkost$uzkost, predikce_uzkost$.fitted > 0.5)
stopifnot(nrow(studenti_uzkost) == 3001L, identical(levels(studenti_uzkost$uzkost), c("ne", "ano")),
          sum(studenti_uzkost$uzkost == "ano") == 227L, near(227 / 3001, 0.076, 0.0005),
          identical(rownames(pohl), c("muž", "žena")), identical(c(pohl[, "ano"]), c(muž = 51L, žena = 176L)),
          identical(as.integer(rowSums(pohl)), c(1253L, 1748L)),
          near(c(176 / 1748, 51 / 1253), c(0.101, 0.041), 0.0005),
          near(lru$chisq, c(41.20, 56.95), 0.006), all(lru$df == c(3, 3)), all(lru$p < 0.001),
          near(performance::r2_nagelkerke(model_a), 0.033, 0.0005),
          near(performance::r2_nagelkerke(model_b), 0.078, 0.0006),
          near(or(model_b, "pohlavižena")[1:3], c(2.68, 1.92, 3.79)),
          near(or(model_b, "financni_potizeano")[1:3], c(13.6, 5.18, 35.5), c(0.05, 0.005, 0.05)),
          near(or(model_b, "potize_zapamatovaniano")[1:3], c(5.76, 3.17, 10.1), c(0.005, 0.005, 0.05)),
          near(or(model_b, "tep_z")[1:3], c(1.08, 0.93, 1.25)),
          near(or(model_b, "tlak_z")[1:3], c(0.97, 0.84, 1.13)),
          near(or(model_b, "nepravidelne_jidloano")[1:3], c(0.98, 0.73, 1.32)),
          near(eu$prob, c(0.036, 0.091), 0.0006), near(eu$asymp.LCL, c(0.027, 0.076), 0.0006),
          near(eu$asymp.UCL, c(0.049, 0.108), 0.0006), near(eu$prob[2] - eu$prob[1], 0.055, 0.0006),
          identical(c(ku), c(2770L, 220L, 4L, 7L)), near(7 / 227, 0.031, 0.0005),
          near(yardstick::roc_auc(predikce_uzkost, truth = uzkost, .fitted, event_level = "second")$.estimate, 0.66),
          max(car::vif(model_b)) < 1.12)

# The standalone final solution must run without objects from the lesson.
standalone <- "quarto/_verification/standalone-solution-13.R"
writeLines(enc2utf8(chunks[["l13-reseni-samostatne"]]$code), standalone, useBytes = TRUE)
status <- system2(file.path(R.home("bin"), if (.Platform$OS.type == "windows") "Rscript.exe" else "Rscript"),
                  c("--vanilla", standalone), stdout = TRUE, stderr = TRUE)
stopifnot(is.null(attr(status, "status")) || attr(status, "status") == 0L,
          any(grepl("41.20", status, fixed = TRUE)), any(grepl("0.661", status, fixed = TRUE)))
unlink(standalone)

cat("PASS lesson 13: all chunks and solutions, frequencies and units, missing-value patterns, analytic sample,",
    "pressure in tens, odds and odds ratios, deviance contributions, models 1 to 3 with likelihood-ratio tests,",
    "predicted probabilities, conditional effects, classification with predictive values, ROC thresholds,",
    "confidence intervals of the indicators and AUC, calibration, binned residuals, colour groups,",
    "residual types and quantile residuals, linearity in the logit, collinearity, influential cases,",
    "separation, Box-Tidwell test, sensitivity analysis and standalone final solution.\n")
