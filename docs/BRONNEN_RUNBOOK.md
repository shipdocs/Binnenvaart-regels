# Bronnen Runbook

Laatst bijgewerkt: 25-02-2026

Doel: deze workflow houdt de repo volledig, verifieerbaar en doorzoekbaar.

## 1) Catalogus bijwerken

Bewerk `catalog/regelingen.tsv` met per regeling:

- primaire `bron_url`
- juiste `local_path`
- `volledigheid` (`volledig` of `onvolledig`)

## 2) Lockfile bouwen

Offline (alleen lokale integriteitscheck):

```bash
scripts/build-sources-lock.sh
```

Online (probeert bron-URL's te controleren):

```bash
scripts/build-sources-lock.sh --online
```

Output:

- `catalog/sources.lock.tsv`

## 3) Gaps rapporteren

```bash
scripts/report-gaps.sh
```

Dit toont direct welke regelsets nog `needs_work` zijn.

## 4) Foutpagina-captures detecteren

```bash
scripts/report-invalid-captures.sh
```

Deze checkt op bekende markers van blokkade/404/challenge pagina's die per ongeluk als bron zijn opgeslagen.

## 5) PDF extractie voor zoekbaarheid

```bash
scripts/extract-pdfs.sh
```

Alleen echte PDF's (`application/pdf`) worden verwerkt naar `search-text/`.

## 6) Zoeken in alle tekstbronnen

```bash
scripts/search.sh "artikel 1.06"
```

Zoekt in `md`, `html`, `txt` (incl. `search-text/` indien aanwezig).

## Kwaliteitsregels

- Gebruik canonieke bron-URL's zonder datumsegment als dat kan.
- Markeer een set pas als `volledig` als de lokale tekst daadwerkelijk de volledige bron is.
- Bestanden met verkeerde extensie of foutpagina-inhoud tellen niet als geldige bron.
