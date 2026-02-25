# Dify Cloud Setup - Binnenvaartregels AI Knowledge Base

## OVERZICHT

Deze gids legt uit hoe je de binnenvaartregels repository omzet in een AI-powered knowledge base met Dify Cloud. Kapiteins kunnen dan natuurlijke vragen stellen en krijgen direct antwoorden uit BPR, RPR, ADN en andere reglementen.

---

## WAAROM DIFY?

- ✅ **Markdown support** - Directe integratie met onze .md bestanden
- ✅ **Multi-format** - Ondersteunt ook PDF, DOCX, HTML
- ✅ **Open Source** - Code beschikbaar op GitHub
- ✅ **Free Tier** - Gratis voor kleine projecten
- ✅ **Multi-LLM** - Ondersteunt OpenAI, Anthropic, local LLMs
- ✅ **Chatbot** - Kant-en-klare AI assistent
- ✅ **API** - Integratie met apps/websites mogelijk

---

## STAP 1: Dify Account Aanmaken

### 1.1 Registratie

1. Ga naar **https://cloud.dify.ai**
2. Klik op **"Sign up"**
3. Registreer met:
   - Email, of
   - Google account, of
   - GitHub account

### 1.2 Free Tier Limits

| Kenmerk | Free Tier | Pro |
|---------|-----------|-----|
| Knowledge bases | 5 | Onbeperkt |
| Documents per KB | 100 | Onbeperkt |
| AI chats/maand | 200 | 10.000+ |
| LLM calls | Inbegrepen | Meer nodig |
| Kosten | **€0** | Vanaf €29/maand |

---

## STAP 2: Knowledge Base Maken

### 2.1 Nieuwe Knowledge Base

1. Na inloggen: klik **"Knowledge"** in linker menu
2. Klik **"Create Knowledge Base"**
3. Invullen:
   - **Name:** `Binnenvaartregels`
   - **Description:** `Complete Nederlandse en Europese binnenvaartregelgeving - BPR, RPR, ADN, en meer`
   - **Icon:** Kies een boot/schip icoon
   - Klik **"Create"**

### 2.2 Upload Methode Kiezen

Dify ondersteunt 3 methoden:

| Methode | Wanneer gebruiken? |
|---------|-------------------|
| **Local File** | Een paar bestanden uploaden |
| **Notion Sync** | Notion database integreren |
| **Website Crawl** | Website scraper (niet voor ons) |

Kies **"Local File"** voor onze repository.

---

## STAP 3: Documenten Uploaden

### 3.1 Repository Voorbereiden

Onze repository heeft veel markdown bestanden. De belangrijkste voor AI:

```
binnenvaart-regels/
├── bpr/
│   ├── hoofdstuk-04-navigatie-uitgebreid.md    ⭐ UPLOAD
│   ├── hoofdstuk-05-gevaarlijke-stoffen-uitgebreid.md  ⭐ UPLOAD
│   └── volledig-bpr.md                          ⭐ UPLOAD
├── rpr/
│   ├── hoofdstuk-04-verkeersregels-uitgebreid.md  ⭐ UPLOAD
│   ├── hoofdstuk-05-sluizen-bruggen-uitgebreid.md  ⭐ UPLOAD
│   ├── hoofdstuk-06-gevaarlijke-stoffen-uitgebreid.md  ⭐ UPLOAD
│   └── rpr-volledig.md                          ⭐ UPLOAD
├── adn/
│   └── adn-volledig.md                          ⭐ UPLOAD
├── nederland/
│   ├── westerschelde/README.md                  ⭐ UPLOAD
│   ├── gent-terneuzen/README.md                 ⭐ UPLOAD
│   └── communicatie/README.md                   ⭐ UPLOAD
├── docs/
│   └── KAPTEINS_VRAGEN.md                      ⭐⭐ UPLOAD (belangrijk!)
└── ALLES_REGLEMENTEN.md                         ⭐ UPLOAD
```

### 3.2 Uploaden

**Manier 1: Individuele bestanden**
1. In Dify: klik **"Upload Document"**
2. Selecteer bestand(en) van je computer
3. Wacht tot verwerking voltooid is

**Manier 2: Hele directory (aanbevolen)**
1. Download repository als ZIP: https://github.com/jouw-gebruiker/Binnenvaart-regels/archive/refs/heads/main.zip
2. Pak ZIP uit
3. Selecteer alle .md bestanden (bovenstaande lijst)
4. Drag & drop in Dify

### 3.3 Upload Instellingen

Bij upload, Dify vraagt om instellingen:

| Instelling | Aanbevolen waarde | Waarom |
|------------|-------------------|---------|
| **Segmentation Rule** | Automatic | Dify bepaalt beste chunks |
| **Segmentation Method** | By Title | Behoudt structuur |
| **Chunk Size** | 800-1000 tokens | Balans tussen context en relevantie |
| **Chunk Overlap** | 50-100 tokens | Voorkomt dat info tussen chunks valt |

Klik **"Upload & Process"**

### 3.4 Verwerking

Dify doet nu automatisch:
1. **Extractie** - Tekst uit markdown halen
2. **Chunking** - Opsplitsen in stukken
3. **Embedding** - Omzetten in vectors (getallen)
4. **Indexing** - Opslaan in vector database

Dit duurt:
- Klein (1-10 bestanden): 1-2 minuten
- Medium (10-50 bestanden): 5-10 minuten
- Groot (50+ bestanden): 15-30 minuten

---

## STAP 4: AI Assistant Maken

### 4.1 Nieuwe Assistant

1. Klik **"Studio"** in bovenste menu
2. Klik **"Create Assistant"**
3. Kies **"Blank Assistant"** (of template "Customer Support")

### 4.2 Assistant Configureren

**Basis Instellingen:**

```
Name: Binnenvaart Assistient
Description: Ik help kapiteins en schippers met vragen over Nederlandse en Europese binnenvaartregels, inclusief BPR, RPR, ADN, sluizen, bruggen, en meer.
Avatar: Kies een boot/schip icoon
```

**Instructions (Systeem Prompt):**

```
Je bent een behulpzame assistent voor binnenvaartregels. Je hebt toegang tot:

1. BPR (Binnenvaartpolitiereglement) - Nederlandse binnenwateren
2. RPR (Rheinpolizeireglement) - Rijnvaartregels
3. ADN - Gevaarlijke stoffen
4. Westerschelde reglementen
5. Kanaal Gent-Terneuzen
6. Veelvoorkomende kapteinsvragen

ANTWOORD REGELS:
- Wees specifiek - citeer artikelnummers waar mogelijk
- Geef praktijkvoorbeelden
- Noem bronnen (bijv. "Volgens BPR artikel 4.01...")
- Wees duidelijk over voorrangsbepalingen
- Bij twijfel: raadpleeg officieële bronnen
- Wees proactief: waarschuw voor veelgemaakte fouten

TAAL:
- Antwoord in Nederlands (tenzij anders gevraagd)
- Gebruik scheepvaartterminologie correct
- Wees duidelijk en concreet

Als je niet weet, zeg dat eerlijk en stel voor om contact op te nemen met de autoriteiten.
```

**Knowledge Base Koppelen:**

1. Scrol naar **"Context"**
2. Klik **"Add"** bij Knowledge Base
3. Selecteer `Binnenvaartregels`
4. Instellingen:
   - **Retrieval Mode:** Semantic Search (aanbevolen) of Full Text Search
   - **Top K:** 3-5 (aantal relevante chunks)
   - **Score Threshold:** 0.5 (relevantie drempel)

**Model Kiezen:**

| Model | Voordelen | Kosten |
|------|-----------|--------|
| **GPT-4o** | Beste kwaliteit | ~€1 per 1M tokens |
| **GPT-4o-mini** | Goedkoper, sneller | ~€0.15 per 1M tokens (aanbevolen!) |
| **Claude 3.5 Sonnet** | Langere context | Via Anthropic API |
| **Ollama (Local)** | Volledig gratis | Vereist lokale setup |

**Aanbevolen:** Start met **GPT-4o-mini** (goodkoop + snel + goed)

### 4.3 Opslaan en Testen

1. Klik **"Create"** of **"Save"**
2. Rechts verschijnt **"Preview"** paneel
3. Test met vragen:
   - "Welke voorrangsbepalingen gelden op de Rijn?"
   - "Hoe snel mag ik varen in een Nederlandse haven?"
   - "Wat moet ik melden bij een sluis op de Westerschelde?"

---

## STAP 5: Geavanceerde Features

### 5.1 RAG Instellingen Optimaliseren

**Semantic Search (Aanbevolen)**
- Zoekt op betekenis (vectoren)
- Goed voor: "Wat zijn de regels voor..."

**Full Text Search**
- Zoekt op exacte woorden
- Goed voor: "Artikel 4.01 BPR"

**Hybrid Search**
- Combineert beide
- Beste resultaten, maar trager

### 5.2 Citaties Tonen

In Assistant instellingen:
```
Citations: AAN
Quote Template: Volgens {bestand}, sectie "{titel}": {citaat}
```

Dit zorgt voor vertrouwen - kapiteins zien waar antwoord vandaan komt.

### 5.3 Meerere Knowledge Bases

Je kunt aparte KB maken voor:
- `BPR-Regels` - Alleen BPR documentatie
- `RPR-Regels` - Alleen Rijnvaart
- `ADN-Stoffen` - Alleen gevaarlijke stoffen
- `Kapteins-Vragen` - Alleen Q&A

Vervolgens in Assistant meerdere KB toevoegen voor gerichtere antwoorden.

---

## STAP 6: Integratie Opties

### 6.1 Web Chatbot

Dify biedt embeddable chat widget:

1. In Assistant: klik **"Share"**
2. Kopieer embed code:
```html
<script>
  window.difyChatbotConfig = {
    token: 'jouw-token-hier'
  }
</script>
<script src="https://udify.app/embed.min.js"></script>
```
3. Voeg toe aan website (bijv. binnenvaartkennis.nl)

### 6.2 API Access

Voor eigen applicaties:

```bash
curl -X POST 'https://api.dify.ai/v1/chat-messages' \
  -H 'Authorization: Bearer jouw-api-key' \
  -H 'Content-Type: application/json' \
  -d '{
    "query": "Wat zijn de snelheidsbeperkingen op de Rijn?",
    "user": "gebruiker-123",
    "conversation_id": "optioneel-existent-gesprek"
  }'
```

### 6.3 Slack/Teams Integration

Koppel aan interne communicatie:
- Scheepvaartbedrijven kunnen intern vragen
- Directe antwoorden uit reglementen

---

## STAP 7: Onderhoud en Updates

### 7.1 Nieuwe Regels Toevoegen

Als er nieuwe reglementen zijn:

1. Voeg toe aan repository
2. In Dify Knowledge Base: klik **"Sync"** of upload nieuwe versie
3. Dify verwerkt automatisch

### 7.2 Documenten Bewerken

Als document fout bevat:
1. In repository bewerken
2. In Dify: document verwijderen en opnieuw uploaden
3. Of: Dify auto-sync (indien geconfigureerd)

### 7.3 Performance Monitoring

In Dify dashboard:
- **Analytics** - Welke vragen worden gesteld?
- **Usage** - Hoeveel AI calls?
- **Feedback** - Waren antwoorden nuttig?

---

## PRAKTIJKVOORBEELDEN

### Voorbeeld 1: Kapitein Vraagt

**Vraag:** "Ik wil van Rotterdam naar Antwerpen varen, welke regels gelden?"

**AI Antwoord:**
> Voor de route Rotterdam → Antwerpen gelden:
>
> 1. **BPR** - Nederlandse wateren (Rotterdam tot Bergen op Zoom)
>    - Rechts houden van vaargeul (BPR 4.01)
>    - Maximum snelheid: 15 km/u in bebouwde kom (BPR 4.03)
>
> 2. **Westerschelde** - Van Bergen op Zoom tot Belgische grens
>    - Loodsverplichting voor zeeschepen
>    - VTS rapportage verplicht
>    - Getijden: reken met 2-3 uur rondom hoogwater
>
> 3. **Kanaal Gent-Terneuzen** - Tot Gent
>    - Sluisprocedure: 15 minuten vooraf melden
>    - Maximum diepgang: 12,50 meter
>    - Marifoon kanaal 18 of 22
>
> *Bron: BPR hoofdstuk 4, Westerschelde reglement, Kanaal Gent-Terneuzen*

### Voorbeeld 2: Gevaarlijke Stoffen

**Vraag:** "Mag ik benzine vervoer op de Rijn?"

**AI Antwoord:**
> Ja, benzine vervoer op de Rijn is toegestaan onder voorwaarden:
>
> **ADN Classificatie:**
> - UN 1203
> - Klasse 3 (vlambare vloeistoffen)
> - verplichte certificering bemanning
>
> **RPR Extra Eisen:**
> - Tankercertificaat vereist
> - Aangifte bij elke sluis (15-30 min vooraf)
> - Notitie boordverblijf in 3 talen (DE/FR/NL)
>
> **Procedure:**
> 1. Melden bij sluis: "Sluis [naam], tanker met [hoeveelheid] ton benzine, klasse 3, UN 1203"
> 2. Wachten op specifieke instructies
> 3. Extra voorzichtigheid in sluis (niet roken, geen andere schepen in sluis tegelijk)
>
> *Bron: RPR artikel 6, ADN klasse 3, BPR hoofdstuk 5*

---

## KOSTENOVERZICHT

### Dify Cloud Pricing

| Tier | Prijs | Limits |
|------|-------|--------|
| **Sandbox** | €0 | 200 AI chats/maand |
| **Professional** | €29/maand | 3.000 AI chats/maand |
| **Team** | €99/maand | 10.000 AI chats/maand |
| **Enterprise** | Custom | Onbeperkt |

**Voor Binnenvaartregels:**
- Start: Sandbox tier (gratis!)
- Bij populair: Upgraden naar Professional

**Extra kosten:**
- LLM API calls (OpenAI/Anthropic)
  - GPT-4o-mini: ~€0.02 per 100 vragen
  - GPT-4o: ~€0.15 per 100 vragen
  - Local LLM: Gratis

---

## ALTERNATIEFEN

### Niet zeker over Dify?

**Andere cloud RAG platforms:**
- **FastGPT** (tryfastgpt.ai) - Vergelijkbaar, Chinees
- **Flowise** (flowiseai.com) - Open source, self-host
- **LangChain** - Technical, meer code
- **Custom RAG** - Qdrant + eigen code

**Lokale opties (volledig offline):**
- **Ollama + Obsidian** - Volledig privacy
- **GPT4All** - Local LLM
- **PrivateGPT** - Local RAG

---

## VEELVOORKOMENDE PROBLEMEN

### Probleem: Upload mislukt

**Oplossing:**
- Check bestandsgrootte (< 10MB per bestand)
- Check formaat (alleen .md, .pdf, .docx, .txt)
- Probeer kleiner bestand eerst

### Probleem: Antwoord niet accuraat

**Oplossing:**
- Verhoog "Top K" (meer chunks)
- Verlaag "Score Threshold" (0.3 of 0.4)
- Gebruik "Full Text Search" voor exacte termen
- Check of juiste documenten geüpload zijn

### Probleem: Te duur

**Oplossing:**
- Gebruik GPT-4o-mini in plaats van GPT-4o
- Of: Local LLM via Ollama (gratis!)
- Of: Overweeg self-hosted Dify (server kosten ~€20/maand)

---

## NEXT STEPS

### Na setup:

1. **Testen** - Stel 20-30 testvragen
2. **Feedback verzamelen** - Laat collega's testen
3. **Optimaliseren** - Pas instructies en settings aan
4. **Lanceren** - Maak beschikbaar voor kapiteins
5. **Monitoren** - Check analytics maandelijks

### Toekomstige uitbreidingen:

- [ ] Meerdere talen (EN, DE, FR)
- [ ] Mobile app
- [ ] Integratie met marifoon systemen
- [ ] Realtime sluistijden
- [ ] Weather integration

---

## BRONNEN

- **Dify Docs:** https://docs.dify.ai
- **Dify GitHub:** https://github.com/langgenius/dify
- **Video Tutorials:** https://youtube.com/@difyai
- **Community:** https://discord.gg/difyai

---

*Laatst bijgewerkt: 2025*
*Versie: Dify Cloud v1.0*
*Auteur: Binnenvaartregels Project*
