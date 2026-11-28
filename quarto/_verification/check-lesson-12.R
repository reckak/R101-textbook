# Run from the project root in a separate Rscript --vanilla process.
lines <- readLines("quarto/lekce_12.qmd", encoding = "UTF-8")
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
                    c("l12-instalace", "l12-url-nacteni", "l12-url-download")))

# Package-build notes from the local R installation are allowed only where packages load.
loading_chunks <- c("l12-nacteni", "l12-reseni-samostatne")
widgets <- list()
grDevices::pdf(file = NULL)
for (chunk in chunks) {
  if (chunk$skip) next
  cat("\nCHUNK:", chunk$label, "\n")
  seen_warnings <- character()
  error <- tryCatch(withCallingHandlers({
    for (expression in parse(text = chunk$code)) {
      value <- withVisible(eval(expression, envir = .GlobalEnv))
      if (!value$visible) next
      if (inherits(value$value, "htmlwidget")) {
        # Printing a widget would write an HTML copy and open a viewer; build its specification instead.
        widgets[[chunk$label]] <- plotly::plotly_build(value$value)
      } else {
        # Printing ggplot objects builds and draws them, so plot warnings are checked too.
        print(value$value)
      }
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
koef <- function(model, term) {
  out <- broom::tidy(model, conf.int = TRUE)
  unlist(out[out$term == term, c("estimate", "conf.low", "conf.high", "p.value")])
}
emm_df <- function(x) as.data.frame(summary(x, infer = TRUE))
minus <- "protest - bez protestu"

# Import: decimal commas need the locale; without it readr silently drops the comma.
chybne <- suppressMessages(readr::read_csv("data/raw/Garcia_v5_2026.csv", show_col_types = FALSE))
stopifnot(chybne$sexism[1] == 487, chybne$sexism[4] == 55, chybne$liking[2] == 45,
          identical(names(chybne), c("id", "protest", "sexism", "anger", "liking", "respappr", "level")),
          nrow(chybne) == 130L)

# Data: one out-of-range group code becomes NA, factors, analysis sample.
stopifnot(identical(dim(garcia), c(130L, 9L)),
          sum(is.na(garcia$protest)) == 1L, garcia$id[is.na(garcia$protest)] == 38,
          identical(is.na(garcia$protest), is.na(garcia$skupina)),
          identical(levels(garcia$skupina),
                    c("bez protestu", "individuální protest", "kolektivní protest")),
          identical(levels(garcia$pozice),
                    c("juniorní", "střední management", "vrcholový management")),
          identical(as.integer(table(garcia$skupina)), c(42L, 43L, 44L)),
          identical(as.integer(table(garcia$pozice)), c(93L, 15L, 22L)),
          near(range(garcia$sexism), c(2.87, 7), 1e-8), near(range(garcia$liking), c(1, 7), 1e-8),
          near(range(garcia$anger), c(1, 7), 1e-8), near(range(garcia$respappr), c(1.5, 7), 1e-8),
          !anyNA(garcia[c("sexism", "anger", "liking", "respappr", "level")]),
          nrow(analyza) == 129L, !anyNA(analyza$skupina))

# Descriptives and the unbalanced control variable.
popis <- analyza |>
  dplyr::summarise(M = mean(liking), SD = sd(liking), Ms = mean(sexism), SDs = sd(sexism),
                   .by = skupina) |>
  dplyr::arrange(skupina)
stopifnot(near(popis$M, c(5.24, 5.83, 5.78)), near(popis$SD, c(1.37, 0.82, 0.94)),
          near(popis$Ms, c(5.03, 5.21, 5.08)), near(popis$SDs, 0.8, 0.06),
          near(mean(analyza$liking), 5.62), near(sd(analyza$liking), 1.09),
          near(mean(analyza$sexism), 5.11), near(sd(analyza$sexism), 0.82),
          near(mean(popis$M[2:3]) - popis$M[1], 0.56),
          identical(unname(c(table(analyza$skupina, analyza$pozice))),
                    c(22L, 33L, 37L, 6L, 4L, 5L, 14L, 6L, 2L)),
          near(14 / 42, 1 / 3, 0.001),
          near(tapply(analyza$liking, analyza$pozice, mean), c(5.77, 5.92, 4.79)),
          near(anova(model_sexismus)$`F value`[1], 0.58), near(anova(model_sexismus)$`Pr(>F)`[1], 0.56),
          identical(anova(model_sexismus)$Df, c(2L, 126L)))

# Indicator coding without and with the interaction; centring changes only lower-order terms.
stopifnot(near(coef(model_bez_interakce)[c("skupinaindividuální protest", "skupinakolektivní protest",
                                            "sexism", "pozicevrcholový management")],
               c(0.40, 0.30, 0.22, -0.83)),
          near(koef(model_interakce, "sexism")[1], -0.15),
          near(coef(model_interakce)[c("skupinaindividuální protest:sexism",
                                        "skupinakolektivní protest:sexism")], c(0.53, 0.55)),
          near(koef(model_interakce, "skupinaindividuální protest")[1:3], c(-2.28, -5.08, 0.52)),
          near(-0.15 + 0.53, 0.38), near(-0.15 + 0.55, 0.40),
          near(mean(analyza$sexism_c), 0, 1e-12), near(sd(analyza$sexism_c), sd(analyza$sexism), 1e-12),
          near(koef(model_interakce_c, "skupinaindividuální protest")[1:3], c(0.42, -0.02, 0.87)),
          near(koef(model_interakce_c, "skupinakolektivní protest")[1:3], c(0.36, -0.10, 0.81)),
          isTRUE(all.equal(coef(model_interakce)[c(2, 3, 6, 7, 8)], coef(model_interakce_c)[c(2, 3, 6, 7, 8)],
                           check.attributes = FALSE)),
          isTRUE(all.equal(fitted(model_interakce), fitted(model_interakce_c))),
          near(summary(model_interakce_c)$r.squared, 0.209, 0.0005),
          df.residual(model_interakce_c) == 121L, nobs(model_interakce_c) == 129L)

# Exercises 2 and 3: hand prediction and centring at 6.
stopifnot(near(sexism_6, 0.89), near(bez_protestu, 5.31), near(individualni, 6.21),
          near(individualni - bez_protestu, 0.90),
          near(broom::augment(model_interakce_c, newdata = nove_osoby)$.fitted, c(5.31, 6.21)),
          near(koef(model_sexism_6, "skupinaindividuální protest")[1:3], c(0.90, 0.23, 1.56)),
          near(koef(model_sexism_6, "skupinakolektivní protest")[1:3], c(0.84, 0.17, 1.52)))

# Planned contrasts built into the model.
kody <- unique(analyza[c("skupina", "k_protest", "k_typ")])
kody <- kody[order(kody$skupina), ]
stopifnot(nrow(kody) == 3L, near(kody$k_protest, c(-2/3, 1/3, 1/3), 1e-12),
          near(kody$k_typ, c(0, -1/2, 1/2), 1e-12),
          near(sum(kody$k_protest), 0, 1e-12), near(sum(kody$k_protest * kody$k_typ), 0, 1e-12),
          near(koef(model_moderace, "k_protest"), c(0.39, -0.004, 0.78, 0.052), 0.005),
          near(koef(model_moderace, "k_protest")[4], 0.0525, 0.0005),
          near(koef(model_moderace, "k_protest:sexism_c"), c(0.54, 0.07, 1.00, 0.023), 0.005),
          near(koef(model_moderace, "k_typ")[1:3], c(-0.07, -0.50, 0.36)),
          near(koef(model_moderace, "k_typ:sexism_c")[1:3], c(0.02, -0.50, 0.53)),
          near(coef(model_moderace)[c("(Intercept)", "sexism_c", "pozicevrcholový management")],
               c(5.71, 0.21, -0.75)),
          near(broom::tidy(model_moderace)$statistic[c(4, 7)], c(1.96, 2.30)),
          near(summary(model_aditivni)$r.squared, 0.174, 0.0005),
          near(summary(model_moderace)$r.squared, 0.209, 0.0005),
          near(summary(model_moderace)$r.squared - summary(model_aditivni)$r.squared, 0.035, 0.0005),
          near(anova(model_aditivni, model_moderace)$F[2], 2.66),
          near(anova(model_aditivni, model_moderace)$`Pr(>F)`[2], 0.074, 0.0005),
          isTRUE(all.equal(fitted(model_interakce_c), fitted(model_moderace))))

# Exercise 4: one protest indicator instead of two contrasts.
stopifnot(near(koef(model_dichotomie, "protest_d")[1:3], c(0.39, 0.001, 0.78)),
          near(koef(model_dichotomie, "protest_d:sexism_c")[1:3], c(0.54, 0.08, 1.00)),
          near(coef(model_dichotomie)[["sexism_c"]], -0.15),
          near(anova(model_dichotomie, model_moderace)$F[2], 0.05),
          near(anova(model_dichotomie, model_moderace)$`Pr(>F)`[2], 0.95))

# Conditional effects: slopes per group equal the built-in contrasts; effect of protest at three values.
sm <- emm_df(smernice)
sk <- emm_df(emmeans::contrast(smernice, method = kontrasty))
stopifnot(near(sm$sexism.trend, c(-0.15, 0.38, 0.40)),
          near(sm$lower.CL, c(-0.53, -0.001, 0.05)), near(sm$upper.CL, c(0.23, 0.76, 0.75)),
          near(mean(sm$sexism.trend), 0.21),
          near(sk$estimate, c(0.54, 0.02)), near(sk$lower.CL[1], 0.07), near(sk$upper.CL[1], 1.00),
          near(sk$p.value[1], 0.023, 0.0005),
          isTRUE(all.equal(sk$estimate, unname(coef(model_moderace)[7:8]))),
          isTRUE(all.equal(sk$SE, unname(summary(model_moderace)$coefficients[7:8, 2]))),
          near(hodnoty_sexismu, c(4.28, 5.11, 5.93)))
es <- as.data.frame(emm_sexism)
ef <- emm_df(emmeans::contrast(emm_sexism, method = kontrasty[minus]))
stopifnot(near(es$emmean[1:3], c(5.39, 5.38, 5.30)), near(es$emmean[7:9], c(5.15, 6.01, 5.95)),
          near(ef$estimate, c(-0.05, 0.39, 0.83)), near(ef$lower.CL, c(-0.58, -0.004, 0.26)),
          near(ef$upper.CL, c(0.47, 0.78, 1.40)), near(ef$p.value[3], 0.005, 0.0005),
          near(ef$upper.CL[2] - ef$lower.CL[2], 0.79),
          near(predikce$emmean[predikce$sexism == 3], c(5.6, 4.9, 4.8), 0.06),
          near(predikce$emmean[predikce$sexism == 7], c(5.0, 6.4, 6.4), 0.06))
e46 <- emm_df(emmeans::contrast(emmeans::emmeans(model_interakce, ~ skupina | sexism,
                                                  at = list(sexism = c(4, 6))),
                                method = kontrasty[minus]))
stopifnot(near(e46$estimate, c(-0.21, 0.87)), near(e46$lower.CL, c(-0.82, 0.27)),
          near(e46$upper.CL, c(0.41, 1.47)), near(e46$p.value[2], 0.005, 0.0005),
          near(e46$upper.CL - e46$lower.CL, 1.2, 0.05))

# Johnson-Neyman interval, its plot data and the corrected variant from exercise 6.
stopifnot(near(jn$bounds, c(-0.08, 5.11)),
          sum(analyza$sexism > jn$bounds[["Higher"]]) == 67L,
          near(mean(analyza$sexism > jn$bounds[["Higher"]]), 0.52),
          near(efekt_protestu$estimate[abs(efekt_protestu$sexism - 5.0) < 1e-8], 0.33),
          near(efekt_protestu$estimate[abs(efekt_protestu$sexism - 5.2) < 1e-8], 0.44),
          near(efekt_protestu$estimate[c(1, nrow(efekt_protestu))], c(-0.8, 1.4), 0.02),
          near(efekt_protestu$estimate[abs(efekt_protestu$sexism - 4.4) < 1e-8], 0, 0.02),
          all(efekt_protestu$lower.CL[efekt_protestu$sexism > 5.15] > 0),
          all(efekt_protestu$lower.CL[efekt_protestu$sexism < 5.05] < 0),
          near(qt(0.975, 121), 1.98))
jn_fdr <- interactions::johnson_neyman(model_jn, pred = k_protest, modx = sexism,
                                       plot = FALSE, control.fdr = TRUE)
jn_typ <- utils::capture.output(print(interactions::johnson_neyman(
  model_jn, pred = k_typ, modx = sexism, plot = FALSE)))
stopifnot(near(jn_fdr$bounds, c(5.28, 37.91)), any(grepl("could not be found", jn_typ)),
          any(grepl("t = 2.34", utils::capture.output(print(jn_fdr)), fixed = TRUE)))

# Diagnostics: unequal residual spread, one influential case.
sd_rez <- tapply(diagnostika$.resid, diagnostika$skupina, sd)
lev <- rstatix::levene_test(diagnostika, .resid ~ skupina)
top <- diagnostika[order(-diagnostika$.cooksd), ][1:5, ]
stopifnot(near(sd_rez, c(1.26, 0.66, 0.92)), near(lev$statistic, 4.37), near(lev$p, 0.015, 0.0005),
          lev$df1 == 2L, lev$df2 == 126L,
          identical(as.numeric(top$id[1:2]), c(93, 9)), all(top$skupina == "bez protestu"),
          near(top$.cooksd[1:2], c(0.31, 0.12), 0.006), near(top$.cooksd[1] / top$.cooksd[2], 2.5, 0.05),
          near(top$.hat[1], 0.15), near(8 / 129, 0.06), near(top$.fitted[1], 5.73),
          near(top$.std.resid[1], -3.71), top$sexism[1] == 3.2, top$liking[1] == 2.33,
          top$liking[2] == 1, top$sexism[2] == 5.75)

# Robust standard errors and the sensitivity analysis.
sh <- emm_df(smernice_hc3)
kh <- emm_df(emmeans::contrast(smernice_hc3, method = kontrasty))
sb <- emm_df(smernice_bez93)
stopifnot(near(sh$SE, c(0.38, 0.11, 0.14)), near(sm$SE, c(0.19, 0.19, 0.18)),
          near(sh$lower.CL, c(-0.90, 0.16, 0.13)), near(sh$upper.CL, c(0.60, 0.60, 0.66)),
          near(kh$estimate[1], 0.54), near(kh$SE[1], 0.38), near(sk$SE[1], 0.23),
          near(kh$lower.CL[1], -0.22), near(kh$upper.CL[1], 1.30), near(kh$p.value[1], 0.165, 0.0005),
          nrow(analyza_bez93) == 128L,
          near(sb$sexism.trend, c(-0.42, 0.38, 0.39)),
          near(c(sb$lower.CL[1], sb$upper.CL[1]), c(-0.80, -0.03)))
cit <- citlivost[citlivost$contrast == minus, ]
stopifnot(nrow(citlivost) == 6L, nrow(cit) == 3L,
          near(cit$estimate, c(0.54, 0.54, 0.80)), near(cit$lower.CL, c(0.07, -0.22, 0.34)),
          near(cit$upper.CL, c(1.00, 1.30, 1.26)), cit$p.value[3] < 0.001,
          near(cit$estimate[3] / cit$estimate[1], 1.5, 0.01))
jn_hc3 <- interactions::johnson_neyman(model_jn, pred = k_protest, modx = sexism, plot = FALSE,
                                       vmat = sandwich::vcovHC(model_jn, type = "HC3"))
jn_bez93 <- interactions::johnson_neyman(model_jn_bez93, pred = k_protest, modx = sexism, plot = FALSE)
stopifnot(near(jn_hc3$bounds, c(5.27, 6.35)), near(jn_bez93$bounds, c(3.94, 5.21)),
          any(grepl("INSIDE", utils::capture.output(print(jn_hc3)))),
          any(grepl("OUTSIDE", utils::capture.output(print(jn_bez93)))))

# Collinearity before and after centring; bootstrap interval from exercise 7.
vif_puvodni <- suppressMessages(car::vif(model_jn))[, 1]
vif_centrovany <- suppressMessages(car::vif(model_moderace))[, 1]
boot_ci <- confint(bootstrap_moderace, type = "perc")
stopifnot(near(vif_puvodni[c("k_protest", "k_typ", "k_protest:sexism", "k_typ:sexism")], 41, 0.5),
          all(vif_centrovany < 1.2),
          near(boot_ci["k_protest:sexism_c", ], c(-0.11, 1.29), 0.01))

# Second analysis: two continuous predictors.
stopifnot(identical(names(readRDS("data/clean/videohry.rds")),
                    c("id", "agresivita", "videohry", "bezcitnost")),
          nrow(hraci) == 442L, !anyNA(hraci),
          near(c(mean(hraci$videohry), mean(hraci$bezcitnost), mean(hraci$agresivita)),
               c(21.8, 18.6, 40.1), 0.05),
          near(range(hraci$videohry), c(1, 38), 1e-8), near(range(hraci$bezcitnost), c(0, 43), 1e-8),
          near(range(hraci$agresivita), c(9, 82), 1e-8),
          near(cor(hraci$agresivita, hraci$bezcitnost), 0.59),
          near(cor(hraci$agresivita, hraci$videohry), 0.13),
          near(cor(hraci$videohry, hraci$bezcitnost), 0.05),
          near(koef(model_hry, "videohry_c")[1:3], c(0.17, 0.04, 0.30)),
          near(koef(model_hry, "bezcitnost_c")[1:3], c(0.76, 0.66, 0.86)),
          near(koef(model_hry, "videohry_c:bezcitnost_c")[1:3], c(0.027, 0.013, 0.041), 0.0005),
          near(10 * coef(model_hry)[[4]], 0.27),
          near(summary(model_hry_aditivni)$r.squared, 0.356, 0.0005),
          near(summary(model_hry)$r.squared, 0.377, 0.0005),
          near(anova(model_hry_aditivni, model_hry)$F[2], 15.03), df.residual(model_hry) == 438L,
          isTRUE(all.equal(fitted(model_hry), fitted(model_hry_puvodni))),
          near(hodnoty_bezcitnosti, c(9.0, 18.6, 28.2), 0.05))
sh2 <- emm_df(emmeans::emtrends(model_hry_puvodni, ~ bezcitnost, var = "videohry",
                                at = list(bezcitnost = hodnoty_bezcitnosti)))
stopifnot(near(sh2$videohry.trend, c(-0.09, 0.17, 0.43)),
          near(c(sh2$lower.CL[1], sh2$upper.CL[1]), c(-0.29, 0.10)),
          near(c(sh2$lower.CL[3], sh2$upper.CL[3]), c(0.25, 0.61)),
          near(jn_hry$bounds, c(2.48, 17.38)),
          sum(hraci$bezcitnost < jn_hry$bounds[["Lower"]]) == 7L,
          sum(hraci$bezcitnost > jn_hry$bounds[["Higher"]]) == 226L)

# Quintile groups, slopes within groups against the linear-interaction model, 3D surface.
skup <- hraci |>
  dplyr::summarise(n = dplyr::n(), min = min(bezcitnost), max = max(bezcitnost),
                   .by = skupina_bezcitnosti) |>
  dplyr::arrange(skupina_bezcitnosti)
stopifnot(identical(levels(hraci$skupina_bezcitnosti), c("0–9", "10–15", "16–21", "22–28", "29–43")),
          identical(skup$n, c(89L, 104L, 88L, 79L, 82L)),
          near(skup$min, c(0, 10, 16, 22, 29), 1e-8), near(skup$max, c(9, 15, 21, 28, 43), 1e-8),
          identical(as.character(smernice_linearni$skupina_bezcitnosti), levels(hraci$skupina_bezcitnosti)),
          near(smernice_skupiny$videohry.trend, c(0.04, -0.04, -0.06, 0.56, 0.62)),
          near(smernice_linearni$videohry.trend, c(-0.16, 0.01, 0.17, 0.34, 0.57)),
          nrow(srovnani_smernic) == 10L,
          sum(smernice_linearni$videohry.trend > smernice_skupiny$lower.CL &
                smernice_linearni$videohry.trend < smernice_skupiny$upper.CL) == 5L,
          identical(dim(plocha), c(25L, 25L)), nrow(mrizka) == 625L,
          near(plocha[1, c(1, 25)], c(33, 20), 0.5), near(plocha[25, c(1, 25)], c(41, 72), 0.5),
          isTRUE(all.equal(plocha[5, 7], unname(predict(
            model_hry_puvodni,
            newdata = data.frame(videohry = osa_videohry[7], bezcitnost = osa_bezcitnost[5]))))))
widget <- widgets[["fig-moderace-hry-3d"]]
stopifnot(length(widgets) == 1L, !is.null(widget),
          identical(vapply(widget$x$data, function(trace) trace$type, character(1)),
                    c("scatter3d", "surface")),
          length(widget$x$data[[1]]$x) == 442L)

# Threshold model and its comparison with the linear interaction.
stopifnot(identical(as.integer(table(hraci$vysoka_bezcitnost)), c(281L, 161L)),
          near(koef(model_prah, "videohry_c")[1:3], c(-0.05, -0.22, 0.12)),
          near(koef(model_prah, "videohry_c:vysoka_bezcitnost")[1:3], c(0.62, 0.34, 0.89)),
          near(koef(model_prah, "vysoka_bezcitnost")[1:3], c(0.63, -2.91, 4.16)),
          near(sum(coef(model_prah)[c("videohry_c", "videohry_c:vysoka_bezcitnost")]), 0.57),
          near(summary(model_prah)$r.squared, 0.384, 0.0005),
          near(anova(model_prah, model_oba)$F[2], 0.05), near(anova(model_prah, model_oba)$`Pr(>F)`[2], 0.83),
          near(anova(model_hry, model_oba)$F[2], 2.31), near(anova(model_hry, model_oba)$`Pr(>F)`[2], 0.10),
          identical(anova(model_hry, model_oba)$Res.Df, c(438, 436)),
          near(summary(model_prah_18)$r.squared, 0.386, 0.0005),
          near(summary(model_prah_25)$r.squared, 0.387, 0.0005),
          near(c(coef(model_prah_18)[["videohry_c:nad_18"]], coef(model_prah_25)[["videohry_c:nad_25"]]),
               c(0.59, 0.68)))

# Final task: response appropriateness.
rm_r <- reakce |>
  dplyr::summarise(M = mean(respappr), .by = skupina) |>
  dplyr::arrange(skupina)
sr <- emm_df(smernice_r)
er <- emm_df(emmeans::contrast(emmeans::emmeans(model_r_faktor, ~ skupina | sexism,
                                                 at = list(sexism = hodnoty_r)),
                               method = kontrasty_r[minus]))
kr <- emm_df(emmeans::contrast(emmeans::emtrends(
  model_r_faktor, ~ skupina, var = "sexism",
  vcov. = sandwich::vcovHC(model_r_faktor, type = "HC3")), method = kontrasty_r))
jn_r <- interactions::johnson_neyman(model_r_jn, pred = k_protest, modx = sexism, plot = FALSE)
sd_r <- tapply(residuals(model_r), reakce$skupina, sd)
stopifnot(nrow(reakce) == 129L, near(rm_r$M, c(3.87, 5.15, 5.48)),
          near(summary(model_r)$r.squared, 0.473, 0.0005),
          near(koef(model_r, "k_protest")[1:3], c(1.08, 0.68, 1.48)),
          near(koef(model_r, "k_typ")[1:3], c(0.27, -0.17, 0.70)),
          near(koef(model_r, "k_protest:sexism_c"), c(0.63, 0.16, 1.10, 0.009), 0.005),
          near(anova(model_r_aditivni, model_r)$F[2], 3.87),
          near(anova(model_r_aditivni, model_r)$`Pr(>F)`[2], 0.024, 0.0005),
          near(sr$sexism.trend, c(-0.31, 0.44, 0.20), 0.006),
          near(sr$lower.CL, c(-0.70, 0.06, -0.15)), near(sr$upper.CL, c(0.08, 0.83, 0.56)),
          near(er$estimate, c(0.56, 1.08, 1.60)), near(c(er$lower.CL[1], er$upper.CL[1]), c(0.03, 1.09)),
          near(c(er$lower.CL[3], er$upper.CL[3]), c(1.02, 2.18)),
          near(jn_r$bounds[["Higher"]], 4.26), near(sd_r, c(1.08, 0.97, 0.91)),
          near(c(kr$lower.CL[1], kr$upper.CL[1]), c(0.01, 1.26)), near(kr$p.value[1], 0.047, 0.0005))

# The standalone final solution must run without objects from the lesson.
standalone <- "quarto/_verification/standalone-solution-12.R"
writeLines(enc2utf8(chunks[["l12-reseni-samostatne"]]$code), standalone, useBytes = TRUE)
status <- system2(file.path(R.home("bin"), if (.Platform$OS.type == "windows") "Rscript.exe" else "Rscript"),
                  c("--vanilla", standalone), stdout = TRUE, stderr = TRUE)
stopifnot(is.null(attr(status, "status")) || attr(status, "status") == 0L,
          any(grepl("0.634", status, fixed = TRUE)), any(grepl("4.26", status, fixed = TRUE)))
unlink(standalone)

# When the local JASP source is available, the public RDS must reproduce its values.
jasp_packages <- c("DBI", "RSQLite", "jsonlite")
if (file.exists("data/raw/video_games.jasp") &&
    all(vapply(jasp_packages, requireNamespace, logical(1), quietly = TRUE))) {
  source("scripts/read_jasp.R", encoding = "UTF-8")
  original <- suppressWarnings(read_jasp("data/raw/video_games.jasp"))
  public <- readRDS("data/clean/videohry.rds")
  stopifnot(identical(public$id, seq_len(nrow(original))),
            identical(public$agresivita, as.numeric(original$aggression)),
            identical(public$videohry, as.numeric(original$video_games)),
            identical(public$bezcitnost, as.numeric(original$callous)),
            is.null(attr(public, "jasp")))
  cat("PASS: public RDS matches the local JASP source.\n")
}

cat("PASS lesson 12: all chunks and solutions, import with decimal commas, data check, descriptives,",
    "indicator and contrast coding, centring, block test, conditional effects, Johnson-Neyman interval,",
    "diagnostics, robust errors, sensitivity analysis, collinearity, bootstrap, two continuous predictors,",
    "binned slopes, 3D surface, threshold model and standalone final solution.\n")
