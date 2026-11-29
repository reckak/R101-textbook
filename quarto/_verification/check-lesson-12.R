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
loading_chunks <- c("l12-nacteni", "l12-beta", "l12-reseni-beta", "l12-reseni-samostatne")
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
koef <- function(model, term) {
  out <- broom::tidy(model, conf.int = TRUE)
  unlist(out[out$term == term, c("estimate", "conf.low", "conf.high", "p.value")])
}
emm_df <- function(x) as.data.frame(summary(x, infer = TRUE))
minus <- "protest - bez protestu"

# Import: the file is csv2 (semicolons, decimal commas); read_csv() would give one column.
surova <- readr::read_csv2("data/raw/Garcia_v5_2026.csv", show_col_types = FALSE)
spatne <- suppressWarnings(readr::read_csv("data/raw/Garcia_v5_2026.csv", show_col_types = FALSE))
stopifnot(identical(names(surova), c("id", "protest", "sexism", "anger", "liking", "respappr", "level")),
          nrow(surova) == 130L, surova$sexism[1] == 4.87, surova$liking[2] == 4.5,
          identical(dim(spatne), c(130L, 1L)),
          names(spatne) == "id;protest;sexism;anger;liking;respappr;level",
          !any(grepl("locale", lines, fixed = TRUE)))

# Data: one out-of-range group code becomes NA, factors, analysis sample.
stopifnot(identical(dim(garcia), c(130L, 8L)), is.factor(garcia$protest),
          sum(is.na(garcia$protest)) == 1L, garcia$id[is.na(garcia$protest)] == 38,
          identical(levels(garcia$protest), c("žádný", "individuální", "kolektivní")),
          identical(as.character(garcia$protest),
                    c("žádný", "individuální", "kolektivní")[surova$protest + 1]),
          identical(levels(garcia$pozice),
                    c("juniorní", "střední management", "vrcholový management")),
          identical(as.integer(table(garcia$protest)), c(42L, 43L, 44L)),
          identical(as.integer(table(garcia$pozice)), c(93L, 15L, 22L)),
          near(range(garcia$sexism), c(2.87, 7), 1e-8), near(range(garcia$liking), c(1, 7), 1e-8),
          near(range(garcia$anger), c(1, 7), 1e-8), near(range(garcia$respappr), c(1.5, 7), 1e-8),
          !anyNA(garcia[c("sexism", "anger", "liking", "respappr", "level")]),
          nrow(analyza) == 129L, !anyNA(analyza$protest))

# Descriptives and the unbalanced control variable.
popis <- analyza |>
  dplyr::summarise(M = mean(liking), SD = sd(liking), Ms = mean(sexism), SDs = sd(sexism),
                   .by = protest) |>
  dplyr::arrange(protest)
stopifnot(near(popis$M, c(5.24, 5.83, 5.78)), near(popis$SD, c(1.37, 0.82, 0.94)),
          near(popis$Ms, c(5.03, 5.21, 5.08)), near(popis$SDs, 0.8, 0.06),
          near(mean(analyza$liking), 5.62), near(sd(analyza$liking), 1.09),
          near(mean(analyza$sexism), 5.11), near(sd(analyza$sexism), 0.82),
          near(mean(popis$M[2:3]) - popis$M[1], 0.56),
          identical(unname(c(table(analyza$protest, analyza$pozice))),
                    c(22L, 33L, 37L, 6L, 4L, 5L, 14L, 6L, 2L)),
          near(14 / 42, 1 / 3, 0.001),
          near(tapply(analyza$liking, analyza$pozice, mean), c(5.77, 5.92, 4.79)),
          near(anova(model_sexismus)$`F value`[1], 0.58), near(anova(model_sexismus)$`Pr(>F)`[1], 0.56),
          identical(anova(model_sexismus)$Df, c(2L, 126L)))

# Indicator coding without and with the interaction; centring changes only lower-order terms.
stopifnot(near(coef(model_bez_interakce)[c("protestindividuální", "protestkolektivní",
                                            "sexism", "pozicevrcholový management")],
               c(0.40, 0.30, 0.22, -0.83)),
          near(koef(model_bez_interakce, "pozicestřední management")[1:3], c(0.22, -0.34, 0.78)),
          near(koef(model_bez_interakce, "pozicevrcholový management")[1:3], c(-0.83, -1.33, -0.33)),
          sum(analyza$pozice == "střední management") == 15L,
          near(koef(model_interakce, "sexism")[1], -0.15),
          near(coef(model_interakce)[c("protestindividuální:sexism",
                                        "protestkolektivní:sexism")], c(0.53, 0.55)),
          near(koef(model_interakce, "protestindividuální")[1:3], c(-2.28, -5.08, 0.52)),
          near(-0.15 + 0.53, 0.38), near(-0.15 + 0.55, 0.40),
          near(mean(analyza$sexism_c), 0, 1e-12), near(sd(analyza$sexism_c), sd(analyza$sexism), 1e-12),
          near(koef(model_interakce_c, "protestindividuální")[1:3], c(0.42, -0.02, 0.87)),
          near(koef(model_interakce_c, "protestkolektivní")[1:3], c(0.36, -0.10, 0.81)),
          isTRUE(all.equal(coef(model_interakce)[c(2, 3, 6, 7, 8)], coef(model_interakce_c)[c(2, 3, 6, 7, 8)],
                           check.attributes = FALSE)),
          isTRUE(all.equal(fitted(model_interakce), fitted(model_interakce_c))),
          near(summary(model_interakce_c)$r.squared, 0.209, 0.0005),
          df.residual(model_interakce_c) == 121L, nobs(model_interakce_c) == 129L)

# Exercises 2 and 3: hand prediction and centring at 6.
stopifnot(near(sexism_6, 0.89), near(bez_protestu, 5.31), near(individualni, 6.21),
          near(individualni - bez_protestu, 0.90),
          near(broom::augment(model_interakce_c, newdata = nove_osoby)$.fitted, c(5.31, 6.21)),
          near(koef(model_sexism_6, "protestindividuální")[1:3], c(0.90, 0.23, 1.56)),
          near(koef(model_sexism_6, "protestkolektivní")[1:3], c(0.84, 0.17, 1.52)))

# Planned contrasts built into the model.
kody <- unique(analyza[c("protest", "k_protest", "k_typ")])
kody <- kody[order(kody$protest), ]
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
          near(koef(model_moderace, "pozicestřední management")[1:3], c(0.22, -0.33, 0.78)),
          near(koef(model_moderace, "pozicevrcholový management")[1:3], c(-0.75, -1.26, -0.25)),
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
# Predictions by position: the same lines, shifted by the position coefficients.
pp <- split(predikce_pozice$emmean, predikce_pozice$pozice)
stopifnot(nrow(predikce_pozice) == 3L * 3L * 17L,
          near(pp[["střední management"]] - pp[["juniorní"]],
               coef(model_interakce)[["pozicestřední management"]], 1e-10),
          near(pp[["vrcholový management"]] - pp[["juniorní"]],
               coef(model_interakce)[["pozicevrcholový management"]], 1e-10),
          near(coef(model_interakce)[["pozicestřední management"]], 0.22),
          near(mean(analyza$pozice == "vrcholový management"), 0.17),
          sum(analyza$protest == "kolektivní" & analyza$pozice == "vrcholový management") == 2L)
e46 <- emm_df(emmeans::contrast(emmeans::emmeans(model_interakce, ~ protest | sexism,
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
          nrow(efekt_protestu) == 411L,
          all(oblast_vyznamnosti$lower.CL > 0),
          near(min(oblast_vyznamnosti$sexism), jn$bounds[["Higher"]], 0.011),
          near(max(oblast_vyznamnosti$sexism), 7, 1e-8),
          near(qt(0.975, 121), 1.98))
jn_fdr <- interactions::johnson_neyman(model_jn, pred = k_protest, modx = sexism,
                                       plot = FALSE, control.fdr = TRUE)
jn_typ <- utils::capture.output(print(interactions::johnson_neyman(
  model_jn, pred = k_typ, modx = sexism, plot = FALSE)))
stopifnot(near(jn_fdr$bounds, c(5.28, 37.91)), any(grepl("could not be found", jn_typ)),
          any(grepl("t = 2.34", utils::capture.output(print(jn_fdr)), fixed = TRUE)))

# Diagnostics: unequal residual spread, one influential case.
sd_rez <- tapply(diagnostika$.resid, diagnostika$protest, sd)
lev <- rstatix::levene_test(diagnostika, .resid ~ protest)
top <- diagnostika[order(-diagnostika$.cooksd), ][1:5, ]
iqr_rez <- tapply(diagnostika$.resid, diagnostika$protest, IQR)
nejnizsi <- diagnostika[order(diagnostika$.std.resid), ][1:5, ]
stopifnot(near(iqr_rez, c(1.32, 1.03, 1.23)),
          identical(as.numeric(nejnizsi$id), c(9, 93, 122, 99, 107)),
          identical(as.character(nejnizsi$protest), c(rep("žádný", 4), "kolektivní")),
          all(nejnizsi$liking[1:4] %in% c(1, 2.33)),
          all(nejnizsi$.fitted[1:4] > 4.45 & nejnizsi$.fitted[1:4] < 5.75))
stopifnot(near(sd_rez, c(1.26, 0.66, 0.92)), near(lev$statistic, 4.37), near(lev$p, 0.015, 0.0005),
          lev$df1 == 2L, lev$df2 == 126L,
          identical(as.numeric(top$id[1:2]), c(93, 9)), all(top$protest == "žádný"),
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
          near(c(sb$lower.CL[1], sb$upper.CL[1]), c(-0.80, -0.03)),
          near(sb$sexism.trend[1] / sm$sexism.trend[1], 2.8, 0.15))
# Participant 93 contributes to the large HC3 error of the no-protest slope, but not alone:
# without her the robust SE drops from 0.38 to 0.30, still well above the classical 0.19.
sh_bez93 <- emm_df(emmeans::emtrends(model_bez93, ~ protest, var = "sexism",
                                     vcov. = sandwich::vcovHC(model_bez93, type = "HC3")))
stopifnot(near(sh_bez93$SE[1], 0.30), sh_bez93$SE[1] > 1.5 * sm$SE[1])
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
          all(vif_centrovany < 1.2), near(max(vif_centrovany), 1.16),
          names(which.max(vif_centrovany)) == "pozice", near(vif_centrovany[["k_protest"]], 1.13),
          near(boot_ci["k_protest:sexism_c", ], c(-0.11, 1.29), 0.01))

# Standardized coefficients: only liking and sexism_c standardized, products formed afterwards.
beta_koef <- function(x) summary(x)$coefficients
bm <- beta_koef(beta_moderace)
bs <- beta_koef(beta_sympatie)
z_data <- dplyr::mutate(analyza, liking = as.numeric(scale(liking)), sexism_c = as.numeric(scale(sexism_c)))
rucne <- lm(liking ~ pozice + (k_protest + k_typ) * sexism_c, data = z_data)
sd_l <- sd(analyza$liking); sd_s <- sd(analyza$sexism_c)
stopifnot(isTRUE(all.equal(unname(bm[, "Estimate"]), unname(coef(rucne)))),
          near(c(sd_l, sd_s), c(1.09, 0.82)),
          near(bm["k_protest", c("Estimate", "CI.Lower", "CI.Upper")], c(0.36, -0.04, 0.72)),
          near(bm["k_protest:sexism_c", c("Estimate", "CI.Lower", "CI.Upper", "Pr(Boot)")],
               c(0.41, -0.08, 0.93, 0.099), 0.006),
          near(bm["k_protest:sexism_c", "Estimate"], coef(model_moderace)[["k_protest:sexism_c"]] * sd_s / sd_l, 1e-8),
          near(bm["k_protest", "Estimate"] + c(-1, 1) * bm["k_protest:sexism_c", "Estimate"], c(-0.05, 0.76)),
          near(bm["pozicevrcholový management", "Estimate"], -0.69),
          near(summary(beta_moderace)$r.squared, 0.209, 0.0005),
          near(betaDelta::BetaDelta(model_moderace)$est[["k_protest:sexism_c"]], 0.19),
          near(bs["k_protest:sexism_c", c("Estimate", "CI.Lower", "CI.Upper")], c(0.49, -0.09, 1.16)),
          near(bs["k_protest", c("Estimate", "CI.Lower", "CI.Upper")], c(0.36, -0.03, 0.72)),
          near(bs["sexism_c", "Estimate"], 0.19), near(bm["sexism_c", "Estimate"], 0.16),
          near(bs["pozicevrcholový management", "Estimate"], -0.69))

# Optional section: spread of ratings by condition and perceived sexism.
var_tab <- variabilita |>
  dplyr::summarise(n = dplyr::n(), M = mean(liking), SD = sd(liking), min = min(liking),
                   max = max(liking), .by = c(protest, sexismus_tercil)) |>
  dplyr::arrange(protest, sexismus_tercil)
vysoky <- variabilita[variabilita$protest == "žádný" & variabilita$sexism > 5.5, ]
vysoky <- vysoky[order(vysoky$liking), ]
rozptyl_koef <- function(model) {
  out <- broom::tidy(model, conf.int = TRUE)
  out[match(c("k_protest", "k_protest:sexism_c"), out$term), c("estimate", "conf.low", "conf.high", "p.value")]
}
vr <- rozptyl_koef(model_rozptyl)
vr93 <- rozptyl_koef(model_rozptyl_bez93)
stopifnot(identical(levels(variabilita$sexismus_tercil), c("[2.87,4.71]", "(4.71,5.5]", "(5.5,7]")),
          nrow(var_tab) == 9L, all(var_tab$n >= 11L & var_tab$n <= 18L),
          identical(var_tab$n[c(1, 3)], c(16L, 11L)),
          near(var_tab$SD[c(3, 6, 9)], c(2.05, 0.61, 0.51)),
          near(var_tab$SD[c(1, 4, 7)], c(1.20, 0.94, 0.75)),
          near(var_tab$min[c(3, 6, 9)], c(1, 5, 5.66)), var_tab$max[3] == 7,
          near(var_tab$M[c(3, 6, 9)], c(4.65, 6.14, 6.30)),
          nrow(vysoky) == 11L, sum(vysoky$liking >= 6) == 5L, sum(vysoky$liking <= 3.66) == 4L,
          near(vysoky$liking[5:6], c(4.66, 4.83)),
          sum(vysoky$pozice[1:4] == "vrcholový management") == 3L,
          all(c(9, 122, 99) %in% vysoky$id), !(107 %in% vysoky$id),
          near(unlist(vr[1, ]), c(-0.27, -0.50, -0.03, 0.025), 0.006),
          near(unlist(vr[2, 1:3]), c(-0.07, -0.35, 0.21)), near(vr$p.value[2], 0.62, 0.006),
          near(unlist(vr93[1, 1:3]), c(-0.21, -0.42, -0.01)),
          near(unlist(vr93[2, ]), c(-0.33, -0.58, -0.07, 0.012), 0.006),
          nrow(diagnostika_bez93) == 128L)

# Final task: response appropriateness.
rm_r <- reakce |>
  dplyr::summarise(M = mean(respappr), .by = protest) |>
  dplyr::arrange(protest)
sr <- emm_df(smernice_r)
er <- emm_df(emmeans::contrast(emmeans::emmeans(model_r_faktor, ~ protest | sexism,
                                                 at = list(sexism = hodnoty_r)),
                               method = kontrasty_r[minus]))
kr <- emm_df(emmeans::contrast(emmeans::emtrends(
  model_r_faktor, ~ protest, var = "sexism",
  vcov. = sandwich::vcovHC(model_r_faktor, type = "HC3")), method = kontrasty_r))
jn_r <- interactions::johnson_neyman(model_r_jn, pred = k_protest, modx = sexism, plot = FALSE)
sd_r <- tapply(residuals(model_r), reakce$protest, sd)
stopifnot(nrow(reakce) == 129L, near(rm_r$M, c(3.87, 5.15, 5.48)),
          near(summary(model_r)$r.squared, 0.473, 0.0005),
          near(koef(model_r, "k_protest")[1:3], c(1.08, 0.68, 1.48)),
          near(koef(model_r, "k_typ")[1:3], c(0.27, -0.17, 0.70)),
          near(koef(model_r, "pozicestřední management")[1:3], c(-0.73, -1.30, -0.17)),
          near(koef(model_r, "pozicevrcholový management")[1:3], c(-1.42, -1.93, -0.91)),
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

cat("PASS lesson 12: all chunks and solutions, csv2 import, data check, descriptives,",
    "indicator and contrast coding, centring, block test, conditional effects, Johnson-Neyman interval,",
    "diagnostics, robust errors, sensitivity analysis, collinearity, bootstrap, standardized coefficients,",
    "spread of ratings (optional section) and standalone final solution.\n")
