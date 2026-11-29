# R101: Praktický úvod do R

Česká učebnice pro studenty psychologie bez předchozí zkušenosti s programováním, vytvořená jako [Quarto Book](https://quarto.org/docs/books/).

**[Otevřít učebnici na webu](https://reckak.github.io/R101-textbook/)**

## Rychlé spuštění

Otevřete `R101-textbook.Rproj` v RStudiu. Potřebujete R, Quarto a balíčky z [instalačního skriptu](scripts/00_instalace_balicku.R); instalaci spusťte jednorázově podle potřeby.

Z kořene projektu spusťte průběžný náhled:

```sh
quarto preview
```

Celou knihu vykreslíte příkazem:

```sh
quarto render
```

Výstup je v `_book/`, úvodní stránka v `_book/index.html`.

## Kde co najít

- `index.qmd` a `quarto/`: úvod, kapitoly a společné styly; pořadí a nastavení knihy určuje `_quarto.yml`.
- `scripts/` a `screenshots/`: podkladové skripty, instalace balíčků a snímky RStudia.
- [data/README.md](data/README.md): původ dat a pravidla veřejných výukových výřezů.
- `tests/`: otázky pro IS MUNI; technické kontroly jsou v `quarto/_verification/`.
- `osnova/`: heslovité obsahy lekcí pro Interaktivní osnovu v IS MUNI.
- `opakovani/`: samostatné opakování testů 1–7 s řešeními, mimo knihu (viz [provozní návod](docs/provoz.md)).
- `podklady/`: zhuštěné podklady k semináři s kódem pro živou ukázku, mimo knihu (viz [provozní návod](docs/provoz.md)).
- [AGENTS.md](AGENTS.md): pravidla tvorby a úprav; [quarto/README.md](quarto/README.md): autorská rozhodnutí a záznamy ověření.
- [docs/provoz.md](docs/provoz.md): podrobná instalace, přehled souborů, kontroly a publikování.
- [docs/mapa_ucebnice.md](docs/mapa_ucebnice.md) a [docs/terminologie.md](docs/terminologie.md): podrobná osnova kapitol a slovník zavedených pojmů pro tvorbu dalších lekcí; jejich shodu s knihou ověřuje `Rscript --vanilla quarto/_verification/check-dokumentace.R`.

## Kontroly a publikování

Při obsahové úpravě ověřte kód, řešení a vykreslení upravené kapitoly. Při přidání kapitoly nebo změně společné konfigurace, stylů či navigace ověřte celou knihu. U samotné dokumentace bez dopadu na knihu stačí kontrola obsahu, odkazů a rozdílů; render není nutný. Podrobnosti a pravidla pro testy uvádějí [AGENTS.md](AGENTS.md) a [provozní návod](docs/provoz.md).

Úplná kontrola po vykreslení celé knihy používá tyto příkazy (kontrola HTML vyžaduje Node.js a Playwright, viz provozní návod):

```sh
Rscript --vanilla quarto/_verification/check-r.R
node quarto/_verification/check-html.cjs
```

Změny připravujte v samostatné větvi a předávejte pull requestem. GitHub Actions při PR ověří celou knihu; po změně `main` ji po úspěšných kontrolách publikuje na GitHub Pages. Sloučení samo nepotvrzuje úspěšné nasazení. Nastavení, závislosti a kontrolu veřejného webu popisuje [provozní návod](docs/provoz.md).

## Licence

Text učebnice včetně obrázků, cvičení a otázek pro IS MUNI je k dispozici pod licencí [CC BY 4.0](LICENSE-TEXT.md). Zdrojový kód, tedy skripty a ukázky kódu v kapitolách, je pod [licencí MIT](LICENSE). Žádná z obou licencí se nevztahuje na data ve složce `data/` ani na materiály třetích stran; jejich původ uvádí [data/README.md](data/README.md).
