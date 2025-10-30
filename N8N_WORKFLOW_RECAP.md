# 🔄 N8N Workflow - Recapitulare Completă

## 📊 Overview General

Workflow-ul are **8 Agenți AI** + noduri auxiliare, organizați într-un pipeline secvențial cu 2 branch-uri opționale (CV Processing + Jira).

---

## 🎯 Flow Principal (Obligatoriu)

### 1️⃣ **Webhook Trigger** - Punctul de Start
```
┌─────────────────────────────────┐
│  Webhook: Receive Document      │
│  URL: /webhook/analyze-project  │
└─────────────────────────────────┘
```

**Ce face:**
- Primește request POST de la Flutter
- Input: Document (base64 sau text) + opțiuni (process_cvs, create_jira_board)
- E punctul de intrare în workflow

**Date primite:**
```json
{
  "document_text": "text sau",
  "document_base64": "base64 string",
  "document_filename": "requirements.pdf",
  "process_cvs": false,
  "create_jira_board": false
}
```

---

### 2️⃣ **Agent 1: Extract Requirements** 🤖
```
┌─────────────────────────────────┐
│  Claude API Call                │
│  Model: claude-sonnet-4         │
└─────────────────────────────────┘
```

**Ce face:**
- Primește documentul (text sau PDF direct)
- Extrage cerințe funcționale și non-funcționale
- Identifică contextul proiectului și constrângerile

**Prompt simplu:**
> "Analizează acest document și extrage cerințele funcționale, non-funcționale, contextul și constrângerile în format JSON structurat."

**Output:**
```json
{
  "project_name": "Platformă E-commerce",
  "functional_requirements": [
    {"id": "FR-01", "title": "...", "description": "...", "priority": "high"}
  ],
  "non_functional_requirements": [
    {"id": "NFR-01", "category": "performance", "description": "..."}
  ],
  "context": {...},
  "constraints": {...}
}
```

---

### 3️⃣ **Parse Requirements JSON**
```
┌─────────────────────────────────┐
│  JavaScript Code Node           │
│  Parse JSON response            │
└─────────────────────────────────┘
```

**Ce face:**
- Preia textul răspuns de la Claude
- Parse-uiește JSON-ul
- Pregătește datele pentru următorul agent

**Cod simplu:**
```javascript
const requirements = JSON.parse($input.first().json.response);
return { json: requirements };
```

---

### 4️⃣ **Agent 2: Tech Stack Advisor** 🤖
```
┌─────────────────────────────────┐
│  Claude API Call                │
│  Input: Requirements            │
└─────────────────────────────────┘
```

**Ce face:**
- Primește cerințele de la Agent 1
- Analizează ce tehnologii se potrivesc
- Sugerează stack complet: Frontend, Backend, Database, Cloud

**Prompt simplu:**
> "Pe baza acestor cerințe, sugerează stack-ul tehnologic optim cu justificări pentru fiecare alegere."

**Output:**
```json
{
  "tech_stack": {
    "frontend": {
      "primary": "React + Next.js",
      "justification": "...",
      "alternatives": ["Vue.js"]
    },
    "backend": {
      "language": "Node.js",
      "framework": "NestJS"
    },
    "database": {
      "type": "SQL",
      "technology": "PostgreSQL"
    }
  }
}
```

---

### 5️⃣ **Agent 3: Complexity Estimator** 🤖
```
┌─────────────────────────────────┐
│  Claude API Call                │
│  Input: Requirements + Stack    │
└─────────────────────────────────┘
```

**Ce face:**
- Primește requirements + tech stack
- Pentru fiecare cerință, estimează:
  - Complexity score (1-10)
  - Story points (Fibonacci: 1, 2, 3, 5, 8, 13, 21)
  - Ore de lucru
  - Dependencies între features
- Calculează totale și timeline

**Prompt simplu:**
> "Estimează complexitatea fiecărei cerințe în story points și ore, apoi calculează totalurile și timeline-ul proiectului."

**Output:**
```json
{
  "feature_estimates": [
    {
      "requirement_id": "FR-01",
      "complexity_score": 5,
      "story_points": 8,
      "hours_estimate": 64,
      "breakdown": {
        "frontend": 24,
        "backend": 24,
        "testing": 16
      }
    }
  ],
  "summary": {
    "total_story_points": 60,
    "total_hours": 480,
    "estimated_weeks": 12
  }
}
```

---

### 6️⃣ **Agent 4: Cost Calculator** 💰
```
┌─────────────────────────────────┐
│  JavaScript Code Node           │
│  NO AI - doar calcule           │
└─────────────────────────────────┘
```

**Ce face:**
- Primește estimările de ore
- Convertește ore în zile (÷8)
- Pe baza complexității, decide componența echipei
- Calculează costuri per rol × zile
- Adaugă buffer 15%

**Logica:**
```javascript
// Ore → Zile
const totalDays = totalHours / 8;

// Echipă pe baza complexității
if (complexity === 'high') {
  team = {
    tech_lead: 1,
    senior_dev: 2,
    mid_dev: 2,
    devops: 1,
    qa: 1,
    pm: 1
  }
}

// Calcul cost
const costPerRole = days × dailyRate;
const totalCost = sum(allRoleCosts);
const withBuffer = totalCost × 1.15;
```

**Output:**
```json
{
  "cost_analysis": {
    "team_composition": {
      "tech_lead": 1,
      "senior_developer": 2,
      ...
    },
    "costs": {
      "base_cost": 190500,
      "total_estimated_cost": 219075,
      "currency": "EUR"
    },
    "man_days": {
      "total_man_days": 510
    }
  }
}
```

---

### 7️⃣ **Agent 5: Team Profile Generator** 🤖
```
┌─────────────────────────────────┐
│  Claude API Call                │
│  Input: Requirements + Costs    │
└─────────────────────────────────┘
```

**Ce face:**
- Primește requirements + team composition
- Pentru fiecare rol din echipă, generează:
  - Skills must-have
  - Skills nice-to-have
  - Job description
  - Keywords pentru CV matching

**Prompt simplu:**
> "Pe baza echipei necesare, creează profiluri detaliate pentru fiecare rol: skills, experiență, responsabilități și keywords pentru CV matching."

**Output:**
```json
{
  "team_profiles": [
    {
      "role": "Senior Full-Stack Developer",
      "must_have_skills": ["React", "Node.js", "PostgreSQL"],
      "nice_to_have_skills": ["TypeScript", "Docker"],
      "years_experience": "5+",
      "cv_keywords": ["React", "Node", "Full-stack"],
      "daily_rate_eur": 400
    }
  ]
}
```

---

## 🔀 Branch 1: CV Processing (Opțional)

### Condiție
```
IF process_cvs === true
  → Procesează CV-urile
ELSE
  → Skip la final
```

### 8️⃣ **Agent 6: CV Parser** 🤖
```
┌─────────────────────────────────┐
│  Claude API Call                │
│  Input: CV Text (per CV)        │
└─────────────────────────────────┘
```

**Ce face:**
- Rulează pentru FIECARE CV din listă
- Extrage informații structurate: nume, skills, experiență, educație

**Prompt simplu:**
> "Extrage din acest CV: nume, email, skills (categorii: languages, frameworks, databases, tools), experiență și educație în format JSON."

**Output (per CV):**
```json
{
  "candidate_name": "John Doe",
  "email": "john@example.com",
  "experience_years": 5,
  "skills": {
    "languages": ["JavaScript", "Python"],
    "frameworks": ["React", "Django"],
    "databases": ["PostgreSQL"]
  },
  "experience": [...]
}
```

---

### 9️⃣ **Agent 7: CV Matcher** 🤖
```
┌─────────────────────────────────┐
│  Claude API Call                │
│  Input: CV Info + Team Profiles │
└─────────────────────────────────┘
```

**Ce face:**
- Primește CV-ul parsed + toate profilurile cerute
- Compară skills candidat cu fiecare rol
- Calculează match score (0-100)
- Identifică gaps și strengths
- Recomandă: Strong Yes / Yes / Maybe / No

**Prompt simplu:**
> "Compară acest candidat cu fiecare rol din echipă. Calculează match score, identifică skills care se potrivesc și cele care lipsesc, și oferă o recomandare."

**Output:**
```json
{
  "candidate_name": "John Doe",
  "role_matches": [
    {
      "role": "Senior Developer",
      "match_score": 85,
      "matched_skills": ["React", "Node.js"],
      "missing_skills": ["TypeScript"],
      "recommendation": "Yes"
    }
  ],
  "best_fit_role": "Senior Developer",
  "best_fit_score": 85
}
```

---

## 🔀 Branch 2: Jira Board Creation (Opțional)

### Condiție
```
IF create_jira_board === true
  → Creează board Jira
ELSE
  → Skip la final
```

### 🔟 **Agent 8: Jira Structure Generator** 🤖
```
┌─────────────────────────────────┐
│  Claude API Call                │
│  Input: Requirements + Estimates│
└─────────────────────────────────┘
```

**Ce face:**
- Primește requirements + estimări
- Creează structura Jira:
  - Epics (grupuri mari)
  - User Stories (per feature)
  - Tasks (breakdown tehnic)
  - Acceptance criteria

**Prompt simplu:**
> "Generează structura Jira: Epics pentru module mari, User Stories pentru fiecare cerință, și Tasks pentru implementare. Include story points și acceptance criteria."

**Output:**
```json
{
  "epics": [
    {
      "summary": "User Management",
      "description": "All user-related features"
    }
  ],
  "stories": [
    {
      "epic_name": "User Management",
      "summary": "As a user, I want to register",
      "story_points": 5,
      "priority": "High",
      "acceptance_criteria": [
        "User can enter email and password",
        "Email validation works"
      ]
    }
  ]
}
```

---

### 1️⃣1️⃣ **Jira - Create Epic**
```
┌─────────────────────────────────┐
│  Jira API Node                  │
│  Action: Create Issue (Epic)    │
└─────────────────────────────────┘
```

**Ce face:**
- Pentru fiecare Epic din structură
- Creează Epic în Jira prin API
- Returnează Epic ID

---

### 1️⃣2️⃣ **Jira - Create Story**
```
┌─────────────────────────────────┐
│  Jira API Node                  │
│  Action: Create Issue (Story)   │
└─────────────────────────────────┘
```

**Ce face:**
- Pentru fiecare Story din structură
- Creează Story în Jira
- Link-uiește cu Epic-ul corespunzător
- Setează story points, priority, labels

---

## 📤 Final: Webhook Response

```
┌─────────────────────────────────┐
│  Respond to Webhook             │
│  Return JSON to Flutter         │
└─────────────────────────────────┘
```

**Ce face:**
- Agregă toate rezultatele
- Returnează JSON complet către Flutter
- Include toate datele: requirements, tech stack, costs, team profiles, CV matches (dacă există), Jira status

**Response final:**
```json
{
  "status": "success",
  "message": "Project analysis complete",
  "data": {
    "requirements": {...},
    "tech_stack": {...},
    "estimates": {...},
    "costs": {...},
    "team_profiles": {...},
    "cv_matches": [...] sau null,
    "jira_created": true sau false
  }
}
```

---

## 🎯 Diagrama Vizuală Simplificată

```
START (Flutter Upload)
    ↓
[Webhook Trigger]
    ↓
[Agent 1] Extract Requirements → JSON
    ↓
[Agent 2] Suggest Tech Stack
    ↓
[Agent 3] Estimate Complexity
    ↓
[Agent 4] Calculate Costs (JS)
    ↓
[Agent 5] Generate Team Profiles
    ↓
    ├──→ [IF process_cvs?]
    │        ↓ YES
    │    [Agent 6] Parse CVs (loop)
    │        ↓
    │    [Agent 7] Match CVs
    │
    └──→ [IF create_jira?]
             ↓ YES
         [Agent 8] Generate Jira Structure
             ↓
         [Jira API] Create Epics
             ↓
         [Jira API] Create Stories
    ↓
[Webhook Response] → Flutter
    ↓
END (Display Results)
```

---

## ⚡ Timpul de Execuție

| Secțiune | Timp |
|----------|------|
| Agent 1-5 (principal) | 30-45 sec |
| CV Processing (5 CVs) | +60-90 sec |
| Jira Creation | +20-30 sec |
| **Total** | **~2-3 min** |

---

## 🔑 Puncte Cheie de Reținut

### 1. **Agenții AI (Claude) fac analiza:**
- Agent 1: Extrage cerințe
- Agent 2: Sugerează tech stack
- Agent 3: Estimează complexitate
- Agent 5: Generează profiluri team
- Agent 6-7: Procesează CV-uri
- Agent 8: Generează structura Jira

### 2. **Agent 4 (JavaScript) face calcule:**
- Nu folosește AI
- Doar matematică: ore → zile → costuri
- Mai rapid și mai ieftin

### 3. **Flow-ul e secvențial:**
- Fiecare agent depinde de output-ul precedentului
- Datele "curg" de la un agent la altul
- Branch-urile (CV + Jira) sunt opționale

### 4. **N8N orchestrează totul:**
- Face trigger la agenți în ordine
- Pasează date între noduri
- Gestionează condiții (IF)
- Returnează rezultatul final

---

## 💡 Cum să Gândești Workflow-ul

Gândește-te la workflow ca la o **linie de asamblare**:

1. **Materia primă** = Document de cerințe
2. **Stația 1** = Extrage informații
3. **Stația 2** = Analizează tehnologii
4. **Stația 3** = Estimează efort
5. **Stația 4** = Calculează cost
6. **Stația 5** = Definește echipa
7. **Stații opționale** = CV matching + Jira
8. **Produs final** = Raport complet JSON

Fiecare "stație" (agent) primește input de la stația anterioară, procesează, și dă output pentru următoarea.

---

## ❓ Întrebări Frecvente

**Q: De ce Agent 4 nu e AI?**
A: Calculele matematice simple (ore × rate) sunt mai rapide și mai precise în JavaScript decât cu AI.

**Q: Pot sări peste un agent?**
A: Nu în flow-ul principal (1-5). Da pentru branch-uri opționale (CV + Jira).

**Q: Pot schimba ordinea agenților?**
A: Nu, ordinea e logică: trebuie mai întâi cerințele, apoi tech stack, apoi estimări etc.

**Q: Ce se întâmplă dacă un agent eșuează?**
A: Workflow-ul se oprește și returnează eroare. Poți adăuga error handling în N8N.

**Q: Pot adăuga mai mulți agenți?**
A: Da! Workflow-ul e modular. Poți adăuga agenți pentru: security analysis, market research, competitor analysis etc.

---

Acum e clar? Vrei să aprofundăm vreun agent specific sau vreo parte a workflow-ului? 🚀
