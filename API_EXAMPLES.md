# 📡 API Examples - Project Analyzer

## 🔵 Request Examples

### 1. Analiză Simplă (fără CV, fără Jira)

```json
POST http://localhost:5678/webhook/analyze-project

{
  "document_text": "Vreau să creez o aplicație de e-commerce pentru vânzarea de produse handmade. Aplicația trebuie să permită: înregistrare utilizatori, catalog produse cu filtrare, coș de cumpărături, checkout cu plată online (card și PayPal), sistem de review-uri, panou admin pentru gestionare produse și comenzi. Trebuie să fie responsive și să suporte minimum 1000 utilizatori concurenți. Buget: 50.000 EUR, Termen: 4 luni.",
  "document_filename": "requirements.txt",
  "process_cvs": false,
  "create_jira_board": false
}
```

### 2. Analiză cu PDF Document (Base64)

```json
POST http://localhost:5678/webhook/analyze-project

{
  "document_base64": "JVBERi0xLjQKJeLjz9MKMyAwIG9iago8PC9MZW5ndGg...",
  "document_filename": "project_requirements.pdf",
  "process_cvs": false,
  "create_jira_board": false
}
```

### 3. Analiză Completă (cu CV-uri și Jira)

```json
POST http://localhost:5678/webhook/analyze-project

{
  "document_text": "Document cu cerințe...",
  "document_filename": "requirements.txt",
  "process_cvs": true,
  "cv_files": [
    {
      "cv_text": "John Doe\nSenior Full-Stack Developer\n5+ years experience with React, Node.js, PostgreSQL...",
      "cv_filename": "john_doe.txt"
    },
    {
      "cv_text": "Jane Smith\nDevOps Engineer\n3 years experience with AWS, Docker, Kubernetes...",
      "cv_filename": "jane_smith.txt"
    }
  ],
  "create_jira_board": true,
  "jira_project_key": "ECOM"
}
```

---

## 🟢 Response Examples

### Response Succes - Analiză Completă

```json
{
  "status": "success",
  "message": "Project analysis complete",
  "data": {
    "requirements": {
      "project_name": "Platformă E-commerce Handmade",
      "description": "Aplicație web pentru vânzarea produselor handmade cu funcționalități complete de e-commerce",
      "functional_requirements": [
        {
          "id": "FR-01",
          "title": "Înregistrare și Autentificare Utilizatori",
          "description": "Utilizatorii pot să se înregistreze cu email/parolă și să se autentifice. Opțional login cu Google/Facebook.",
          "priority": "high"
        },
        {
          "id": "FR-02",
          "title": "Catalog Produse cu Filtrare",
          "description": "Afișare produse în grid cu imagini, prețuri, descrieri. Filtre: categorie, preț, rating, disponibilitate.",
          "priority": "high"
        },
        {
          "id": "FR-03",
          "title": "Coș de Cumpărături",
          "description": "Utilizatorii pot adăuga/elimina produse, modifica cantități, vedea total.",
          "priority": "high"
        },
        {
          "id": "FR-04",
          "title": "Checkout și Plată Online",
          "description": "Procesare comenzi cu integrare Stripe (card) și PayPal. Confirmare email.",
          "priority": "high"
        },
        {
          "id": "FR-05",
          "title": "Sistem Review-uri",
          "description": "Clienți pot lăsa review-uri și rating-uri (1-5 stele) pentru produse cumpărate.",
          "priority": "medium"
        },
        {
          "id": "FR-06",
          "title": "Panou Admin",
          "description": "Administratori pot gestiona produse (CRUD), vizualiza comenzi, modifica status comenzi.",
          "priority": "high"
        }
      ],
      "non_functional_requirements": [
        {
          "id": "NFR-01",
          "category": "performance",
          "description": "Aplicația trebuie să suporte minimum 1000 utilizatori concurenți",
          "metric": "1000+ concurrent users, <2s page load time"
        },
        {
          "id": "NFR-02",
          "category": "usability",
          "description": "Design responsive compatibil cu mobile, tablet, desktop",
          "metric": "Compatible cu toate device-urile moderne"
        },
        {
          "id": "NFR-03",
          "category": "security",
          "description": "Securitate plăți online conform PCI-DSS, encriptare date sensibile",
          "metric": "SSL/TLS, tokenizare date card, autentificare securizată"
        },
        {
          "id": "NFR-04",
          "category": "scalability",
          "description": "Arhitectură scalabilă pentru creștere viitoare",
          "metric": "Horizontal scaling capability"
        }
      ],
      "context": {
        "domain": "E-commerce / Retail",
        "target_users": "Vânzători produse handmade și cumpărători interesați de produse artizanale",
        "business_goals": [
          "Facilitare vânzare produse handmade online",
          "Experiență de cumpărare simplă și sigură",
          "Creștere încredere prin sistem review-uri"
        ]
      },
      "constraints": {
        "budget": "50.000 EUR",
        "timeline": "4 luni (16 săptămâni)",
        "tech_constraints": [
          "Trebuie să suporte 1000+ utilizatori concurenți"
        ]
      }
    },
    "tech_stack": {
      "tech_stack": {
        "frontend": {
          "primary": "React + Next.js",
          "justification": "Next.js oferă SSR pentru SEO mai bun (esențial pentru e-commerce), React pentru UI interactiv, ecosistem matur",
          "alternatives": ["Vue.js + Nuxt.js", "Angular"],
          "learning_curve": "mediu",
          "libraries": [
            "Redux Toolkit (state management)",
            "React Query (data fetching)",
            "Tailwind CSS (styling)",
            "Stripe Elements (payment UI)",
            "React Hook Form (forms)"
          ]
        },
        "backend": {
          "language": "Node.js",
          "framework": "Express.js sau NestJS",
          "justification": "NestJS oferă structură enterprise-ready, TypeScript native, scalabil. Express pentru simplicitate dacă echipa e mică.",
          "alternatives": ["Django (Python)", "Laravel (PHP)"],
          "learning_curve": "mediu"
        },
        "database": {
          "type": "SQL + NoSQL hybrid",
          "technology": "PostgreSQL (primary) + Redis (caching)",
          "justification": "PostgreSQL pentru date tranzacționale (comenzi, utilizatori), Redis pentru sessions și caching performanță",
          "alternatives": ["MySQL + MongoDB", "MongoDB"]
        },
        "infrastructure": {
          "cloud": "AWS sau DigitalOcean",
          "containerization": "Docker + Docker Compose",
          "ci_cd": "GitHub Actions",
          "justification": "AWS pentru scalabilitate enterprise, DigitalOcean pentru cost-efficiency startup. Docker pentru consistență dev/prod."
        },
        "authentication": "Auth0 sau NextAuth.js",
        "additional_tools": [
          "Stripe + PayPal SDKs (plăți)",
          "SendGrid (email notifications)",
          "Cloudinary (image hosting)",
          "Sentry (error monitoring)",
          "Google Analytics (tracking)"
        ]
      },
      "architecture_pattern": "Monolith modulat (cu opțiune viitoare microservices)",
      "scalability_notes": "Arhitectură permite horizontal scaling prin load balancing, database replication, CDN pentru assets"
    },
    "estimates": {
      "feature_estimates": [
        {
          "requirement_id": "FR-01",
          "title": "Înregistrare și Autentificare",
          "complexity_score": 5,
          "story_points": 8,
          "hours_estimate": 64,
          "breakdown": {
            "frontend": 24,
            "backend": 24,
            "testing": 16
          },
          "dependencies": [],
          "risks": ["Securitate autentificare", "Integrare OAuth providers"],
          "notes": "Folosim Auth0/NextAuth pentru simplificare"
        },
        {
          "requirement_id": "FR-02",
          "title": "Catalog Produse cu Filtrare",
          "complexity_score": 6,
          "story_points": 13,
          "hours_estimate": 104,
          "breakdown": {
            "frontend": 48,
            "backend": 40,
            "testing": 16
          },
          "dependencies": [],
          "risks": ["Performanță query-uri cu multe filtre", "UX filtrare complexă"],
          "notes": "Necesită optimizare database indexes, eventual Elasticsearch pentru search avansat"
        },
        {
          "requirement_id": "FR-03",
          "title": "Coș de Cumpărături",
          "complexity_score": 4,
          "story_points": 5,
          "hours_estimate": 40,
          "breakdown": {
            "frontend": 20,
            "backend": 12,
            "testing": 8
          },
          "dependencies": ["FR-01"],
          "risks": [],
          "notes": "Relativ standard, folosim Redis pentru persistență session"
        },
        {
          "requirement_id": "FR-04",
          "title": "Checkout și Plată Online",
          "complexity_score": 8,
          "story_points": 13,
          "hours_estimate": 104,
          "breakdown": {
            "frontend": 32,
            "backend": 48,
            "testing": 24
          },
          "dependencies": ["FR-03"],
          "risks": ["Securitate PCI-DSS", "Handling payment failures", "Integrare multiple payment providers"],
          "notes": "Critică - necesită teste extensive și error handling robust"
        },
        {
          "requirement_id": "FR-05",
          "title": "Sistem Review-uri",
          "complexity_score": 5,
          "story_points": 8,
          "hours_estimate": 64,
          "breakdown": {
            "frontend": 24,
            "backend": 24,
            "testing": 16
          },
          "dependencies": ["FR-01", "FR-04"],
          "risks": ["Spam reviews", "Moderare conținut"],
          "notes": "Adaugă validare: doar cumpărători pot lăsa review"
        },
        {
          "requirement_id": "FR-06",
          "title": "Panou Admin",
          "complexity_score": 7,
          "story_points": 13,
          "hours_estimate": 104,
          "breakdown": {
            "frontend": 48,
            "backend": 40,
            "testing": 16
          },
          "dependencies": ["FR-02"],
          "risks": ["Securitate access control"],
          "notes": "Poate folosi template admin (React Admin, AdminJS) pentru accelerare"
        }
      ],
      "summary": {
        "total_story_points": 60,
        "total_hours": 480,
        "estimated_weeks": 12,
        "team_size_recommended": 4,
        "complexity_level": "medium-high"
      },
      "module_breakdown": {
        "frontend": {"hours": 196, "percentage": 41},
        "backend": {"hours": 188, "percentage": 39},
        "database": {"hours": 24, "percentage": 5},
        "devops": {"hours": 24, "percentage": 5},
        "testing": {"hours": 96, "percentage": 20}
      },
      "phases": [
        {"phase": "Setup & Architecture", "weeks": 1},
        {"phase": "Core Development", "weeks": 8},
        {"phase": "Integration & Testing", "weeks": 2},
        {"phase": "Deployment & Polish", "weeks": 1}
      ]
    },
    "costs": {
      "cost_analysis": {
        "estimates": {
          "total_story_points": 60,
          "total_hours": 480,
          "estimated_weeks": 12,
          "team_size_recommended": 4,
          "complexity_level": "medium-high"
        },
        "team_composition": {
          "tech_lead": 1,
          "senior_developer": 2,
          "mid_developer": 2,
          "devops": 1,
          "qa_engineer": 1,
          "ui_ux_designer": 0.5,
          "project_manager": 1
        },
        "cost_breakdown": {
          "tech_lead": {
            "fte": 1,
            "days": 60,
            "daily_rate": 500,
            "total_cost": 30000
          },
          "senior_developer": {
            "fte": 2,
            "days": 120,
            "daily_rate": 400,
            "total_cost": 48000
          },
          "mid_developer": {
            "fte": 2,
            "days": 120,
            "daily_rate": 300,
            "total_cost": 36000
          },
          "devops": {
            "fte": 1,
            "days": 60,
            "daily_rate": 450,
            "total_cost": 27000
          },
          "qa_engineer": {
            "fte": 1,
            "days": 60,
            "daily_rate": 250,
            "total_cost": 15000
          },
          "ui_ux_designer": {
            "fte": 0.5,
            "days": 30,
            "daily_rate": 350,
            "total_cost": 10500
          },
          "project_manager": {
            "fte": 1,
            "days": 60,
            "daily_rate": 400,
            "total_cost": 24000
          }
        },
        "costs": {
          "base_cost": 190500,
          "buffer_15_percent": 28575,
          "total_estimated_cost": 219075,
          "currency": "EUR"
        },
        "man_days": {
          "total_man_days": 510,
          "per_role": {
            "tech_lead": 60,
            "senior_developer": 120,
            "mid_developer": 120,
            "devops": 60,
            "qa_engineer": 60,
            "ui_ux_designer": 30,
            "project_manager": 60
          }
        },
        "timeline": {
          "estimated_weeks": 12,
          "with_team": "12 săptămâni cu echipa propusă"
        }
      }
    },
    "team_profiles": {
      "team_profiles": [
        {
          "role": "Tech Lead / Solution Architect",
          "fte": 1.0,
          "seniority": "senior",
          "must_have_skills": [
            "Node.js/TypeScript",
            "React/Next.js",
            "PostgreSQL",
            "System architecture",
            "Cloud (AWS/Azure)",
            "API design (REST/GraphQL)"
          ],
          "nice_to_have_skills": [
            "Microservices",
            "E-commerce domain experience",
            "Payment integrations",
            "Security best practices"
          ],
          "years_experience": "7+",
          "responsibilities": [
            "Define solution architecture",
            "Setup CI/CD pipelines",
            "Code reviews și mentoring",
            "Technical decisions și best practices",
            "Database schema design"
          ],
          "soft_skills": [
            "Leadership",
            "Communication",
            "Problem-solving",
            "Mentoring"
          ],
          "cv_keywords": [
            "Tech Lead",
            "Solution Architect",
            "Node.js",
            "React",
            "PostgreSQL",
            "AWS",
            "Microservices",
            "E-commerce"
          ],
          "daily_rate_eur": 500,
          "job_description": "Căutăm un Tech Lead experimentat care să conducă dezvoltarea unei platforme e-commerce moderne. Responsabilități: definire arhitectură, mentoring echipă, implementare features complexe, asigurare calitate cod."
        },
        {
          "role": "Senior Full-Stack Developer",
          "fte": 2.0,
          "seniority": "senior",
          "must_have_skills": [
            "React + Next.js",
            "Node.js + Express/NestJS",
            "PostgreSQL/MySQL",
            "REST APIs",
            "Git"
          ],
          "nice_to_have_skills": [
            "TypeScript",
            "Redis",
            "Docker",
            "Payment APIs (Stripe)",
            "Testing (Jest, Cypress)"
          ],
          "years_experience": "5+",
          "responsibilities": [
            "Dezvoltare features full-stack",
            "Implementare logic backend",
            "Creare componente React",
            "Optimizare performanță",
            "Code reviews"
          ],
          "soft_skills": [
            "Team player",
            "Autonomie",
            "Attention to detail"
          ],
          "cv_keywords": [
            "Full-Stack",
            "React",
            "Node.js",
            "PostgreSQL",
            "Next.js",
            "TypeScript"
          ],
          "daily_rate_eur": 400,
          "job_description": "Senior Full-Stack Developers pentru dezvoltarea unei platforme e-commerce cu React/Next.js și Node.js. Experiență cu aplicații scalabile și payment integrations este un plus."
        },
        {
          "role": "Mid-Level Full-Stack Developer",
          "fte": 2.0,
          "seniority": "mid",
          "must_have_skills": [
            "JavaScript/TypeScript",
            "React",
            "Node.js",
            "SQL databases",
            "Git"
          ],
          "nice_to_have_skills": [
            "Next.js",
            "Redis",
            "Testing frameworks",
            "API integration"
          ],
          "years_experience": "3-4",
          "responsibilities": [
            "Implementare features conform specificațiilor",
            "Bug fixing",
            "Unit testing",
            "Documentare cod",
            "Colaborare cu designeri"
          ],
          "soft_skills": [
            "Eager to learn",
            "Communication",
            "Reliability"
          ],
          "cv_keywords": [
            "JavaScript",
            "React",
            "Node.js",
            "Full-Stack",
            "SQL"
          ],
          "daily_rate_eur": 300,
          "job_description": "Mid-Level Developers pentru extinderea echipei de dezvoltare. Vei lucra pe features variate și vei avea șansa să crești tehnic alături de seniori."
        },
        {
          "role": "DevOps Engineer",
          "fte": 1.0,
          "seniority": "mid-senior",
          "must_have_skills": [
            "Docker & Kubernetes",
            "CI/CD (GitHub Actions, Jenkins)",
            "Cloud (AWS, GCP, Azure)",
            "Linux administration",
            "Infrastructure as Code (Terraform)"
          ],
          "nice_to_have_skills": [
            "Monitoring (Prometheus, Grafana)",
            "Security best practices",
            "Database administration",
            "CDN setup"
          ],
          "years_experience": "4+",
          "responsibilities": [
            "Setup și mentenanță infrastructură cloud",
            "Configurare CI/CD pipelines",
            "Monitoring și alerting",
            "Security hardening",
            "Database backups și replication"
          ],
          "soft_skills": [
            "Problem-solving",
            "Automation mindset",
            "Documentation"
          ],
          "cv_keywords": [
            "DevOps",
            "Docker",
            "Kubernetes",
            "AWS",
            "CI/CD",
            "Terraform"
          ],
          "daily_rate_eur": 450,
          "job_description": "DevOps Engineer pentru setup infrastructură cloud, CI/CD, monitoring. Experiență cu AWS și containerization este esențială."
        },
        {
          "role": "QA Engineer",
          "fte": 1.0,
          "seniority": "mid",
          "must_have_skills": [
            "Manual testing",
            "Automated testing (Selenium, Cypress)",
            "API testing (Postman)",
            "Bug tracking (Jira)",
            "Test case writing"
          ],
          "nice_to_have_skills": [
            "Performance testing",
            "Security testing basics",
            "CI/CD integration",
            "JavaScript pentru test automation"
          ],
          "years_experience": "3+",
          "responsibilities": [
            "Creare test plans și test cases",
            "Automated testing setup",
            "Regression testing",
            "Bug reporting și tracking",
            "UAT coordination"
          ],
          "soft_skills": [
            "Attention to detail",
            "Communication",
            "Analytical thinking"
          ],
          "cv_keywords": [
            "QA",
            "Testing",
            "Cypress",
            "Selenium",
            "Automation",
            "Jira"
          ],
          "daily_rate_eur": 250,
          "job_description": "QA Engineer pentru asigurarea calității produsului. Vei crea și executa teste automate și manuale, vei identifica bug-uri și vei colabora strâns cu developers."
        },
        {
          "role": "UI/UX Designer",
          "fte": 0.5,
          "seniority": "mid",
          "must_have_skills": [
            "Figma / Sketch",
            "User research",
            "Wireframing",
            "Prototyping",
            "Responsive design"
          ],
          "nice_to_have_skills": [
            "HTML/CSS basics",
            "Design systems",
            "E-commerce UX patterns",
            "Accessibility (WCAG)"
          ],
          "years_experience": "3+",
          "responsibilities": [
            "Design interfață utilizator",
            "Creare wireframes și mockups",
            "User research și testing",
            "Iterare design pe baza feedback",
            "Colaborare cu developers pentru implementare"
          ],
          "soft_skills": [
            "Creativity",
            "Empathy",
            "Communication",
            "Flexibility"
          ],
          "cv_keywords": [
            "UI/UX",
            "Figma",
            "User experience",
            "Responsive design",
            "E-commerce"
          ],
          "daily_rate_eur": 350,
          "job_description": "UI/UX Designer (part-time) pentru crearea unei experiențe de utilizare excelente. Vei lucra pe design-ul complet al aplicației și vei colabora cu developers."
        },
        {
          "role": "Project Manager",
          "fte": 1.0,
          "seniority": "mid-senior",
          "must_have_skills": [
            "Agile/Scrum",
            "Jira/Asana",
            "Stakeholder management",
            "Risk management",
            "Budget tracking"
          ],
          "nice_to_have_skills": [
            "Technical background",
            "E-commerce domain knowledge",
            "PMP/CSM certification"
          ],
          "years_experience": "5+",
          "responsibilities": [
            "Planning și tracking proiect",
            "Daily standups și sprint planning",
            "Comunicare cu stakeholders",
            "Risk management",
            "Budget și timeline monitoring",
            "Resource allocation"
          ],
          "soft_skills": [
            "Leadership",
            "Communication",
            "Organization",
            "Problem-solving",
            "Negotiation"
          ],
          "cv_keywords": [
            "Project Manager",
            "Scrum",
            "Agile",
            "Jira",
            "Stakeholder management"
          ],
          "daily_rate_eur": 400,
          "job_description": "Project Manager pentru coordonarea echipei de dezvoltare a platformei e-commerce. Experiență cu proiecte IT și metodologii Agile este obligatorie."
        }
      ],
      "hiring_priority": [
        "Tech Lead / Solution Architect",
        "Senior Full-Stack Developer",
        "DevOps Engineer",
        "Mid-Level Full-Stack Developer",
        "Project Manager",
        "QA Engineer",
        "UI/UX Designer"
      ],
      "onboarding_plan": "Săptămâna 1: Setup environment, arhitectură overview, assignment taskuri simple. Săptămâna 2-3: Pair programming cu seniori, code reviews, incrementare complexitate taskuri."
    },
    "cv_matches": null,
    "jira_created": false
  }
}
```

### Response cu CV Matching

```json
{
  "status": "success",
  "data": {
    "cv_matches": [
      {
        "candidate_name": "John Doe",
        "role_matches": [
          {
            "role": "Senior Full-Stack Developer",
            "match_score": 92,
            "matched_skills": ["React", "Node.js", "PostgreSQL", "TypeScript", "Docker"],
            "missing_skills": ["Payment APIs"],
            "seniority_match": true,
            "strengths": [
              "Strong React și Next.js experience (4 ani)",
              "Experiență cu PostgreSQL și optimizare queries",
              "A lucrat pe proiecte e-commerce similare"
            ],
            "concerns": [
              "Nu menționează experiență cu Stripe/PayPal APIs"
            ],
            "recommendation": "Strong Yes",
            "notes": "Candidat excelent, perfect pentru rolul de Senior Developer. A lucrat pe SaaS și e-commerce în trecut."
          },
          {
            "role": "Tech Lead / Solution Architect",
            "match_score": 75,
            "matched_skills": ["Node.js", "React", "PostgreSQL", "AWS", "System architecture"],
            "missing_skills": ["Team leadership experience"],
            "seniority_match": false,
            "strengths": ["Technical skills foarte solide"],
            "concerns": ["Nu are experiență de lead/architect documentată"],
            "recommendation": "Maybe",
            "notes": "Poate fi considerat pentru Tech Lead dacă echipa e mică sau dacă poate demonstra experiență de leadership în interviu."
          }
        ],
        "best_fit_role": "Senior Full-Stack Developer",
        "best_fit_score": 92,
        "overall_recommendation": "Strong candidate - perfect fit pentru Senior Developer role"
      }
    ]
  }
}
```

---

## 🔴 Error Responses

### Eroare Validare

```json
{
  "status": "error",
  "message": "Validation failed",
  "errors": [
    "document_text or document_base64 is required",
    "document_filename is required"
  ]
}
```

### Eroare API Claude

```json
{
  "status": "error",
  "message": "Claude API error",
  "details": "Rate limit exceeded. Please try again later."
}
```

### Eroare Jira

```json
{
  "status": "partial_success",
  "message": "Analysis complete but Jira creation failed",
  "data": {
    "requirements": {...},
    "jira_error": "Invalid project key or insufficient permissions"
  }
}
```

---

## 📝 Notes

1. **Document Size Limits**: 
   - Text: max 50KB
   - PDF: max 10MB

2. **Processing Time**:
   - Simple analysis: 30-60 seconds
   - With CVs (5 CVs): 2-3 minutes
   - With Jira creation: +30 seconds

3. **Rate Limits**:
   - Claude API: Check your plan limits
   - Recommended: max 10 requests/minute

4. **Best Practices**:
   - Pentru documente mari, folosește `document_base64`
   - Pentru multiple CV-uri, procesează în batches de 10
   - Include `document_filename` pentru tracking
