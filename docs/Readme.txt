================================================================================
PLATFORMA SHKOLLORE - MENAXHIMI I KLUBEVE, PROJEKTEVE DHE MATERIALEVE MESIMORE
Dokumentacion Arkitekturor dhe Regjister Vendimesh (Readme.txt)
================================================================================

RREGULL I MIREMBAJTJES (NON-DESTRUCTIVE):
- Ky skedar perditesohet ne menyre shtuese (append / zgjerim seksionesh).
- Kurre mos fshi ose mbishkruaj IP-te, portat, historikun, repositorët ose
  vendimet arkitekturore te meparshme.
- Cdo vendim i ri, kerkese e re ose ndryshim komponenti shtohet me date ne
  seksionet perkatese dhe ne Historikun e Ndryshimeve (Changelog).

--------------------------------------------------------------------------------
1. PERMBLEDHJE E PROJEKTIT
--------------------------------------------------------------------------------
- Qellimi: Platforme shkollore per menaxhimin e nxenesve, mesuesve, klubeve te
  shkolles, hapesirave te punes (workspaces), projekteve te nxenesve (ngarkim,
  versionim, vleresim) dhe shperndarjen e materialeve mesimore nga mesuesit.
- Autentikimi dhe Autorizimi: Lidhje me Active Directory (AD) te shkolles per
  nxenesit dhe mesuesit, leshim JWT tokens dhe autorizim i bazuar ne role dhe
  grupe (RBAC).
- Faza aktuale: Analize dhe Arkitekture (pa kod aplikacioni ende).
- Data e inicializimit te ketij dokumenti: 2026-12-29
[Sinkronizuar 2026-12-31 — Përditësimi #40]:
- Faza aktuale: Te 10 repository-t (frontendC, backendC, authC, routeC, dbC,
  clubC, storageC, gatewayC, queueC, backupC) jane te implementuar dhe te
  sinkronizuar deri ne Bllokun 2 (Perditesimet #1-#39) + mbylljen e devijimeve
  Hapi 40A (migracioni 012, RBAC, Separation of Duties, integriteti DB,
  statistikat, backupC dhe sinkronizimi i dokumentacionit). Hapi i radhes:
  40B (frontendC UI) dhe me pas Blloku 3 (Manuali Zyrtar i Projekteve G1-G6).

--------------------------------------------------------------------------------
2. INFRASTRUKTURA DHE ARKITEKTURA BAZE
--------------------------------------------------------------------------------
- Platforma e virtualizimit: Proxmox LXC (cdo sherbim ne kontejner CT te dedikuar)
- Ekzekutimi i sherbimeve: Docker ne secilin CT
- Menaxhimi i kodit: Git (cdo sherbim ka repo-n e vet te pavarur - polyrepo)
- SubNeti i dedikuar: 192.168.200.0/24
- Pika e vetme e hyrjes (Single Entry Point): CT 147 (gatewayC)

Tabela e Komponenteve / Kontejnereve (Proxmox LXC):

| CT  | Emri (Spec) | Direktoria / Repo | IP                | Përgjegjësia Kryesore                                                                 | Portat | Teknologjia      |
|-----|-------------|-------------------|-------------------|---------------------------------------------------------------------------------------|--------|------------------|
| 128 | frontendC   | frontendC/        | 192.168.200.40/24 | Nderfaqja e perdoruesit (UI)                                                          | TBD    | TBD              |
| 129 | backendC    | backendC/         | 192.168.200.41/24 | Orkestruesi kryesor dhe logjika baze e biznesit                                       | TBD    | TBD              |
| 142 | authC       | authC/            | 192.168.200.42/24 | Autentikimi me Active Directory (AD) dhe leshimi i JWT tokens                         | TBD    | TBD (AD/LDAP)    |
| 143 | routeC      | routeC/           | 192.168.200.43/24 | Policy & RBAC Engine (kontrolli i levizjeve dhe privilegjeve te nxenesve/mesuesve)    | TBD    | TBD              |
| 144 | dbC         | dbC/              | 192.168.200.44/24 | Databaza relacionale e platformes                                                     | TBD    | TBD (RDBMS)      |
| 145 | clubC       | clubC/            | 192.168.200.45/24 | Menaxhimi i klubeve, hapesirave te punes (workspaces), projekteve dhe materialeve     | TBD    | TBD              |
| 146 | storage     | storageC/         | 192.168.200.46/24 | Object Storage (S3/MinIO) me Presigned URLs dhe Versioning per skedare e materiale    | TBD    | S3 / MinIO       |
| 147 | gatewayC    | gatewayC/         | 192.168.200.47/24 | Reverse Proxy & API Gateway (pika e vetme e hyrjes per trafikun)                      | TBD    | TBD              |
| 148 | queueC      | queueC/           | 192.168.200.48/24 | Message Broker & Cache (Redis) per detyrat ne sfond dhe sesionet                      | TBD    | Redis            |
| 149 | backup      | backupC/          | 192.168.200.49/24 | Sherbimi i automatizuar i backup-eve per databazen dhe storage                        | TBD    | TBD              |

--------------------------------------------------------------------------------
3. GJENDJA AKTUALE E DIREKTORISE DHE REPOSITORËVE GIT (Skanim: 2026-12-29)
--------------------------------------------------------------------------------
- Rrenja e projektit: \\192.168.20.81\andi\Projektet 2026 2027\club
- Gjendja e skedareve ne rrenje (para krijimit te ketij skedari):
  - Nuk kishte Readme.txt, docker-compose.yml, .env.example apo kod burimor.
  - Direktoria rrenje nuk eshte nje repository Git (cdo nen-direktori eshte repo
    e vecante).
- Nen-direktorite ekzistuese (10 repository Git te ndara, dega: main, nga 1
  commit fillestar "Initial commit", me vetem skedarin .gitattributes qe ben
  normalizimin LF me "* text=auto"):
  - authC     -> https://github.com/andigjetahf/authC.git
  - backendC  -> https://github.com/andigjetahf/backendC.git
  - backupC   -> https://github.com/andigjetahf/backupC.git
  - clubC     -> https://github.com/andigjetahf/clubC.git
  - dbC       -> https://github.com/andigjetahf/dbC.git
  - frontendC -> https://github.com/andigjetahf/frontendC.git
  - gatewayC  -> https://github.com/andigjetahf/gatewayC.git
  - queueC    -> https://github.com/andigjetahf/queueC.git
  - routeC    -> https://github.com/andigjetahf/routeC.git
  - storageC  -> https://github.com/andigjetahf/storageC.git

- Vërejtje emërtimi:
  - CT 146 permendet si "storage" ne pershkrimin fillestar, ndersa direktoria
    dhe Git repo quhen "storageC".
  - CT 149 permendet si "backup" ne pershkrimin fillestar, ndersa direktoria
    dhe Git repo quhen "backupC".
  - [Konfirmuar 2026-12-29]: Emertimet zyrtare jane CT 146 = storageC dhe
    CT 149 = backupC, ne perputhje me emrat e direktorive dhe repo-ve.
- Vërejtje mbi .gitattributes:
  - Te gjitha repo-t permbajne "* text=auto" (perputhshmeri e mire mes zhvillimit
    ne Windows dhe deploy-it ne kontejnere Linux Proxmox/Docker).
- Vërejtje mbi versionimin e dokumentacionit:
  - Meqe direktoria rrenje nuk eshte Git repo, ky skedar (Readme.txt) ruhet
    momentalisht vetem lokalisht/ne share (duhet vendosur nese do te krijohet
    nje repo e 11-te meta/infra apo do te kopjohet ne repositorë perkates).
  - [Konfirmuar 2026-12-29]: Do te krijohet nje repo e 11-te (platform-docs
    ose infra) ne direktorine rrenje per versionimin e Readme.txt, diagrameve
    dhe dokumentacionit arkitekturor.
  - [Konfirmuar perfundimisht 2026-12-29]: Emri zyrtar i repo-s se 11-te eshte
    "infra" (ruan Readme.txt, diagramet, kontratat API dhe shabllonet Docker
    Compose te infrastruktures; ende e pakrijuar lokalisht/GitHub).
  - [Riorganizuar 2026-12-29]: Direktoria infra/ u krijua dhe mban vetem
    dokumentacionin qendror (README.md, kopjen e sinkronizuar te Readme.txt,
    .env.example master, .gitignore, .gitattributes). Konfigurimet Docker
    Compose u zhvendosen direkt te repo-t individuale ne rrenje (dbC/,
    storageC/, queueC/, gatewayC/, backupC/).
  - [Vendim final 2026-12-29 - ADR-018]: Platforma mban sakte 10 repository
    Git (1 repo = 1 Proxmox CT), pa repo/dosje te 11-te infra/. Dokumentacioni
    master (Readme.txt) ruhet ne rrenje dhe versionohet ne GitHub bashke me
    udhezuesin e deploy-it brenda gatewayC/docs/.

--------------------------------------------------------------------------------
4. REGJISTRI I VENDIMEVE ARKITEKTURORE (ADR LOG)
--------------------------------------------------------------------------------
- [2026-12-29] ADR-001: Izolimi i sherbimeve ne 10 Proxmox LXC (CT 128, 129,
  142-149) ne subnetin 192.168.200.0/24, ku secili CT perdor Git dhe Docker.
- [2026-12-29] ADR-002: Struktura Git "polyrepo" — secili sherbim ka
  repository-n e vet te dedikuar ne GitHub (andigjetahf/*).
- [2026-12-29] ADR-003: Autentikim i centralizuar me Active Directory (CT 142
  authC) me leshim JWT dhe autorizim RBAC ne nje sherbim te dedikuar (CT 143
  routeC).
- [2026-12-29] ADR-004: Object Storage S3-kompatibel / MinIO (CT 146 storageC)
  me Presigned URLs dhe Versioning per skedaret e projekteve dhe materialet.
- [2026-12-29] ADR-005: Redis (CT 148 queueC) per message broker (detyra ne
  sfond) dhe cache/sesione.
- [2026-12-29] ADR-006: CT 147 (gatewayC) sherben si Reverse Proxy dhe API
  Gateway (pika e vetme e hyrjes per trafikun).
- [2026-12-29] ADR-007: Model hibrid AD + DB per autorizimin. Active Directory
  (CT 142 authC) menaxhon autentikimin dhe rolin baze te shkolles (grupe:
  Mesuesit, Nxenesit, IT_Admins + OU e klasave) permes LDAPS (636) me fallback
  LDAP (389) te konfigurueshem ne .env. Rolet dhe lejet brenda klubeve
  menaxhohen ne dbC/routeC (Admin, Drejtoria, Mesues, Koordinator_Klubi, Nxenes).
- [2026-12-29] ADR-008: Regjistrimi ne klube suporton modalitetin open
  (veteregjistrim) dhe approval (me miratim), te konfigurueshem per cdo klub,
  plus shtim manual nga mesuesi/admini. Kufizime: max_members per klub, limit
  global max_clubs_per_student (per vitin aktiv), dhe arkivim read-only sipas
  academic_year (p.sh. 2026-2027) pa fshire historikun.
- [2026-12-29] ADR-009: Projektet jane individuale ose ne grup (2-5 nxenes te
  te njejtit klub). Kufiri standard i ngarkimit eshte 100 MB per skedar (i
  konfigurueshem) ne storageC (MinIO Versioning) per PDF, DOCX, PPTX, ZIP,
  imazhe/video te shkurtra, plus linqe te jashtme (GitHub, Figma, Google Drive,
  YouTube). Workflow: Draft -> Submitted -> Needs_Revision -> Approved/Evaluated
  (me feedback tekstual dhe pike/nivel).
- [2026-12-29] ADR-010: Materialet mesimore organizohen ne Module/Tema,
  ngarkohen nga Mesuesi i klubit dhe Koordinator_Klubi (nese i jepet leja), me
  3 nivele dukshmerie: Club_Only, School_Public, Draft/Scheduled (me publish_at).
- [2026-12-29] ADR-011: Emertimet zyrtare konfirmohen si storageC (CT 146) dhe
  backupC (CT 149). Do te krijohet repo e 11-te (platform-docs ose infra) per
  dokumentacionin arkitekturor dhe Readme.txt.
- [2026-12-29] ADR-012 [PROPOZUAR - ne pritje te konfirmimit final]: Stack-u
  teknologjik i rekomanduar:
  - frontendC: Next.js (React + TypeScript) + Tailwind CSS
  - backendC, authC, routeC, clubC: Nje gjuhe e vetme (rekomandim: Node.js +
    Fastify + TypeScript; alternativa: NestJS ose Python/FastAPI)
  - dbC: PostgreSQL 16 (nje instance, 4 skema te izoluara: auth, route, club,
    core, me perdorues DB te ndare per secilen skeme)
  - storageC: MinIO (S3-compatible) me Presigned URLs via gatewayC
  - queueC: Redis 7
  - gatewayC: Nginx (rekomanduar mbi Traefik per topologji statike LXC) me TLS
- [2026-12-29] ADR-013 [KONFIRMUAR - zevendeson statusin e ADR-012]: Parimi
  Docker-First dhe stack-u perfundimtar:
  - Cdo sherbim ne te 10 CT-te LXC (perfshire gatewayC, dbC, storageC, queueC
    dhe backupC) ekzekutohet ekskluzivisht permes Docker & Docker Compose.
  - frontendC (CT 128): Next.js (React + TypeScript) + Tailwind CSS
  - backendC, authC, routeC, clubC (CT 129, 142, 143, 145): Node.js + Fastify +
    TypeScript
  - dbC (CT 144): PostgreSQL 16 (skemat auth, route, club, core + perdorues DB
    te ndare)
  - storageC (CT 146): MinIO (S3-compatible, Versioning, Presigned URLs)
  - gatewayC (CT 147): Nginx (ne kontejner Docker)
  - queueC (CT 148): Redis 7 (ne kontejner Docker me AOF persistence)
  - backupC (CT 149): Kontejner Docker me cron + pg_dump + MinIO Client (mc)
- [2026-12-29] ADR-014: Repo e 11-te emerohet "infra" (ne direktorine rrenje)
  per Readme.txt, diagramet, kontratat API dhe shabllonet Docker Compose.
- [2026-12-29] ADR-015: Grupi i Drejtorise ne AD konfigurohet via .env
  (p.sh. AD_GROUP_DREJTORIA=Drejtoria) ne auth.ad_group_mappings. Prioriteti
  global i roleve eshte: IT_Admins > Drejtoria > Mesuesit > Nxenesit. (Nese
  nje perdorues Drejtoria drejton edhe nje klub, rolin e klubit e merr ne
  route.club_role_assignments pa humbur qasjen globale read/raporte.)
- [2026-12-29] ADR-016: Faza 1 mbeshtet njoftime in-app (core.notifications
  via worker ne queueC), ndersa arkitektura e worker-it eshte plug-and-play
  per SMTP/Email te aktivizueshem me vone via .env (SMTP_ENABLED=false si
  parazgjedhje).
- [2026-12-29] ADR-017: Vlerat e mjedisit, TLS, NTP dhe politika e backup-it:
  - Domenet e brendshme: klubet.shkolla.local (gatewayC 192.168.200.47) dhe
    storage.klubet.shkolla.local (gatewayC -> storageC 192.168.200.46:9000).
  - TLS/SSL: Certifikata TLS te montuara ne Nginx (gatewayC) te leshuara nga
    CA e brendshme e shkolles (ose self-signed CA per zhvillim) per cookie
    HttpOnly; Secure dhe S3 Presigned URLs.
  - NTP: Kerkohet sinkronizim i detyrueshem NTP mes Active Directory dhe te
    gjithe kontejnereve Proxmox LXC (192.168.200.40 - 192.168.200.49) per
    vlefshmerine e JWT (iat/nbf/exp), LDAPS dhe S3 SigV4 Presigned URLs.
  - AD placeholders: AD_BASE_DN=DC=shkolla,DC=local dhe
    AD_BIND_DN=CN=svc_klubet,OU=ServiceAccounts,DC=shkolla,DC=local (llogari
    sherbimi me least privilege vetem per lexim/autentikim).
  - Backup retention (backupC 192.168.200.49): GFS 7 dite ditore, 4 javore dhe
    12 mujore, me enkriptim (AES-256-CBC PBKDF2) dhe SHA-256 checksum per
    pg_dump (192.168.200.44), mc mirror + manifest versionesh (192.168.200.46)
    dhe arkivin e konfigurimeve/sekreteve. (Shenim teknik: mc mirror sinkronizon
    gjendjen aktuale te objekteve; per replikim te vazhdueshem te gjithe
    historikut te versioneve S3 ne nje target dytesor, rekomandohet MinIO
    Bucket/Site Replication me mc replicate.)
- [2026-12-29] ADR-018 [Zevendeson planin e repo-s se 11-te ne ADR-011/014]:
  Nuk krijohet repo/dosje e 11-te "infra". Mbahen sakte 10 repository Git
  (1 repo = 1 CT ne Proxmox). Dokumentacioni master (Readme.txt) ruhet ne
  rrenje dhe versionohet ne GitHub ne gatewayC/docs/ (se bashku me
  gatewayC/docs/README.md). Variablat referuese te domeneve dhe inventarit te
  IP-ve te CT-ve ruhen ne gatewayC/.env.example.

--------------------------------------------------------------------------------
5. ÇËSHTJE TË HAPURA (PËR T'U QARTËSUAR)
--------------------------------------------------------------------------------
- [x] [Zgjidhur 2026-12-29] Rregullat e regjistrimit ne klube (veteregjistrim,
      miratim nga mesuesi, limiti i nxenesve/klubeve, vite shkollore/sezone).
- [x] [Zgjidhur 2026-12-29] Rolet e detajuara dhe mapimi me grupet e Active
      Directory (nxenes, mesues, koordinator/lider klubi, admin shkolle,
      drejtori/prinder etj.).
- [x] [Zgjidhur 2026-12-29] Formatet dhe madhesia maksimale e projekteve dhe
      materialeve mesimore, si dhe rrjedha e versionimit dhe vleresimit (note,
      feedback, rubrika, grupe apo individuale, dorezim publik/privat).
- [~] [Ne konfirmim 2026-12-29] Stack-u teknologjik i preferuar (frontend,
      backend/clubC/authC/routeC, databaza relacionale, reverse proxy/API
      gateway, dhe nese cdo sherbim ka databazen e tij/skemen e tij apo ndajne
      te gjithe CT 144 dbC). -> Propozimi u shtua ne ADR-012; pritet zgjedhja
      finale (Fastify vs NestJS vs FastAPI; Nginx vs Traefik; emri i repo-s se
      11-te: platform-docs vs infra).
  -> [x] [Zgjidhur 2026-12-29 - ADR-013/ADR-014]: Docker-First, Fastify+TS,
         Next.js+Tailwind, PostgreSQL 16, MinIO, Redis 7, Nginx, cron+pg_dump+mc,
         repo e 11-te "infra".
- [ ] Detajet e rrjetit dhe sigurise: portat, LDAPS/SSL me AD, domen/TLS ne
      gatewayC, politika e backup-it (frekuenca, retention, ruajtja jashte serverit)
      dhe nese do te kete nje repo te vecante meta/docs/infra per Readme.txt dhe
      docker-compose/IaC te perbashket. (Pjeserisht zgjidhur: LDAPS 636/389 dhe
      repo e 11-te u konfirmuan; mbeten portat ekzakte, domeni/certifikata TLS,
      retention i backup-it dhe skanimi/siguria e skedareve te ngarkuar.)
  -> [Perditesuar 2026-12-29]: Portat dhe rregullat e firewall-it u specifikuan
     ne Seksionin 10; mbeten domeni/certifikata TLS e shkolles, politika e
     retention/offsite per backupC, dhe skanimi antivirus/ClamAV (opsional).
- [x] [Zgjidhur 2026-12-29] Konfirmimi i emertimit zyrtar per CT 146 (storage vs
      storageC) dhe CT 149 (backup vs backupC). -> storageC dhe backupC.
- [ ] [E re 2026-12-29] Emrat e sakte te grupeve AD (p.sh. nese Drejtoria ka
      grup te vecante AD) dhe perdorimi i objectGUID si celes i pandryshueshem.
  -> [x] [Zgjidhur 2026-12-29 - ADR-015]: AD_GROUP_DREJTORIA=Drejtoria via .env
         (dhe te gjithe emrat e grupeve te konfigurueshem), prioriteti
         IT_Admins > Drejtoria > Mesuesit > Nxenesit, ad_object_guid si celes.
- [ ] [E re 2026-12-29] Konfirmimi i kontratave API (hapi i ardhshem) dhe
      strategjise se njoftimeve (in-app vetem apo edhe email/SMTP i shkolles).
  -> [Perditesuar 2026-12-29]: Njoftimet u zgjidhen (ADR-016: in-app + SMTP
     plug-and-play); kontratat API u draftuan ne Seksionin 13 (pritet rishikimi
     final para inicializimit te kodit/repo-s "infra").
- [ ] [E re 2026-12-29] Vlerat reale te mjedisit: domeni i brendshem i shkolles
      (p.sh. klubet.shkolla.local dhe storage.klubet.shkolla.local), AD Base DN,
      dhe skeduli/retention i backupC (plus ruajtje jashte serverit/NAS).
  -> [x] [Zgjidhur 2026-12-29 - ADR-017]: klubet.shkolla.local,
         storage.klubet.shkolla.local, CA e brendshme TLS, NTP mes AD & CT
         .40-.49, AD_BASE_DN=DC=shkolla,DC=local, AD_BIND_DN=svc_klubet,
         GFS retention 7d/4w/12m i enkriptuar.
- [ ] [E re 2026-12-29] Faza 1B (pas konfirmimit te Fazes 1A): migracionet e
      plota SQL ne dbC (tabelat auth/route/club/core), skeleton-et Fastify+TS
      (authC, routeC, clubC, backendC) dhe Next.js (frontendC), si dhe ruajtja
      jashte serverit/NAS per backup-et dhe opcionalisht MinIO mc replicate.
  -> [Perditesuar 2026-12-29]: Faza 1A (infra/) u miratua plotesisht. Faza 1B
     eshte ne ekzekutim (migracionet/seeds ne dbC/, skeleton-et authC/routeC/
     clubC/backendC dhe frontendC/). Ruajtja offsite/NAS dhe mc replicate
     mbeten detyra operacionale per fazen e prodhimit.
- [ ] [E re 2026-12-29] Faza 2A — authC (CT 142): implementimi i plote i lidhjes
      AD (ldapts), JWT/JWKS (EdDSA/RS256), Refresh rotation + reuse detection,
      rate-limiting/blacklist ne Redis DB 2, endpoints /api/v1/auth/* dhe
      /internal/users/batch. [Zgjidhur 2026-12-29] -> Gati per verifikim
      build/test ne CT 142 dhe kalimin te Faza 2B (routeC).
- [ ] [E re 2026-12-29] Faza 2B — routeC (CT 143): motori RBAC PDP
      (/internal/rbac/check & batch-check), Archived Guard, overrides me
      is_delegable, assignments SSOT + policy_audit_logs, Redis DB 1 cache me
      graceful fallback ne PostgreSQL. [Zgjidhur 2026-12-29] -> Gati per
      verifikim build/test ne CT 143 dhe kalimin te Faza 2C (backendC).
- [ ] [E re 2026-12-29] Faza 2C — backendC (CT 129): settings me validim,
      njoftime in-app + SMTP plug-and-play (nodemailer), raporte shkollore me
      degradim te qete ndaj clubC, audit log global, POST /internal/audit-logs
      dhe raportimi i backupC (checksum "" -> NULL). [Zgjidhur 2026-12-29] ->
      Gati per verifikim build/test ne CT 129 dhe kalimin te Faza 2D (clubC).
- [ ] [E re 2026-12-29] Faza 2D — clubC (CT 145): vite shkollore, klube,
      regjistrim anti-race (FOR UPDATE), module/materiale (visibility &
      scheduled), projekte/ekipe/dorezime/vleresime, Presigned 2-fazor MinIO,
      worker BullMQ (Redis DB 0) dhe /internal/stats/* + /internal/users/:id/
      active-clubs. [Zgjidhur 2026-12-29] -> Gati per verifikim build/test
      ne CT 145 dhe kalimin te Faza 2E (frontendC).
- [ ] [E re 2026-12-29] Faza 2E — frontendC (CT 128): UI e plote Next.js 15 +
      Tailwind v4 ne shqip, auto-refresh lock ne api-client.ts, AuthProvider,
      dashboard sipas rolit, /clubs/[clubId] me tabs & upload 2-fazor me
      progress bar, /projects/[projectId], /notifications, /admin.
      [Ne ekzekutim 2026-12-29]
  -> [Zgjidhur 2026-12-29]: Faza 2E (frontendC/) u kompletua. Te gjitha fazat
     e implementimit (Faza 1A, 1B, 2A-2E) jane te perfunduara ne kod burimor.
- [ ] [PARALAJMERIM DEPLOY 2026-12-29] Imazhet Docker pgsty/minio:latest dhe
      pgsty/mc:latest (storageC/ CT 146 dhe backupC/ CT 149) ENDE NUK JANE
      TESTUAR ne Proxmox LXC. Para deploy-it ne prodhim duhet te verifikohet
      ne CT 146 dhe CT 149: (1) pull i imazheve (ose kalimi te pgsty/silo),
      (2) healthcheck "mc ready local", dhe (3) shtegu "/usr/bin/mc" ne
      Dockerfile te backupC. (Nuk prekoren ne Hapin 1 sipas vendimit.)
  -> [Konfirmuar 2026-12-30]: Imazhet pgsty/minio:latest dhe pgsty/mc:latest
     u testuan ne Proxmox dhe u ngriten pa problem.

--------------------------------------------------------------------------------
6. HISTORIKU I NDRYSHIMEVE (CHANGELOG)
--------------------------------------------------------------------------------
- 2026-12-29: Krijimi fillestar i Readme.txt pas skanimit te direktorise se
  projektit. U dokumentuan 10 kontejneret Proxmox LXC (IP-te, rolet), 10
  repository-t Git te zbuluara, verejtjet e emertimit (storageC/backupC),
  vendimet baze ADR-001 deri ADR-006 dhe ceshtjet e hapura.
- 2026-12-29 (Perditesimi #2): U shtuan vendimet funksionale per rolet/AD
  (LDAPS 636/LDAP 389), regjistrimin e klubeve/arkivimin vjetor, projektet
  (individuale/grup, 100 MB, versionim, workflow vleresimi), materialet
  (module, 3 nivele dukshmerie), emertimet zyrtare (storageC/backupC), plani i
  repo-s se 11-te (platform-docs/infra), ADR-007 deri ADR-012, si dhe
  arkitektura e rrjedhave te te dhenave dhe skema logjike e databazes dbC
  (PostgreSQL 16 me 4 skema: auth, route, club, core).
- 2026-12-29 (Perditesimi #3): U konfirmuan ADR-013 (Docker-First + stack-u
  final), ADR-014 (repo e 11-te "infra"), ADR-015 (AD_GROUP_DREJTORIA dhe
  prioriteti IT_Admins > Drejtoria > Mesuesit > Nxenesit), ADR-016 (njoftime
  in-app + SMTP plug-and-play me SMTP_ENABLED=false). U shtuan Seksionet 10-13:
  matrica e portave/rrjetit Docker, struktura JWT, matrica RBAC dhe kontratat
  API (/api/v1/* dhe /internal/*). Ende pa kod burimor.
- 2026-12-29 (Perditesimi #4 - Faza 1A): U shtua ADR-017 (domenet
  klubet.shkolla.local & storage.klubet.shkolla.local, TLS CA e brendshme,
  kerkesa NTP per AD dhe CT .40-.49, AD Base DN/Bind DN placeholders, retention
  GFS 7d/4w/12m). U krijua repo/direktoria infra/ me konfigurimet Docker-First
  per dbC, storageC, queueC, gatewayC dhe backupC (docker-compose.yml,
  .env.example, init scripts, Nginx vhosts, Redis AOF, Dockerfile backupC).
  Faza e implementimit nisi; Faza 1B pret konfirmimin e Fazes 1A.
- 2026-12-29 (Perditesimi #5 - Faza 1B): Faza 1A (infra/) u miratua plotesisht.
  Po gjenerohet Faza 1B: migracionet/seeds SQL idempotente ne dbC/ (skemat
  auth, route, club, core), skeleton-et Node.js/Fastify/TS/Zod/OpenAPI ne
  authC/, routeC/, clubC/, backendC/, dhe skeleton-i Next.js + Tailwind CSS ne
  frontendC/. Handler-at e biznesit kthejne 501 NOT_IMPLEMENTED derisa te
  verifikohet struktura e kodit.
  [Statusi: E PERFUNDUAR] U krijuan te gjithe skedaret e Fazes 1B (me LF dhe pa
  skedare reale .env); deteksioni i algoritmit JWT ne authC perdor
  crypto.createPublicKey().asymmetricKeyType (Ed25519->EdDSA, RSA->RS256).
- 2026-12-29 (Perditesimi #6 - Faza 2A): Faza 1B u miratua plotesisht. Po
  implementohet logjika e plote e biznesit per authC/ (AD LDAPS/LDAP me ldapts,
  objectGUID->UUID, memberOf/matching-rule-in-chain, JWT EdDSA/RS256, refresh
  rotation + reuse detection me family_id, rate-limiting & revokim ne Redis DB
  2, audit log, /api/v1/auth/*, /internal/users/batch, scripts/generate-keys.sh).
  [Statusi: E PERFUNDUAR] 26 skedare ne authC/ (LF, zero .env reale, zero
  handler 501 te mbetur). U shtua mbrojtja auth:min_role_ver per ndryshim roli
  dhe auth:allow_sid per rilidhje ne te njejtin sekond pas logout-all.
- 2026-12-29 (Perditesimi #7 - Faza 2B): Faza 2A (authC/) u miratua plotesisht.
  Po implementohet logjika e plote e biznesit per routeC/ (PDP /internal/rbac/*,
  hierarkia 5-hapesh me Archived Guard, delegated overrides is_delegable,
  assignments SSOT + policy_audit_logs, version-stamped cache ne Redis DB 1 me
  graceful fallback ne PostgreSQL).
  [Statusi: E PERFUNDUAR] 21 skedare ne routeC/ (LF, zero .env reale, zero
  handler 501 te mbetur, invalidim O(1) me version keys).
- 2026-12-29 (Perditesimi #8 - Faza 2C): Faza 2B (routeC/) u miratua plotesisht.
  Po implementohet logjika e plote e biznesit per backendC/ (JWKS + Redis DB 2
  revocation, kliente internal authC/routeC/clubC, core.system_settings,
  core.notifications + SMTP plug-and-play me nodemailer, raporte, audit logs,
  POST /internal/audit-logs, dhe core.backup_runs me checksum "" -> NULL +
  alertim admin per backup te deshtuar).
  [Statusi: E PERFUNDUAR] 22 skedare ne backendC/ (LF, zero .env reale, zero
  handler 501 te mbetur; kontrata /internal/stats/* e rezervuar per clubC).
- 2026-12-29 (Perditesimi #9 - Faza 2D): Faza 2C (backendC/) u miratua
  plotesisht. Po implementohet logjika e plote e biznesit per clubC/ (JWKS +
  Redis DB 2 revocation, routeC SSOT sync, backendC settings/notifications/
  audit, transaksione FOR UPDATE per regjistrim/ekipe/dorezime, Presigned
  2-fazor MinIO, BullMQ worker, dhe endpoints /internal/* per authC/backendC).
  [Statusi: E PERFUNDUAR] 26 skedare ne clubC/ (49 rruge totale, LF, zero .env
  reale, zero handler 501 te mbetur, mbrojtje logical_file_key nder-pronar).
- 2026-12-29 (Perditesimi #10 - Faza 2E): Faza 2D (clubC/) u miratua
  plotesisht. Po implementohet nderfaqja e plote frontendC/ (Next.js 15 App
  Router + TypeScript + Tailwind CSS v4 ne gjuhen shqipe).
  [Statusi: E PERFUNDUAR] Faza 2 (A-E) u mbyll plotesisht. Te gjithe sherbimet
  jane gati per commit/push ne GitHub dhe deployment/verifikim ne Proxmox LXC.
- 2026-12-29 (Perditesimi #11 - Riorganizimi polyrepo): Konfigurimet e
  infrastruktures (dbC, storageC, queueC, gatewayC, backupC) u zhvendosen nga
  infra/<sherbimi>/ direkt te repo-t individuale ne rrenje (ku eshte .git i
  secilit sherbim). dbC/.env.example u bashkua pa humbje (Docker + migracionet).
  infra/ tani ruan vetem README.md, Readme.txt (kopje e sinkronizuar),
  .env.example master, .gitignore dhe .gitattributes. U shtuan .gitignore dhe
  README.md te dedikuara per gatewayC/, storageC/, queueC/, backupC/ dhe dbC/.
- 2026-12-29 (Perditesimi #12 - Heqja e infra/ & ADR-018): U vendos te mbahen
  vetem 10 repo-t e sherbimeve (1 repo = 1 CT). U verifikuan te 62 variablat e
  infra/.env.example (14 variablat e domeneve/IP-ve u shtuan te
  gatewayC/.env.example). U kopjuan docs/README.md dhe docs/Readme.txt brenda
  gatewayC/docs/, u perditesuan referencat dhe u fshi dosja infra/.
- 2026-12-29 (Perditesimi #13 - Rregullime strikte TypeScript ne build):
  • TS18046 ne te 4 sherbimet backend (authC, routeC, backendC, clubC): u
    rregullua src/plugins/error-handler.ts me type-narrowing te plote mbi
    error: unknown (errObj: Record<string, unknown> | null, statusCode,
    errorCode/pgCode dhe errorMessage via instanceof Error / typeof) qe asnje
    rresht mos te lexoje veti direkt mbi unknown.
  • TS2345 ne backendC/src/routes/core.ts (PATCH /api/v1/core/settings/:key
    dhe PATCH /api/v1/core/notifications/:id/read): u shtuan skemat eksplicite
    response.200 me Zod per perputhje te plote me fastify-type-provider-zod.
  • Auditimi nder-sherbime (authC, routeC, backendC, clubC): u verifikua qe cdo
    rruge me schema.response deklaron statusin 200 te sakte; ne
    routeC/src/routes/rbac.ts (DELETE /internal/rbac/clubs/:clubId/assignments/:userId)
    u hoq .optional() e jashtme te querystring per qartesi strikte.
  • Auditimi frontendC/ (strict: true, next build): u lexuan te 24 skedaret
    .ts/.tsx, tsconfig.json, next.config.ts, postcss.config.mjs dhe Dockerfile;
    zero importe te munguara, zero gabime strikte TS te gjetura, dhe u konfirmua
    ekzistenca e frontendC/public/.gitkeep per COPY ne Dockerfile.
  • Verifikim statik (LF, zero .env reale); build-i real tsc / next build
    duhet riekzekutuar ne kontejneret Proxmox perkates (authC, routeC,
    backendC, clubC, frontendC) pasi node/npm/docker nuk jane te instaluar ne
    stacionin lokal Windows.
- 2026-12-29 (Perditesimi #14 - Mirror Docker per MinIO / mc): Meqe imazhet
  zyrtare minio/minio dhe minio/mc u hoqen nga Docker Hub (pull access denied),
  u zevendesuan me mirror-in drop-in compatible pgsty/minio:latest dhe
  pgsty/mc:latest duke ruajtur te njejtat porta, komanda dhe variabla .env:
  • storageC/docker-compose.yml & storageC/.env.example: MINIO_IMAGE ->
    pgsty/minio:latest, MINIO_MC_IMAGE -> pgsty/mc:latest (minio-init).
  • backupC/Dockerfile, backupC/docker-compose.yml & backupC/.env.example:
    MINIO_MC_IMAGE -> pgsty/mc:latest.
  • U perditesuan storageC/README.md dhe backupC/README.md (shenim operativ:
    Pigsty ka riemertuar pgsty/minio ne pgsty/silo; verifikoni pull/healthcheck
    dhe shtegun /usr/bin/mc gjate build-it te pare ne CT 146 dhe CT 149).
- 2026-12-29 (Perditesimi #15 - Hapi 1: Siguria & Sinkronizimi authC <-> clubC <-> frontendC):
  • authC/.env.example: u hoqen celesat Ed25519 te futur gabimisht (raw DER
    base64) ne JWT_PRIVATE_KEY_PEM dhe JWT_PUBLIC_KEY_PEM dhe u zevendesuan
    me placeholder standard PEM (gjenerimi real behet ne server permes
    authC/scripts/generate-keys.sh).
  • authC/src/lib/club-client.ts & authC/src/routes/auth.ts: u lidh
    fetchActiveClubsForUser me endpoint-in e brendshem
    GET /internal/users/:userId/active-clubs te clubC (me header
    X-Internal-Service-Token, pa varesi nga rawToken), me validim te struktures
    se cache-it ne Redis DB 2 (isValidActiveClubList) dhe skeme strikte Zod
    ActiveClubSummarySchema ne /api/v1/auth/me.
  • clubC/src/lib/internal-clients.ts & clubC/src/routes/clubs.ts: u shtua
    helper-i jo-bllokues invalidateUserClubsCache (DEL ne Redis DB 2 per
    celesat auth:user_clubs:<userId>) dhe u aktivizua pas COMMIT ne te gjitha
    operacionet qe ndryshojne anetaresine, rolin ose statusin/emrin e klubit/
    vitit shkollor (academic-years activate/archive, clubs create/update/
    archive, join open, members add/remove/role, enrollment review approved).
  • frontendC (src/lib/types.ts, src/components/auth-provider.tsx,
    src/app/(dashboard)/dashboard/page.tsx): u shtua tipi ActiveClubSummary
    (me club_status dhe member_role) dhe u unifikua fallback-u i dashboard-it
    pa perzier strukturen ClubItem me ate te /api/v1/auth/me.
  • Shenim operativ: u shtua paralajmerim ne Seksionin 5 per testimin e
    detyrueshem te imazheve pgsty/minio:latest dhe pgsty/mc:latest ne CT 146
    dhe CT 149 perpara deploy-it (ende te patestuara, nuk jane prekur).
- 2026-12-29 (Perditesimi #16 - Hapi 2: Cilesimet dinamike, Kufiri i ekipit & Cache Redis):
  • backendC/src/lib/core-repository.ts: u kufizua default_project_team_max
    strikt ne intervalin 2-5 (nga 10) per perputhje te plote me dbC
    (003_schema_club.sql) dhe clubC; u shtua invalidateClubSettingsCache
    (DEL jo-bllokues per clubc:settings:public ne Redis DB 0 pas COMMIT te
    updateSetting) dhe helper-i getSettingBoolean (me fallback te sigurt).
  • backendC/src/lib/notifications.ts: smtp_enabled tani lexohet realisht
    nga core.system_settings (fallback ne env.SMTP_ENABLED), dhe
    getSmtpTransporter(smtpEnabled) verifikon si flag-un efektiv ashtu edhe
    ekzistencen e env.SMTP_HOST.
  • backendC/src/routes/core.ts: PATCH /api/v1/core/settings/:key kalon
    req.log te updateSetting per logim te strukturuar; u shtua endpoint-i i
    brendshem GET /internal/settings (i mbrojtur me X-Internal-Service-Token)
    qe clubC te lexoje edhe cilesimet jo-publike te TTL-ve pa i ekspozuar
    publikisht ne /api/v1/core/settings.
  • clubC/src/lib/internal-clients.ts, src/routes/uploads.ts &
    src/routes/content.ts: u shtuan presigned_put_ttl_seconds dhe
    presigned_get_ttl_seconds ne DynamicSettings (me fallback te .env);
    fetchDynamicSettings tani thërret GET /internal/settings dhe ruan ne
    cache clubc:settings:public (Redis DB 0, TTL 60s), ndersa uploads.ts dhe
    content.ts perdorin vlerat dinamike per Presigned PUT/GET URLs.
- 2026-12-29 (Perditesimi #17 - Hapi 3: RBAC, Konsistenca Transaksionale, Projektet & Worker Logs):
  • clubC/src/lib/internal-clients.ts: u shtua retry i shkurter (0/150/300ms,
    vetem per gabime tranziente rrjeti/5xx, jo 4xx) te syncClubRoleAssignment
    dhe revokeClubRoleAssignment; u shtua helper-i jo-bllokues
    emitBackgroundJobLog qe therret POST /internal/jobs/log te backendC.
  • clubC/src/routes/clubs.ts:
    - Sinkronizimi me routeC (sync/revoke) u zhvendos VETEM pas COMMIT ne
      POST /clubs, POST /join (open), POST /members, DELETE /members/:userId,
      PATCH /members/:userId/role dhe enrollment-requests/:reqId/review, me
      logim kritik, audit club.rbac_sync_failed dhe rollback kompensues ne DB
      nese routeC deshton.
    - POST /api/v1/clubs/:clubId/members tani zbaton kufirin
      max_clubs_per_student (409 MAX_CLUBS_REACHED per student/coordinator)
      dhe dergon njoftim in-app perdoruesit te shtuar.
    - GET /api/v1/clubs dhe GET /api/v1/clubs/:clubId filtrojne klubet me
      status='draft' (te dukshme vetem per Admin, created_by ose teacher/
      coordinator aktiv; per te tjeret GET /:clubId kthen 404).
  • clubC/src/routes/projects.ts: POST /api/v1/projects/:projectId/members
    ndalon shtimin e mesuesve (member_role='teacher' dhe school_role='Mesues')
    ne ekipet e projekteve ne grup (422 INVALID_TEAM_MEMBER).
  • dbC/migrations/005_scheduled_target_visibility.sql & dbC/run-migrations.sh:
    migracion i ri idempotent qe shton target_visibility ('club_only' ose
    'school_public', default 'club_only') ne club.materials.
  • clubC/src/routes/content.ts:
    - GET /api/v1/clubs/:clubId/modules tani zbaton kontroll RBAC (Admin,
      Drejtoria ose anetar aktiv; jo-anetaret shohin vetem modulet me materiale
      school_public aktive ne klubet jo-draft, perndryshe 403).
    - POST /materials dhe PATCH /materials/:materialId suportojne
      target_visibility per materialet scheduled.
  • backendC (src/lib/core-repository.ts, src/routes/core.ts) &
    clubC/src/lib/worker.ts: u shtua POST /internal/jobs/log
    (X-Internal-Service-Token) per core.background_jobs_log; worker-i tani
    publikon materialet scheduled sipas target_visibility dhe regjistron
    ekzekutimet e completed (kur ka rekorde te perpunuara) dhe failed.
  • Pastrim: u hoq funksioni i paperdorur sendNotImplemented (dhe importi
    FastifyReply) nga src/plugins/error-handler.ts ne te 4 sherbimet backend
    (authC, routeC, backendC, clubC).
- 2026-12-29 (Perditesimi #18 - Hapi 4 [PERFUNDIMTAR]: UI frontendC, Rate-Limit & Idempotenca MinIO):
  • clubC/src/lib/internal-clients.ts & clubC/src/routes/clubs.ts: u shtua
    batchCheckRbac (POST /internal/rbac/batch-check te routeC, fail-closed) dhe
    endpoint-i GET /api/v1/clubs/:clubId/my-permissions qe kthen lejet reale
    efektive te perdoruesit ne klub (perfshire overrides allow/deny te
    Koordinator_Klubi; klubet draft mbrohen me 404).
  • frontendC/src/lib/types.ts: u shtuan tipet ClubPermissionsMap,
    ClubPermissionsResponse, ClubReportRow, ReportsClubsResponse dhe
    AcademicYearReportResponse, si dhe target_visibility te MaterialItem.
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx,
    components/club-tabs/members-tab.tsx & materials-tab.tsx:
    - U hoq flag-u i pergjithshem canManage qe i jepte Koordinator_Klubi
      butona fshirjeje/ndryshimi rolesh/arkivimi; UI tani lexon lejet reale
      nga GET /clubs/:clubId/my-permissions (member.approve, member.manage,
      coordinator.assign, club.manage, module.manage, material.upload).
    - Ne materials-tab.tsx, kur zgjidhet visibility='scheduled', shfaqet
      fusha e zgjedhjes per target_visibility (club_only / school_public) dhe
      dergohet ne API.
  • frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx:
    - canEvaluate u kufizua vetem per Admin ose mesuesin pronar/anetar te
      atij klubi (member_role === 'teacher').
    - Dropdown-i i shtimit ne ekip perjashton mesuesit (perputhje me 422 ne
      clubC).
    - U shtua butoni "Ngarko version të ri" prane skedareve ekzistues (dergon
      te njejtin logical_file_key te POST /api/v1/uploads/initiate permes
      draft-it aktiv, me progress bar per v2, v3, ...).
  • frontendC/src/app/(dashboard)/admin/page.tsx:
    - U shtua tab-i "Raportet" (per Admin & Drejtoria) me raportin e detajuar
      te klubeve (GET /api/v1/core/reports/clubs) dhe raportin historik sipas
      vitit shkollor (GET /api/v1/core/reports/academic-years/:yearId).
    - U shtuan butonat "+ Shto grup" dhe "Fshi" ne tabelen AD Mappings (me
      validim qe te mbetet te pakten 1 rresht dhe asnje emer bosh).
  • gatewayC/nginx/nginx.conf & gatewayC/nginx/conf.d/klubet.conf: auth_limit
    u rrit nga 30r/m ne 120r/m dhe burst nga 20 ne 30 per te suportuar hyrjen
    e njekohshme te nje laboratori me 25-30 nxenes pas te njejtes IP NAT.
  • storageC/init/init-minio.sh: krijimi i politikave (mc admin policy info/
    create) dhe perdoruesve (mc admin user info/add + attach) u be idempotent;
    u shtua koment per verifikimin e pgsty/minio vs pgsty/silo ne CT 146.
  • PERMBYLLJE: Te 4 hapat e auditimit dhe unifikimit (#15-#18) u perfunduan
    ne kod burimor. Mbetet vetem verifikimi i build-it real (tsc / next build)
    dhe testimi i imazheve Docker pgsty/* ne Proxmox LXC (CT 128-149).
- 2026-12-29 (Perditesimi #19 - Migrimi i domenit zyrtar ne harryfultz.local):
  • Domeni zyrtar i shkolles u konfirmua si "harryfultz.local" (ne vend te
    placeholder-it te meparshem "shkolla.local"). U perditesuan te gjitha
    referencat aktive ne konfigurime, skripte, kod burimor dhe dokumentacion
    te sherbimeve (duke ruajtur historikun e meparshem ketu ne Readme.txt):
    - klubet.shkolla.local -> klubet.harryfultz.local
    - storage.klubet.shkolla.local -> storage.klubet.harryfultz.local
    - ad.shkolla.local -> ad.harryfultz.local
    - smtp.shkolla.local -> smtp.harryfultz.local
    - klubet@shkolla.local -> klubet@harryfultz.local
    - DC=shkolla,DC=local -> DC=harryfultz,DC=local
  • Skedaret e prekur:
    - authC (.env.example, src/config/env.ts)
    - backendC (.env.example, src/config/env.ts)
    - clubC (.env.example, src/config/env.ts, README.md)
    - frontendC (.env.example, docker-compose.yml, Dockerfile, README.md,
      src/lib/api-client.ts, src/lib/upload.ts)
    - gatewayC (.env.example, README.md, docs/README.md,
      nginx/conf.d/klubet.conf, nginx/conf.d/storage.conf,
      nginx/snippets/security-headers.conf, scripts/generate-dev-cert.sh me
      O=HarryFultz/CN=HarryFultz-Klubet-Dev-CA)
    - storageC (.env.example, docker-compose.yml, README.md)
  • dbC/seeds/001_seed_auth.sql dhe storageC/init/init-minio.sh u verifikuan
    (nuk permbajne vlera te koduara shkolla.local ose DC=shkolla,DC=local).
  • Shenim operativ: ne DNS e brendshme konfiguroni klubet.harryfultz.local
    dhe storage.klubet.harryfultz.local drejt 192.168.200.47 (gatewayC) dhe
    siguroni qe certifikatat TLS (SAN) te mbulojne te dy domenet.
- 2026-12-29 (Perditesimi #20 - Modaliteti i aksesit direkt me IP https://192.168.200.47):
  • Vendim operativ: per momentin platforma aksesohet nga shfletuesi direkt
    permes IP-se se gatewayC (https://192.168.200.47) pa varesi DNS per
    klientet, ndersa domeni harryfultz.local (192.168.20.80) perdoret vetem
    per autentikimin me Active Directory (authC).
  • authC/src/lib/cookies.ts & authC/.env.example:
    - U shtua resolveCookieDomain() (duke perdorur node:net net.isIP) qe kur
      COOKIE_DOMAIN eshte bosh ose adrese IPv4/IPv6, atributi Domain= te MOS
      vendoset ne Set-Cookie (shfletuesit moderne refuzojne Domain=IP).
    - COOKIE_DOMAIN u la bosh, CORS_ORIGIN=https://192.168.200.47, dhe u shtua
      koment per IP-ne e serverit AD (192.168.20.80).
  • backendC/.env.example, clubC/.env.example, storageC/.env.example &
    storageC/docker-compose.yml:
    - CORS_ORIGIN / MINIO_API_CORS_ALLOW_ORIGIN -> https://192.168.200.47
    - S3_PUBLIC_ENDPOINT / MINIO_SERVER_URL -> https://192.168.200.47:9000
  • gatewayC (docker-compose.yml, .env.example, nginx/conf.d/klubet.conf,
    nginx/conf.d/storage.conf, scripts/generate-dev-cert.sh):
    - U ekspozua porta 9000:9000 me TLS (GATEWAY_STORAGE_PORT=9000) qe
      Nginx te beje proxy https://192.168.200.47:9000 -> http://192.168.200.46:9000
      me Host $http_host (SigV4), proxy_buffering off dhe
      client_max_body_size 110m (duke ruajtur edhe virtual host-et e domenit
      per kur te aktivizohet DNS).
    - klubet.conf u caktua si default_server per 80/443 me server_name
      192.168.200.47 dhe klubet.harryfultz.local.
    - generate-dev-cert.sh shton IP.1 = 192.168.200.47 ne SAN te certifikates.
  • frontendC (.env.example, docker-compose.yml, Dockerfile,
    src/lib/api-client.ts): URL-te publike u perditesuan ne
    https://192.168.200.47/api/v1 dhe https://192.168.200.47:9000.
  • Shenim per JWT_ISSUER: mbetet https://klubet.harryfultz.local/auth si
    identifikues logjik (nuk kerkohet DNS nga klienti; verifikimi behet me
    AUTH_JWKS_URL=http://192.168.200.42:4001/.well-known/jwks.json).
  • Shenim per Proxmox Firewall: hapni porten 9000/tcp inbound te gatewayC
    (192.168.200.47) per rrjetin e shkolles gjate modalitetit me IP.
- 2026-12-29 (Perditesimi #21 - Hapi A: Sinkronizim Hibrid AD, Multi-Group Role Switch & Nginx Fix):
  • gatewayC/nginx/conf.d/klubet.conf: u hoq modifikuesi ^~ nga blloku 404
    ("location ^~ /api/" -> "location /api/") qe Nginx te vleresoje rregullin
    regex te clubC (/api/v1/academic-years, /clubs, /modules, /materials,
    /projects, /submissions, /uploads, /files) dhe te mos ktheje me 404.
  • dbC/migrations/006_session_active_role.sql & dbC/run-migrations.sh:
    migracion idempotent qe shton active_role VARCHAR(32) ne
    auth.refresh_sessions (pa prekur auth.users.school_role) dhe zgjeron
    chk_auth_audit_event me eventin e ri 'role_switch'.
  • authC/src/config/env.ts & authC/.env.example: u shtuan
    AD_SYNC_INTERVAL_SECONDS=300 dhe AD_SYNC_STALE_SECONDS=300.
  • authC/src/lib/crypto.ts: u shtua uuidToAdObjectGuidFilter() per kerkim
    LDAP sipas objectGUID binar (rezistent ndaj ndryshimit te username-it).
  • authC/src/lib/ldap.ts: u shtua fetchAdUserProfileByServiceAccount()
    (vetem Bind 1, pa fjalekalim, me fallback objectGUID -> sAMAccountName,
    grupe rekursive dhe fallback LDAPS -> LDAP).
  • authC/src/lib/cookies.ts & authC/src/lib/redis-auth.ts: u shtuan
    setAccessCookie() (rifreskon vetem access_token) dhe
    invalidateCachedUserClubs() (fshin auth:user_clubs:<userId> ne Redis DB 2).
  • authC/src/lib/auth-repository.ts: u shtuan
    resolveAllSchoolRolesFromGroups(), getAvailableRolesForUser(),
    deactivateAdUser(), clampActiveRolesForUser(), updateSessionActiveRole(),
    getUserByRefreshTokenHash(), listActiveSessionUsers() dhe
    listAllAdUsers(); syncAdUser suporton ri-aktivizim automatik nga AD.
  • authC/src/lib/ad-sync.ts & authC/src/server.ts: u shtua
    syncSingleUserWithAd() (degradim i qete kur AD eshte offline, caktivizim
    + revokim sesionesh kur llogaria fshihet/caktivizohet ne AD, ri-aktivizim
    kur ri-aktivizohet ne AD, rritje auth:min_role_ver dhe ulje e
    active_role kur ndryshon grupi) dhe startAdBackgroundSync() (vetem per
    perdoruesit me sesione aktive).
  • authC/src/routes/auth.ts:
    - POST /login: llogarit available_roles dhe vendos active_role fillestar.
    - POST /refresh: verifikon me AD kur last_ad_sync_at >= AD_SYNC_STALE_SECONDS
      dhe ruan active_role e sesionit nese mbetet i autorizuar.
    - GET /me: kthen active_role, primary_role dhe available_roles.
    - POST /switch-role: ndryshon active_role VETEM per sesionin aktual
      (revokon vetem jti e vjetër, pastron auth:user_clubs, log 'role_switch').
    - POST /sync-ad: sinkronizim manual per self (dhe user/all per Admin).
  • Gati per HAPIN B (frontendC: Role Switcher & butonat "Sinkronizo me AD").
- 2026-12-29 (Perditesimi #22 - Hapi B [PERFUNDIMTAR]: frontendC Role Switcher & AD Sync UI):
  • frontendC/src/lib/types.ts: u shtuan tipet SwitchRoleResponse,
    AdSyncOutcomeItem dhe AdSyncResponse (perputhje e plote me authC
    /api/v1/auth/switch-role dhe /api/v1/auth/sync-ad).
  • frontendC/src/components/auth-provider.tsx:
    - MeResponse u zgjerua me active_role, primary_role dhe available_roles.
    - U shtuan ne AuthContext: primaryRole, availableRoles, switchingRole,
      syncingAd, switchRole(role) (therret POST /auth/switch-role, rifreskon
      kontekstin me refreshAuth() dhe ridrejton automatikisht te /dashboard)
      dhe syncAdSelf() (therret POST /auth/sync-ad me { scope: 'self' },
      rifreskon kontekstin dhe trajton 403 ACCOUNT_DISABLED me ridrejtim te
      /login).
  • frontendC/src/app/(dashboard)/layout.tsx:
    - U shtua Role Switcher (dropdown ne sidebar desktop dhe header mobile)
      kur availableRoles.length > 1, me gjendje loading gjate kalimit.
    - U shtua butoni kompakt "Sinkronizo me AD" me ikone rifreskimi SVG
      (pa varesi te jashtme) dhe shirit feedback suksesi/gabimi.
  • frontendC/src/app/(dashboard)/admin/page.tsx:
    - U shtua butoni "Sinkronizo të gjithë me AD" ne krye te panelit Admin
      (POST /api/v1/auth/sync-ad me { scope: 'all' }) qe shfaq numrin e
      perdoruesve te sinkronizuar, me rol te perditesuar dhe te caktivizuar,
      plus rifreskimin e tabelave (loadAll()).
  • authC/src/routes/auth.ts (korrigjim i vogel sigurie ne Hapin A): ne
    POST /sync-ad (scope='self') rileshohet access_token dhe revokohet jti i
    vjeter edhe nese u hoq nje rol dytesor qe perdoruesi po mbante aktiv.
  • PERMBYLLJE: Te dy hapat (Hapi A #21 & Hapi B #22) u perfunduan ne kod
    burimor. Ne server mbeten: dbC/run-migrations.sh (006_session_active_role),
    build/restart i authC & frontendC, dhe nginx -t / reload ne gatewayC.
- 2026-12-29 (Perditesimi #23 - Faza 1A [Databaza & Backend]: Rolet e Reja & Miratimi i Klubeve):
  • dbC/migrations/007_new_roles_and_club_approval.sql & dbC/run-migrations.sh:
    migracion nder-skema idempotent (ekzekutohet si postgres ne nje transaksion):
    - auth: shton rolet globale 'Zyra_Mesimore' dhe 'Shef_Departamenti' ne
      users / ad_group_mappings / refresh_sessions me prioritet:
      IT_Admins (6) > Drejtoria (5) > Zyra_Mesimore (4) >
      Shefa_Departamenti (3) > Mesuesit (2) > Nxenesit (1).
    - route: shton rolet Zyra_Mesimore, Shef_Departamenti, Mesues_Primar,
      Mesues_Mentor, Leader_Projekti dhe lejen atomike 'club.approve'; migron
      club_role_assignments nga 'Mesues' -> 'Mesues_Primar'.
    - club: shton statuset 'pending_approval' dhe 'rejected' + kolonat
      reviewed_by, reviewed_at, review_note ne club.clubs; migron
      club.club_members nga 'teacher' -> 'primary_teacher' dhe shton 'mentor'.
    - core: shton kategorine e re 'club_approval' te core.notifications.
  • authC (schemas/common.ts, config/env.ts, .env.example,
    lib/auth-repository.ts, lib/club-client.ts, routes/auth.ts):
    - U zgjerua SchoolRoleSchema dhe ENV_GROUP_OVERRIDES me
      AD_GROUP_ZYRA_MESIMORE e AD_GROUP_SHEFA_DEPARTAMENTI.
    - U shtua getUserIdsBySchoolRoles() dhe endpoint-i i brendshem
      GET /internal/users/by-roles per njoftimin e Shef_Departamenti.
  • routeC (schemas/common.ts, lib/rbac-repository.ts, lib/redis-cache.ts,
    lib/policy-engine.ts, routes/rbac.ts):
    - U zgjeruan SchoolRole, ClubRoleCode dhe ClubStatus.
    - Shef_Departamenti merr club.approve + lexim/raporte globale;
      Zyra_Mesimore merr lexim/raporte globale (Faza 1).
  • backendC (schemas/common.ts, lib/notifications.ts, routes/core.ts):
    - U zgjerua SchoolRoleSchema dhe kategoria 'club_approval'.
  • clubC (schemas/common.ts, lib/internal-clients.ts, routes/clubs.ts,
    routes/content.ts, routes/projects.ts, routes/uploads.ts, routes/internal.ts):
    - POST /api/v1/clubs: Admin -> 'active'; Mesues -> 'pending_approval'
      (ose 'draft' kur submit_for_approval=false), me rol 'primary_teacher'
      ('Mesues_Primar') dhe njoftim 'club_approval' te Shef_Departamenti.
    - U shtuan POST /api/v1/clubs/:clubId/submit-for-approval (draft/rejected
      -> pending_approval) dhe POST /api/v1/clubs/:clubId/review (club.approve:
      approved -> active ose rejected -> rejected me review_note te detyrueshem).
    - Te gjitha kontrollet 'teacher' u migruan ne 'primary_teacher'/'mentor'.
    - GET /clubs, GET /clubs/:clubId dhe /my-permissions mbrojne klubet e
      papublikuara duke lejuar rolet mbikqyrese, krijuesin dhe stafin e klubit.
  • Gati per HAPIN 1B (frontendC UI per rolet e reja dhe miratimin e klubeve).
- 2026-12-29 (Perditesimi #24 - Faza 1B [PERFUNDIMTAR]: frontendC UI per rolet e reja & miratimin e klubeve):
  • frontendC/src/lib/types.ts & frontendC/src/lib/format.ts:
    - U zgjeruan SchoolRole (Zyra_Mesimore, Shef_Departamenti), ClubStatus
      (pending_approval, rejected), MemberRole (primary_teacher, mentor,
      coordinator, student — pa vleren e vjeter 'teacher'), NotificationCategory
      (club_approval), ClubItem (reviewed_by, reviewed_at, review_note) dhe
      ClubPermissionsMap ('club.approve').
    - U shtuan etiketat dhe stilet ne shqip: SCHOOL_ROLE_LABEL,
      CLUB_STATUS_LABEL, CLUB_STATUS_CLASS, MEMBER_ROLE_LABEL,
      NOTIFICATION_CATEGORY_LABEL dhe NOTIFICATION_CATEGORY_CLASS.
  • frontendC/src/app/(dashboard)/layout.tsx & notifications/page.tsx:
    - Zyra_Mesimore dhe Shef_Departamenti kane akses te menyja Administrimi;
      etiketat e roleve perdorin SCHOOL_ROLE_LABEL ne sidebar, role switcher
      dhe header.
    - Njoftimet shfaqin badge-in dhe ngjyren e kategorise club_approval
      ('Miratim klubi').
  • frontendC/src/app/(dashboard)/admin/page.tsx:
    - U lejua akses leximi/raportesh per Zyra_Mesimore dhe Shef_Departamenti
      (tab-et 'reports' dhe 'years'; anashkalon /core/audit-logs kur nuk ka
      leje Admin/Drejtoria).
    - U shtuan opsionet Shef_Departamenti dhe Zyra_Mesimore ne dropdown-in e
      AD Mappings.
  • frontendC/src/components/club-tabs/members-tab.tsx &
    frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx:
    - U perditesuan kontrollet dhe opsionet e roleve nga 'teacher' ne
      'primary_teacher' (Mesues Primar) dhe 'mentor' (Mesues Mentor) per
      canEvaluate, dropdown-in e anetareve te ekipit dhe veprimet e anetareve.
  • frontendC/src/app/(dashboard)/clubs/page.tsx &
    frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx:
    - Krijimi i klubit per Mesues ka opsionin submit_for_approval (default true
      -> pending_approval me njoftim te Shefi i Departamentit; opsional Draft).
    - Pamja e Shef_Departamenti & Admin ka tab-in 'Ne pritje miratimi' me
      numerues dhe veprime te shpejta Aprovo / Refuzo (me review_note te
      detyrueshem).
    - Pamja e klubit shfaq baneret e statusit (draft, pending_approval,
      rejected me review_note), butonin 'Dergo/Ridergo per miratim' per
      primary_teacher dhe panelin e miratimit direkt per club.approve.
  • frontendC/src/app/(dashboard)/dashboard/page.tsx:
    - U shtuan isOversightRole (Admin, Drejtoria, Zyra_Mesimore,
      Shef_Departamenti), karta e klubeve ne pritje miratimi per
      Shef_Departamenti/Admin, nentitujt sipas rolit dhe badge-et
      CLUB_STATUS_CLASS/CLUB_STATUS_LABEL ne listen e klubeve.
  • Verifikimet ne server (Proxmox LXC): CT 144 dbC/run-migrations.sh per
    007_new_roles_and_club_approval.sql; build/restart i CT 142 (authC),
    CT 143 (routeC), CT 129 (backendC), CT 145 (clubC) dhe CT 128 (frontendC).
- 2026-12-29 (Perditesimi #25 - Rregullim 400 te shtimi i anetareve, Search & Select UX & Riemertimi 'Kurrikula'):
  • Shkaku i 400 Bad Request: POST /api/v1/clubs/:clubId/members kerkonte
    strikt user_id si UUID, ndersa UI shfaqte nje fushe teksti te thjeshte.
  • authC (lib/auth-repository.ts, routes/auth.ts):
    - U shtuan searchActiveUsers() (me escape te wildcards LIKE, max 20
      rezultate) dhe getUserByUsername() (case-insensitive).
    - U shtua endpoint-i publik GET /api/v1/auth/users/search?q=... (per
      perdoruesit e autentikuar, qe ta perdorin si stafi ashtu edhe
      koordinatori i klubit) qe kthen { id, username, name, email,
      school_role, ad_ou }.
    - U shtua endpoint-i i brendshem GET /internal/users/by-username (i
      mbrojtur me X-Internal-Service-Token) per zgjidhjen nga clubC.
  • clubC (lib/internal-clients.ts, routes/clubs.ts):
    - U shtua fetchUserByUsername() drejt authC.
    - POST /api/v1/clubs/:clubId/members tani pranon si user_id (UUID),
      ashtu edhe username (ose tekst jo-UUID te user_id qe zgjidhet permes
      authC), duke kthyer 404 USER_NOT_FOUND ose 409 USER_INACTIVE ne rast
      gabimi.
  • frontendC (lib/types.ts, components/club-tabs/members-tab.tsx,
    app/(dashboard)/clubs/[clubId]/page.tsx,
    components/club-tabs/materials-tab.tsx):
    - U shtua tipi UserSearchResult.
    - Ne members-tab.tsx, kutia e thjeshte UUID u zevendesua me komponent
      Search & Select (kerkim me debounce 250ms te /auth/users/search,
      shfaqje emri/username/roli/OU, shenim 'Anetar aktiv' per anetaret
      ekzistues, pill me heqje perzgjedhjeje dhe fallback nese shkruhet
      direkt username/UUID).
    - Tab-i 'Materialet' u riemertua ne 'Kurrikula' ne pamjen e klubit
      (dhe nentitulli ne materials-tab.tsx ne 'Menaxhimi i kurrikules &
      materialeve').
  • Verifikimet ne server: build/restart i CT 142 (authC), CT 145 (clubC)
    dhe CT 128 (frontendC). Nuk nevojitet migrim i ri DB apo ndryshim Nginx.
- 2026-12-30 (Perditesimi #26 - CRUD i Plote Hapi A [Backend API]: clubC & backendC):
  • clubC/src/routes/clubs.ts:
    - U shtuan PATCH /api/v1/academic-years/:id dhe DELETE
      /api/v1/academic-years/:id (Admin; vetem per vitet 'planned' pa klube/
      projekte -> 409 YEAR_NOT_PLANNED ose YEAR_NOT_EMPTY).
    - U shtua 'material.delete' te GET /api/v1/clubs/:clubId/my-permissions.
    - U shtua DELETE /api/v1/clubs/:clubId (Archived Guard aktiv; Mesues_Primar
      vetem para aprovimit; Admin edhe 'active' kur s'ka materiale aktive ose
      dorezime jo-draft -> 409 CLUB_HAS_ACTIVITY; revokim best-effort ne routeC,
      invalidim auth:user_clubs dhe deleteStoredObjectQuietly ne MinIO).
  • clubC/src/routes/content.ts:
    - DELETE /api/v1/modules/:moduleId bllokohet me 409 MODULE_NOT_EMPTY nese
      ka materiale aktive (status != 'archived'), plus audit log module.deleted.
    - DELETE /api/v1/materials/:materialId mbetet soft-delete (status='archived')
      duke ruajtur objektin ne MinIO per audit/backup.
  • clubC/src/routes/projects.ts:
    - U shtua DELETE /api/v1/projects/:projectId (Leader_Projekti,
      Mesues_Primar ose Admin; bllokohet me 409 PROJECT_HAS_ACTIVITY nese ka
      dorezime jo-draft; pastron skedaret draft ne MinIO dhe DB).
    - U shtua PATCH /api/v1/projects/:projectId/members/:userId (kalim
      leader <-> member duke garantuar >= 1 leader -> 409 LAST_LEADER).
    - U shtua PATCH /api/v1/projects/:projectId/links/:linkId (vetem kur linku
      eshte i palidhur ose dorezimi eshte draft).
    - U shtuan PATCH /api/v1/submissions/:submissionId (summary_note) dhe
      DELETE /api/v1/submissions/:submissionId (vetem 'draft' + pastrim MinIO).
    - Vleresimet (evaluations) mbeten te pandryshueshme (immutable audit trail).
  • clubC/src/routes/uploads.ts:
    - U shtua DELETE /api/v1/files/:fileId (vetem per skedaret e dorezimeve
      'draft', me deleteStoredObjectQuietly() ne MinIO; skedaret e materialeve
      kthejne 409 INVALID_FILE_OWNER).
  • backendC (lib/core-repository.ts, routes/core.ts):
    - U shtuan DELETE /api/v1/core/notifications/:id dhe
      DELETE /api/v1/core/notifications?read_only=true.
  • Gati per HAPIN B (frontendC UI — modalet e Editimit dhe butonat e Fshirjes).
- 2026-12-30 (Perditesimi #27 - CRUD i Plote Hapi B [PERFUNDIMTAR]: frontendC UI):
  • frontendC/src/lib/types.ts:
    - U shtua leja 'material.delete' te ClubPermissionsMap.
  • frontendC/src/app/(dashboard)/admin/page.tsx:
    - Per vitet shkollore me status 'planned' (vetem Admin), u shtuan butonat
      'Ndrysho' (formular inline per code, starts_on, ends_on ->
      PATCH /api/v1/academic-years/:id) dhe 'Fshi' (konfirmim ->
      DELETE /api/v1/academic-years/:id).
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx:
    - U shtuan butonat 'Ndrysho klubin' (PATCH /api/v1/clubs/:clubId per
      name, description, category, enrollment_mode, max_members; me njoftim
      per ridergim kur klubi eshte 'rejected') dhe 'Fshi klubin'
      (DELETE /api/v1/clubs/:clubId me konfirmim dhe ridrejtim te /clubs;
      per Mesues_Primar para aprovimit ose per Admin).
    - I kalon 'canDeleteMaterial' (permissions['material.delete']) te
      ClubMaterialsTab.
  • frontendC/src/components/club-tabs/materials-tab.tsx:
    - Pranë cdo moduli (module.manage, jo-archived): butonat 'Ndrysho'
      (PATCH /api/v1/modules/:moduleId) dhe 'Fshi' (DELETE me konfirmim;
      backend kthen 409 MODULE_NOT_EMPTY nese ka materiale aktive).
    - Pranë cdo materiali (jo-archived): 'Ndrysho' (PATCH
      /api/v1/materials/:materialId per modul, titull, pershkrim, dukshmeri,
      target_visibility, publish_at, link) me material.upload dhe 'Fshi'
      (soft-delete) vetem me material.delete.
  • frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx:
    - Projekti: 'Ndrysho projektin' (PATCH /api/v1/projects/:projectId) dhe
      'Fshi projektin' (DELETE me konfirmim + ridrejtim te klubi kur nuk ka
      dorezime jo-draft).
    - Ekipi (group): buton 'Bej Lider' / 'Bej Anetar' (PATCH
      /api/v1/projects/:projectId/members/:userId).
    - Linqet: butonat 'Ndrysho' dhe 'Fshi' kur linku eshte i palidhur ose
      lidhur me dorezim 'draft'.
    - Dorezimet Draft & Skedaret: 'Ndrysho shenimin' (PATCH summary_note),
      'Fshi draftin' (DELETE /api/v1/submissions/:submissionId) dhe 'Hiq
      skedarin' (DELETE /api/v1/files/:fileId me pastrim ne MinIO).
  • frontendC/src/app/(dashboard)/notifications/page.tsx:
    - U shtuan butonat 'Fshi' (DELETE /api/v1/core/notifications/:id) dhe
      'Fshi te lexuarat' (DELETE /api/v1/core/notifications?read_only=true),
      duke sinkronizuar numeruesin unread_count ne header.
  • Verifikimet ne server (Proxmox LXC): build/restart i CT 145 (clubC),
    CT 129 (backendC) dhe CT 128 (frontendC). Nuk nevojitet migrim i ri DB
    apo ndryshim ne Nginx.
- 2026-12-30 (Perditesimi #28 - Rregullim TS2353 ne clubC DELETE /clubs/:clubId):
  • clubC/src/routes/clubs.ts (rreshti 1095):
    - Te thirrja revokeClubRoleAssignment() brenda DELETE /api/v1/clubs/:clubId,
      u zevendesua parametri i gabuar 'revokedBy' me 'actorId' sipas kontrates
      { clubId: string; userId: string; actorId: string }.
  • Verifikim tipesh ne clubC, backendC dhe frontendC: asnje occurrence tjeter
    i 'revokedBy' apo mosperputhje e ngjashme me syncClubRoleAssignment /
    revokeClubRoleAssignment / deleteNotification / deleteUserNotifications.
- 2026-12-30 (Perditesimi #29 - Audit Stabiliteti & Sigurie Hapi A [Backend]):
  • authC (src/config/env.ts, .env.example, src/lib/redis-auth.ts,
    src/lib/club-client.ts, src/lib/auth-repository.ts, src/routes/auth.ts):
    - NAT Rate-Limit: LOGIN_IP_RATE_LIMIT_MAX u rrit nga 60 ne 240 (per 900s);
      checkLoginRateLimit() tani ben vetem lexim (read-only) dhe
      recordFailedLoginAttempt() rrit numeruesit vetem ne deshtime reale
      401/403 (jo ne hyrje te suksesshme apo nderprerje 503 te AD).
    - Privatesia te GET /api/v1/auth/users/search: u kufizua per stafin
      (Admin, Drejtoria, Zyra_Mesimore, Shef_Departamenti, Mesues) dhe
      nxenesit Koordinator_Klubi / Leader_Projekti aktiv (permes clubC
      GET /internal/users/:userId/search-privilege, fail-closed); per
      koordinator/lider fshihet fusha email (null).
    - PUT /api/v1/auth/ad-mappings: garanton te pakten 1 mapim aktiv per
      rolin Admin (422 LAST_ADMIN_MAPPING).
  • backendC (src/lib/internal-clients.ts):
    - U perditesua tipi effective_club_role me kodet e reja te migracionit 007
      (Mesues_Primar, Mesues_Mentor, Koordinator_Klubi, Leader_Projekti,
      Mesues, Nxenes).
  • clubC (src/lib/club-access.ts [i ri], src/lib/internal-clients.ts,
    src/lib/worker.ts, src/routes/internal.ts, src/routes/content.ts,
    src/routes/projects.ts, src/routes/uploads.ts, src/routes/clubs.ts):
    - Bllokim i plote (403 FORBIDDEN) i leximit/shkarkimit te modules,
      materials, projects, submissions dhe files per jo-anetaret kur klubi
      nuk eshte active ose archived (lejohen stafi/krijuesi/mbikqyresit).
    - Siguria e MinIO Versioning: pg_advisory_xact_lock + FOR UPDATE te
      llogaritja MAX(version_seq) ne POST /uploads/initiate; asnje thirrje
      DeleteObject (Delete Marker) ne uploads.ts (DELETE /files/:fileId &
      complete overflow), worker.ts (cleanupStalePendingUploads) dhe
      projects.ts (DELETE submission/project) kur nje version tjeter
      'available' ndan te njejtin logical_file_key/storage_object_key.
    - DELETE /api/v1/modules/:moduleId: bllokohet me 409
      MODULE_HAS_ARCHIVED_MATERIALS kur ka materiale te arkivuara (mbrojtje
      kunder fshirjes ne kaskade ON DELETE CASCADE).
    - POST /clubs/:clubId/materials kerkon material.publish per cdo
      dukshmeri jo-draft; PATCH /materials/:materialId verifikon module_id
      brenda te njejtit klub, kerkon material.publish vetem kur ndryshon
      publikimi/planifikimi, dhe pastron published_at = NULL kur kthehet ne
      scheduled/draft (qe worker-i ta ripublikoje).
    - Menaxhimi i primary_teacher / mentor / coordinator: kontrolle strikte
      school_role nga AD (422 INVALID_TEACHER_ROLE per Nxenes), mbrojtje
      409 LAST_PRIMARY_TEACHER ne DELETE dhe PATCH role, kontrolle
      max_members / max_clubs_per_student kur mentor/primary_teacher ulet
      ne student/coordinator, ruajtje e delegated_permissions ekzistuese
      kur PATCH nuk i dergon (fail-closed 503 nese routeC eshte offline),
      kthim i delegated_permissions ne GET /clubs/:clubId/members, dhe
      FOR UPDATE ne submit-for-approval / review.
    - internal.ts: u shtua GET /internal/users/:userId/search-privilege;
      stats/academic-years/:yearId filtron m.status = 'active';
      stats/overview ndan draft, pending_approval dhe rejected te clubs.
    - uploads.ts: u perditesua tipi club.status me pending_approval/rejected.
  • Konfirmuar nga prodhimi: pgsty/minio:latest dhe pgsty/mc:latest punojne
    ne Proxmox CT 146 dhe CT 149.
  • Gati per konfirmimin e Hapit A dhe kalimin te Hapi B (frontendC UI).
- 2026-12-30 (Perditesimi #30 - Audit Stabiliteti & Sigurie Hapi B [PERFUNDIMTAR]: frontendC UI & Link RBAC):
  • frontendC/src/middleware.ts:
    - Nuk ben redirect te menjehershem te /login kur access_token (15 min)
      mungon/skadon, pasi refresh_token ka path=/api/v1/auth; lejon faqen te
      ngarkohet qe api-client.ts te ekzekutoje automatikisht POST /auth/refresh.
  • frontendC/src/lib/api-client.ts:
    - Multi-tab refresh lock: perdor navigator.locks ('klubet-auth-refresh')
      me fallback localStorage mutex + BroadcastChannel ('klubet-auth-sync')
      dhe kontroll te timestamp-it klubet_last_refresh_ok_at >= startedAt,
      duke shmangur REFRESH_TOKEN_REUSED kur disa tab-e rifreskojne njekohesisht.
  • frontendC/src/lib/types.ts & src/lib/format.ts:
    - U shtua delegated_permissions?: string[] te ClubMember dhe statuset
      opsionale (draft, pending_approval, rejected) te ReportsOverview.
    - U shtuan ACADEMIC_YEAR_STATUS_LABEL dhe ACADEMIC_YEAR_STATUS_CLASS ne shqip.
  • frontendC/src/components/club-tabs/members-tab.tsx:
    - Admin dhe Mesues_Primar menaxhojne edhe rolet primary_teacher dhe mentor
      (shtim me shenim AD, kalim primary_teacher <-> mentor <-> student, heqje),
      me mbrojtje ne UI per LAST_PRIMARY_TEACHER (disable kur numeruesi <= 1).
    - Per Koordinator_Klubi ekzistues shfaqen badge-et e delegated_permissions
      dhe butoni 'Ndrysho lejet' i para-ploteson checkbox-et nga routeC.
  • frontendC/src/components/club-tabs/materials-tab.tsx &
    src/app/(dashboard)/clubs/[clubId]/page.tsx:
    - U hoq .catch(() => null) te GET /clubs/:clubId/my-permissions; deshtimi
      shfaq baner paralajmerues duke ruajtur sjelljen fail-closed.
    - U kalua canPublishMaterial te ClubMaterialsTab: pa material.publish,
      parazgjedhja detyrohet ne 'draft', opsionet e publikimit/planifikimit
      caktivizohen me shenim shpjegues dhe PATCH nuk dergon fushat e publikimit.
  • frontendC/src/app/(dashboard)/clubs/page.tsx:
    - Shfaq badge-in 'Anetar aktiv' ne vend te butonit Regjistrohu / Dergo
      kerkese per klubet ku nxenesi eshte tashme anetar aktiv (active_clubs).
  • frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx &
    clubC/src/routes/projects.ts:
    - isLinkEditable u zgjerua per Admin dhe Mesues_Primar te ketij klubi;
      ne clubC PATCH/DELETE /api/v1/projects/:projectId/links/:linkId u shtua
      fallback-u club.manage qe Mesues_Primar te mos marre 403 FORBIDDEN.
    - availableClubStudents perjashton edhe cm.user?.school_role === 'Mesues'.
  • frontendC/src/app/(dashboard)/admin/page.tsx:
    - Tabela e raporteve te klubeve perdor CLUB_STATUS_CLASS/CLUB_STATUS_LABEL
      ne shqip; vitet shkollore perdorin ACADEMIC_YEAR_STATUS_CLASS/LABEL;
      nentitulli pershtatet sipas rolit (Admin, Drejtoria, Shef_Departamenti,
      Zyra_Mesimore).
  • Verifikimet ne server (Proxmox LXC): build/restart i CT 145 (clubC) dhe
    CT 128 (frontendC). Nuk nevojitet migrim DB apo ndryshim ne Nginx.
- 2026-12-30 (Perditesimi #31 - Faza 2A [Databaza & Backend]: Miratimet e Shef Departamenti, Mentoret ne Projekt, Leader_Projekti & Kuotat e Zyres Mesimore):
  • dbC (migrations/008_phase2_approvals_mentors_quotas.sql [i ri], run-migrations.sh):
    - Migracion nder-skema 100% idempotent (ekzekutohet si postgres ne nje transaksion):
      1) route: shton lejet atomike material.approve, project.dept_approve
         (Shef_Departamenti, Admin), project.evaluate_final (Mesues_Primar, Admin)
         dhe student.policy_manage (Zyra_Mesimore, Admin).
      2) club.materials: zgjeron statuset me 'pending_approval' dhe 'rejected' +
         kolonat reviewed_by, reviewed_at, review_note dhe indeks parcial.
      3) club.projects: shton dept_approval_status ('not_required' | 'pending' |
         'approved' | 'rejected') + dept_reviewed_by, dept_reviewed_at, dept_review_note.
      4) club.project_members: zgjeron team_role me 'mentor'.
      5) club.student_club_policies: tabele e re me PK (user_id, academic_year_id),
         eligibility_status ('eligible' | 'suspended'), max_clubs_override (0-10 ose NULL),
         note, updated_by, updated_at, trigger updated_at, pronesi club_user dhe
         GRANT SELECT te backup_reader.
  • routeC (src/lib/policy-engine.ts):
    - Shef_Departamenti merr lejet globale material.approve dhe project.dept_approve.
    - Zyra_Mesimore merr lejen globale student.policy_manage.
    - Archived Guard zbatohet automatikisht edhe mbi 4 lejet e reja te shkrimit.
  • gatewayC (nginx/conf.d/klubet.conf):
    - U shtua 'student-policies' ne rregullin regex te clubC (:4003).
  • clubC:
    - src/lib/student-policy.ts [i ri] & src/routes/clubs.ts: helper
      enforceStudentEnrollmentPolicy() qe bllokon me 403 STUDENT_ENROLLMENT_SUSPENDED
      regjistrimin ne klube te reja (join, manual add, enrollment review, ulje
      mentori ne student) dhe zbaton max_clubs_override mbi kufirin global.
      GET /clubs/:clubId/my-permissions kthen edhe 4 lejet e reja.
    - src/routes/policies.ts [i ri] & src/server.ts: GET /api/v1/student-policies
      dhe PUT /api/v1/student-policies/:userId (Zyra_Mesimore & Admin) me
      njoftim in-app automatik te nxenesi dhe audit log.
    - src/routes/content.ts, src/routes/uploads.ts & src/lib/worker.ts:
      materialet school_public (dhe scheduled me target_visibility='school_public')
      kalojne ne status='pending_approval' (pervec kur krijohen/editohen nga
      Admin/Shef_Departamenti); u shtuan GET /api/v1/materials/pending-approval
      dhe POST /api/v1/materials/:materialId/review (approve/reject me note te
      detyrueshem dhe njoftim autori); worker.ts nuk publikon kurre materialet
      scheduled school_public pa reviewed_by IS NOT NULL dhe status='active'.
      uploads.ts lejon upload/download per pending_approval/rejected vetem per
      Shef_Departamenti/Admin ose stafin/koordinatorin e klubit.
    - src/routes/projects.ts:
      * U shtuan GET /api/v1/projects/pending-dept-approval dhe
        POST /api/v1/projects/:projectId/dept-review (FOR UPDATE, review_note
        i detyrueshem per reject, njoftim in-app te Mesues_Primar dhe ekipi).
      * Pas vleresimit final (approved/evaluated), projekti merr automatikisht
        dept_approval_status='pending' dhe njofton Shef_Departamenti.
      * U shtuan POST /api/v1/projects/:projectId/mentors dhe
        DELETE /api/v1/projects/:projectId/mentors/:userId (vetem Mesues_Primar/Admin;
        mentoret nuk numerohen te min/max_team_size i nxenesve).
      * Mesues_Mentor kufizohet vetem te needs_revision + feedback_text (pa
        approved/evaluated, score, max_score, level -> 403 FINAL_EVALUATION_FORBIDDEN).
      * Leader_Projekti strikt (assertProjectLeaderOrManager): vetem leader,
        Mesues_Primar ose Admin mund te shtojne/heqin/ndryshojne ekipin, te
        bejne Submit perfundimtar dhe te fshijne projektin ose draft-in
        (403 ONLY_PROJECT_LEADER per anetarin 'member').
  • backendC: u verifikua (nuk kerkohen ndryshime; kategorite e njoftimeve,
    audit log dhe raportet pranojne plotesisht kontratat e Fazes 2A).
  • Verifikimet ne server (Proxmox LXC): CT 144 dbC/run-migrations.sh (008);
    invalidim i cache-it RBAC ne Redis DB 1 (ose restart CT 143 routeC);
    build/restart i CT 143 (routeC) dhe CT 145 (clubC); nginx -t / reload
    ne CT 147 (gatewayC).
  • Gati per konfirmimin e Hapit 2A dhe kalimin te Hapi 2B (frontendC UI).
- 2026-12-30 (Perditesimi #32 - Faza 2B [PERFUNDIMTAR]: frontendC UI per Miratimet, Mentoret, Leader_Projekti & Kuotat e Zyres Mesimore):
  • frontendC/src/lib/types.ts & src/lib/format.ts:
    - U shtuan MaterialStatus, DeptApprovalStatus, ProjectTeamRole
      ('leader' | 'member' | 'mentor'), StudentEligibilityStatus,
      StudentClubPolicy, StudentPoliciesResponse dhe fushat e reja te
      MaterialItem, ProjectItem e ClubPermissionsMap ('material.approve',
      'project.dept_approve', 'project.evaluate_final', 'student.policy_manage').
    - U shtuan etiketat dhe ngjyrat ne shqip: MATERIAL_STATUS_LABEL/CLASS,
      DEPT_APPROVAL_STATUS_LABEL/CLASS, PROJECT_TEAM_ROLE_LABEL/CLASS dhe
      STUDENT_ELIGIBILITY_LABEL/CLASS.
  • frontendC/src/app/(dashboard)/dashboard/page.tsx:
    - Per Shef_Departamenti dhe Admin u shtuan kartat e shqyrtimit te shpejte:
      'Materiale school_public ne pritje' (GET /materials/pending-approval ->
      POST /materials/:materialId/review) dhe 'Projekte ne pritje miratimi
      departamental' (GET /projects/pending-dept-approval ->
      POST /projects/:projectId/dept-review) me formular inline per refuzim
      me koment te detyrueshem.
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx &
    src/components/club-tabs/materials-tab.tsx:
    - U kalua canApproveMaterial (permissions['material.approve']) te
      ClubMaterialsTab; shfaqen badge-et pending_approval/rejected +
      review_note e Shefit te Departamentit, butonat Aprovo/Refuzo (me koment
      te detyrueshem) dhe njoftime te qarta kur materialet school_public
      dergohen per miratim.
  • frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx:
    - Ngarkon lejet efektive nga /clubs/:clubId/my-permissions (fail-closed
      me baner paralajmerues ne deshtim).
    - Shfaq badge-in/banerin dept_approval_status + dept_review_note dhe
      panelin Aprovo / Refuzo Projektin per Shef_Departamenti dhe Admin.
    - Ndan ekipin e nxenesve (studentTeam) nga seksioni i dedikuar
      'Mentoret e Projektit' (POST /projects/:projectId/mentors dhe
      DELETE /projects/:projectId/mentors/:userId per Mesues_Primar/Admin).
    - Kufizon formularin e vleresimit per Mesues_Mentor (pa
      project.evaluate_final): vetem needs_revision + feedback_text (fshihen
      opsionet approved/evaluated dhe fushat e pikeve/nivelit; dergohen null).
    - Zbaton rregullat strikte te Leader_Projekti: butonat e ekipit, Submit
      dhe fshirja e projektit/draft-it shfaqen vetem per team_role='leader',
      Mesues_Primar ose Admin (shenim shpjegues per anetarin 'member').
  • frontendC/src/components/student-policies-tab.tsx [i ri] &
    src/app/(dashboard)/admin/page.tsx:
    - U shtua tab-i 'Kuotat & Lejet e Nxenesve' per Zyra_Mesimore dhe Admin
      (tab i parazgjedhur per Zyra_Mesimore), me Search & Select te nxenesve
      (/auth/users/search), status eligible/suspended, max_clubs_override
      (0-10 ose bosh = standard), shenim shpjegues (njoftim in-app) dhe
      listen e filtrueshme sipas vitit shkollor e statusit.
  • Verifikimet ne server (Proxmox LXC): build/restart i CT 128 (frontendC)
    pas aplikimit te migracionit 008 (CT 144), restart-it te CT 143/CT 145
    dhe reload-it te Nginx ne CT 147.
- 2026-12-30 (Perditesimi #33 - Hapi A [Databaza & Backend]: Cikli Vjetor/Rollover, Pajisjet Teknike, Raportet Periodike & Baza Didaktike 2-Shtresore):
  • dbC (migrations/009_club_lifecycle_equipment_didactics.sql [i ri], run-migrations.sh):
    - Migracion nder-skema 100% idempotent (ekzekutohet si postgres ne nje transaksion):
      1) route: shton lejet atomike equipment.manage (Admin, Mesues_Primar),
         equipment.update_status (Admin, Mesues_Primar, Mesues_Mentor),
         club_report.draft (Admin, Mesues_Primar, Mesues_Mentor),
         club_report.submit (Admin, Mesues_Primar),
         club_report.review (Admin, Shef_Departamenti),
         club.rollover (Admin, Mesues_Primar),
         school_material.manage (Admin, Shef_Departamenti, Zyra_Mesimore),
         material_progress.read_all (Admin, Drejtoria, Shef_Departamenti,
         Zyra_Mesimore, Mesues_Primar, Mesues_Mentor).
      2) club.clubs: shton club_lineage_id (backfill = id, DEFAULT gen_random_uuid()),
         previous_club_id (FK ON DELETE SET NULL), is_rollover, rollover_note dhe
         UNIQUE (club_lineage_id, academic_year_id).
      3) club.club_equipment: inventari teknik i lidhur me club_lineage_id
         (kategori printer_3d/cnc/pc/electronics/tools/other, gjendje
         functional/needs_maintenance/out_of_service/retired, soft-delete
         status='archived', indeks unik parcial per asset_tag aktiv).
      4) club.club_reports: raportet periodike (start_of_year, mid_year, final)
         me stats_snapshot (JSONB), equipment_snapshot (JSONB), workflow
         draft/submitted/approved/rejected dhe indeks unik parcial per 1
         start_of_year e 1 final jo-rejected per (club_id, academic_year_id),
         duke lejuar mid_year pa kufi.
      5) club.school_didactic_modules & club.school_didactic_materials (Shtresa 1):
         tabela te dedikuara globale te vlefshme neper vite (me content_body,
         external_url, target_level, is_required_for_level_up, visibility).
      6) club.materials (Shtresa 2): shton target_level (default 'easy') dhe
         is_required_for_level_up (default FALSE).
      7) club.student_school_material_progress & club.student_club_material_progress:
         gjurmim 2-fazor i leximit (in_progress me first_opened_at/last_opened_at
         -> completed me completed_at).
      8) club.stored_files: club_id behet NULL-able per school_material,
         owner_type zgjerohet me 'school_material' dhe 'club_report' me
         CHECK chk_club_file_club_scope (riperdor bucket-in 'club-materials').
      9) core.notifications: shton kategorine 'club_report'.
      * Pronesia e 6 tabelave te reja vendoset te club_user + GRANT SELECT te
        backup_reader.
  • routeC (src/lib/policy-engine.ts, src/routes/rbac.ts):
    - Shtoi resource_type 'school_material' dhe 'equipment'.
    - Shtoi 'material_progress.read_all' te READ_ONLY_ACTIONS dhe lejet
      globale te Drejtoria/Shef_Departamenti/Zyra_Mesimore.
    - Shef_Departamenti merr club_report.review dhe school_material.manage;
      Zyra_Mesimore merr school_material.manage.
    - Archived Guard lejon 'club.rollover' (pasi vetem lexon klubin e arkivuar
      dhe krijon klub te ri ne vitin planned) dhe vazhdon te lejoje 'report'.
  • backendC (src/lib/notifications.ts, src/routes/core.ts):
    - Shtoi kategorine 'club_report' te NotificationCategory dhe skemat Zod.
  • gatewayC (nginx/conf.d/klubet.conf):
    - Shtoi 'school-materials' ne regex-in e clubC (:4003).
  • clubC:
    - src/schemas/common.ts & src/lib/internal-clients.ts & src/lib/storage.ts:
      skema per target_level/equipment/club_report, resource_type/category te
      reja dhe prefikset MinIO school-basics/ e club-reports/.
    - src/lib/club-snapshots.ts [i ri]: captureClubStatsSnapshot(),
      captureEquipmentSnapshot(), recordSchoolMaterialProgress() dhe
      recordClubMaterialProgress().
    - src/routes/equipment.ts [i ri]: GET/POST/PATCH/DELETE /api/v1/clubs/:clubId/equipment
      (CRUD i plote per Mesues_Primar/Admin; Mesues_Mentor perditeson vetem
      condition_status dhe notes; soft-delete status='archived').
    - src/routes/reports.ts [i ri]: GET /api/v1/clubs/pending-reports,
      GET/POST /api/v1/clubs/:clubId/reports, GET/PATCH /:reportId,
      POST /:reportId/submit (ngrir snapshot stats/equipment + njoftim
      'club_report' te Shef_Departamenti) dhe POST /:reportId/review
      (approve/reject me review_note te detyrueshem).
    - src/routes/school-materials.ts [i ri]: CRUD i plote per modulet dhe
      materialet e Shtreses 1 (/api/v1/school-materials/...), download,
      /open, /complete dhe /progress/summary (publikim direkt nga Admin,
      Shef_Departamenti dhe Zyra_Mesimore).
    - src/routes/uploads.ts: mbështet owner_type 'school_material' (club_id=NULL)
      dhe 'club_report' (ekstensione strikte PDF/DOCX/XLSX), ruan progresin
      in_progress gjate shkarkimit nga nxenesit dhe lejon fshirjen e shtojcave
      te raporteve draft/rejected dhe materialeve Shtresa 1.
    - src/routes/content.ts: shton target_level dhe is_required_for_level_up,
      kthen my_progress, regjistron in_progress ne GET/download per nxenesit,
      shton POST /materials/:materialId/{open,complete} dhe
      GET /clubs/:clubId/materials/progress.
    - src/routes/clubs.ts & src/server.ts:
      * POST /clubs vendos id = club_lineage_id per klubet rrenje; GET /clubs
        dhe GET /clubs/:clubId kthejne club_lineage_id, previous_club_id,
        is_rollover, rollover_note, equipment_count dhe start_of_year_report_status.
      * GET /clubs/:clubId/my-permissions kthen edhe 8 lejet e reja.
      * POST /api/v1/clubs/:clubId/rollover kopjon stafin (primary_teacher,
        mentor), modulet, materialet (club_only->club_only; te tjerat->draft)
        dhe metadaten e skedareve (zero dublikim bajtesh MinIO) pa nxenesit,
        ne status 'pending_approval' me draft Raport Fillimi Viti.
      * POST /api/v1/clubs/:clubId/review kerkon Raport Fillimi Viti
        (submitted/approved -> 409 START_OF_YEAR_REPORT_REQUIRED) para miratimit
        te klubit te bartur dhe e aprovon raportin bashke me klubin.
      * DELETE /api/v1/clubs/:clubId nuk fshin objektet MinIO te ndara nga
        klube te tjera pas rollover-it.
      * Regjistruan equipmentRoutes, reportRoutes dhe schoolMaterialRoutes.
  • Verifikimet ne server (Proxmox LXC): CT 144 dbC/run-migrations.sh (009);
    invalidim RBAC cache ne Redis DB 1 (ose restart CT 143 routeC);
    build/restart i CT 143 (routeC), CT 129 (backendC) dhe CT 145 (clubC);
    nginx -t / reload ne CT 147 (gatewayC).
  • Gati per konfirmimin e Hapit A dhe kalimin te Hapi B (frontendC UI).
- 2026-12-30 (Perditesimi #34 - Hapi B [PERFUNDIMTAR]: frontendC UI per Pajisjet, Raportet Periodike, Rollover & Bazen Didaktike 2-Shtresore):
  • frontendC/src/lib/types.ts & src/lib/format.ts:
    - U shtuan ClubEquipmentItem, EquipmentCategory, EquipmentConditionStatus,
      ClubReportItem, ClubReportType, ClubReportStatus, SchoolDidacticModule,
      SchoolDidacticMaterial, MaterialProgressStatus, MaterialProgressInfo,
      SchoolMaterialProgressSummary, ClubMaterialProgressSummary, TargetLevel.
    - U zgjeruan ClubItem (club_lineage_id, previous_club_id, is_rollover,
      rollover_note, equipment_count, start_of_year_report_status),
      MaterialItem (target_level, is_required_for_level_up, my_progress),
      NotificationCategory ('club_report') dhe ClubPermissionsMap (8 lejet e reja).
    - U shtuan etiketat dhe ngjyrat ne shqip: EQUIPMENT_CATEGORY_LABEL,
      EQUIPMENT_CONDITION_LABEL/CLASS, CLUB_REPORT_TYPE_LABEL,
      CLUB_REPORT_STATUS_LABEL/CLASS, TARGET_LEVEL_LABEL/CLASS,
      MATERIAL_PROGRESS_LABEL/CLASS dhe NOTIFICATION_CATEGORY_LABEL/CLASS
      per 'club_report' ('Raport klubi').
  • frontendC/src/lib/upload.ts:
    - uploadFileTwoPhase() u zgjerua per ownerType 'school_material' (pa
      club_id) dhe 'club_report' (PDF/DOCX/XLSX).
  • frontendC/src/components/club-tabs/equipment-tab.tsx [i ri]:
    - Inventari teknik i klubit (GET /clubs/:clubId/equipment me opsion
      include_archived); CRUD i plote dhe arkivim soft-delete per
      Mesues_Primar/Admin (equipment.manage); Mesues_Mentor
      (equipment.update_status) perditeson vetem condition_status dhe notes.
  • frontendC/src/components/club-tabs/reports-tab.tsx [i ri]:
    - Raportet periodike (start_of_year, mid_year, final) me shfaqje te
      stats_snapshot dhe equipment_snapshot (JSONB), ngarkim/shkarkim/heqje
      shtojcash PDF/DOCX/XLSX ne MinIO, krijim/editim drafti (Mesues_Primar,
      Mesues_Mentor, Admin), dorezim zyrtar vetem nga club_report.submit, dhe
      shqyrtim Aprovo/Refuzo me koment te detyrueshem per club_report.review.
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx:
    - U shtuan tab-et 'Pajisjet' dhe 'Raportet', butoni/formulari 'Barte ne
      vitin e ri' (POST /clubs/:clubId/rollover kur ekziston vit 'planned'),
      badge-i 'Bartur' dhe baneri udhezues per Raportin e Fillimit te Vitit
      kur is_rollover === true dhe start_of_year_report_status !== 'approved'.
    - I kalon isStudent te ClubMaterialsTab.
  • frontendC/src/app/(dashboard)/clubs/page.tsx:
    - Butoni 'Barte' dhe formulari inline per bartjen e klubeve active ose
      archived ne nje vit shkollor 'planned' (+ badge 'Bartur').
  • frontendC/src/app/(dashboard)/dashboard/page.tsx:
    - Karta 'Raporte klubesh ne pritje miratimi' (GET /clubs/pending-reports)
      me butona Aprovo / Refuzo (me koment te detyrueshem) per
      Shef_Departamenti dhe Admin.
  • frontendC/src/app/(dashboard)/materials/page.tsx:
    - Shtresa 1 ('Bazat Didaktike te Pergjithshme — Niveli Easy'): shfaq
      modulet dhe materialet globale (tekst udhezues, skedare MinIO, linqe),
      shiritin e progresit te leximit (/school-materials/progress/summary),
      butonin 'Sheno si te lexuar / te perfunduar' per nxenesit, dhe CRUD te
      plote (module + materiale + upload MinIO) per Admin, Shef_Departamenti
      dhe Zyra_Mesimore.
  • frontendC/src/components/club-tabs/materials-tab.tsx:
    - Shtresa 2: fushat target_level dhe checkbox 'E detyrueshme per kalim
      niveli' (is_required_for_level_up) ne krijim dhe editim; badge-et e
      nivelit, detyrueshmerise dhe progresit; shiriti i progresit per nxenesin;
      gjurmim hapjeje (POST /materials/:materialId/open & download) dhe butoni
      'Sheno si te lexuar' (POST /materials/:materialId/complete).
  • Verifikimet ne server (Proxmox LXC): build/restart i CT 128 (frontendC)
    pas aplikimit te migracionit 009 (CT 144), restart-it te CT 143/129/145
    dhe reload-it te Nginx ne CT 147.
- 2026-12-30 (Perditesimi #35 - Blloku 1 / Hapi A [Databaza & Backend]: Kuizet 2-Shtresore, Motori i Niveleve, Motivimi Medium->Hard & project_tier):
  • dbC (migrations/010_quizzes_levels_progression.sql [i ri], run-migrations.sh):
    - Migracion nder-skema 100% idempotent (ekzekutohet si postgres ne nje transaksion):
      1) route: shton 5 leje atomike (te gjitha is_delegable = FALSE):
         school_quiz.manage (Admin, Shef_Departamenti, Zyra_Mesimore),
         club_quiz.manage (Admin, Mesues_Primar),
         club_quiz.draft (Admin, Mesues_Primar, Mesues_Mentor),
         level.promote (Admin, Mesues_Primar),
         level.read_all (Admin, Drejtoria, Shef_Departamenti, Zyra_Mesimore,
         Mesues_Primar, Mesues_Mentor).
      2) club.materials: shton material_lineage_id (backfill = id, DEFAULT
         gen_random_uuid()) qe progresi i leximit te ruhet gjate rollover-it.
      3) club.projects: shton project_tier ('medium' | 'hard' | 'legendary',
         default 'medium'), origin_type ('standard' | 'continuation' |
         'public_catalog'), continued_from_project_id, catalog_reference_text,
         indeks showcase, dhe zgjeron chk_club_project_team_bounds (medium/hard
         grup 2-5, legendary grup 1-6, individual 1-1).
      4) Motori i unifikuar i kuizeve: club.quizzes (scope 'school' | 'club' me
         CHECK strikt per club_lineage_id, default 70%, 3 tentativa, 30 min
         cooldown), club.quiz_questions ('single_choice' | 'multiple_choice' |
         'true_false'), club.quiz_options, club.quiz_attempts,
         club.quiz_attempt_answers.
      5) Motori i niveleve: club.student_club_levels (PK user_id, club_lineage_id),
         club.level_promotion_requests (Medium -> Hard, 1 pending per
         user_id/club_lineage_id) dhe club.level_promotion_logs (audit trail).
      6) core.notifications: shton kategorine 'level_progression'.
      * Pronesia e 8 tabelave te reja te club_user + GRANT SELECT te backup_reader.
  • routeC (src/lib/policy-engine.ts, src/routes/rbac.ts):
    - Shtoi resource_type 'quiz' dhe 'level', 'level.read_all' ne
      READ_ONLY_ACTIONS dhe lejet globale te Shef_Departamenti / Zyra_Mesimore
      (school_quiz.manage) e Drejtoria (level.read_all).
  • backendC (src/lib/notifications.ts, src/routes/core.ts):
    - Shtoi kategorine 'level_progression' te NotificationCategory dhe Zod.
  • gatewayC (nginx/conf.d/klubet.conf):
    - Shtoi 'quizzes' ne regex-in e clubC (:4003).
  • clubC:
    - src/schemas/common.ts & src/lib/internal-clients.ts: skema per nivelet,
      project_tier, origin_type, quiz scope/question_type dhe 'level_progression'.
    - src/lib/level-engine.ts [i ri]: getStudentClubLevel(), hasRequiredLevel(),
      evaluateEasyToMediumReadiness(), tryAutoPromoteEasyToMedium() (kerkon
      te gjitha materialet/kuizet e detyrueshme Easy Shtresa 1 & 2 + te pakten
      1 kuiz Easy te kaluar, me material_lineage_id dhe advisory lock),
      tryAutoPromoteUserAcrossActiveClubs().
    - src/routes/quizzes.ts [i ri]: CRUD i kuizeve (/api/v1/quizzes),
      pyetje/opsione (pa kthyer kurre is_correct/explanation per nxenesit),
      tentativa me advisory lock/max_attempts/cooldown/time_limit, vleresim
      server-side dhe promocion automatik Easy -> Medium.
    - src/routes/levels.ts [i ri]: GET /clubs/:clubId/my-level,
      GET /clubs/:clubId/levels, GET/POST /clubs/:clubId/level-requests,
      POST /level-requests/:requestId/review (Medium -> Hard), dhe
      POST /clubs/:clubId/members/:userId/promote-level (manual Hard -> Legendary
      ose Admin override).
    - src/routes/school-materials.ts & src/routes/content.ts:
      material_lineage_id ne POST /materials dhe lexim progresi LATERAL sipas
      material_lineage_id; pas /complete niset kontrolli i promocionit automatik.
    - src/routes/clubs.ts: my-permissions kthen 5 lejet e reja; rollover kopjon
      material_lineage_id; caktimi si Koordinator_Klubi kerkon nivel minimal
      'medium' (422 COORDINATOR_LEVEL_REQUIRED).
    - src/routes/projects.ts: GET /api/v1/projects/showcase (Vitrina Edukative
      Hard e dukshme per te gjithe), Level Guard ne POST /projects dhe
      POST /projects/:projectId/members (te gjithe anetaret >= project_tier),
      >= 1 Mesues_Mentor i detyrueshem para Submit per 'legendary', dhe
      dept_approval_status = 'not_required' per 'medium' ('pending' vetem per
      'hard' dhe 'legendary').
    - src/server.ts: regjistroi quizRoutes dhe levelRoutes.
  • Verifikimet ne server (Proxmox LXC): CT 144 dbC/run-migrations.sh (010);
    invalidim RBAC cache ne Redis DB 1 (ose restart CT 143 routeC);
    build/restart i CT 143 (routeC), CT 129 (backendC) dhe CT 145 (clubC);
    nginx -t / reload ne CT 147 (gatewayC).
  • Gati per konfirmimin e Hapit A dhe kalimin te Hapi B (frontendC UI).
- 2026-12-30 (Perditesimi #36 - Blloku 1 / Hapi B [PERFUNDIMTAR]: frontendC UI per Kuizet 2-Shtresore, Motorin e Niveleve, Motivimin & Vitrinen Hard):
  • frontendC/src/lib/types.ts & src/lib/format.ts:
    - U shtuan StudentLevel, ProjectTier, ProjectOriginType, QuizScope,
      QuizQuestionType, QuizOption, QuizQuestion, QuizItem, QuizAttempt,
      EasyToMediumReadiness, LevelPromotionRequest, StudentLevelResponse dhe
      ClubMemberLevelSummary.
    - U zgjeruan ProjectItem (project_tier, origin_type,
      continued_from_project_id, catalog_reference_text), NotificationCategory
      ('level_progression') dhe ClubPermissionsMap (school_quiz.manage,
      club_quiz.manage, club_quiz.draft, level.promote, level.read_all).
    - U shtuan etiketat dhe ngjyrat ne shqip: STUDENT_LEVEL_LABEL/CLASS,
      PROJECT_TIER_LABEL/CLASS, PROJECT_ORIGIN_LABEL,
      LEVEL_REQUEST_STATUS_LABEL/CLASS, QUIZ_QUESTION_TYPE_LABEL dhe
      NOTIFICATION_CATEGORY_LABEL/CLASS per 'level_progression' ('Avancim niveli').
  • frontendC/src/components/quizzes-panel.tsx [i ri]:
    - Komponent i riperdorshem per Testet/Kuizet 2-shtresore (scope 'school'
      dhe 'club').
    - Nxenesit kryejne kuizet me kohemates live (POST /quizzes/:id/attempts/start
      -> POST /quizzes/:id/attempts/:attemptId/submit), shohin rezultatin e
      tentativave te mbetura dhe njoftimin e promocionit automatik Easy->Medium.
    - Admin/Shef_Departamenti/Zyra_Mesimore (school_quiz.manage) dhe
      Mesues_Primar (club_quiz.manage) kane CRUD te plote, shtim/heqje pyetjesh,
      publikim/arkivim dhe listen e rezultateve te nxenesve; Mesues_Mentor
      (club_quiz.draft) krijon dhe editon vetem drafte.
  • frontendC/src/app/(dashboard)/materials/page.tsx &
    src/components/club-tabs/materials-tab.tsx:
    - Shtresa 1 (/materials): seksioni 'Testet e Pergjithshme (Niveli Easy)'.
    - Shtresa 2 (materials-tab.tsx): seksioni 'Testet e Klubit' dhe rifreskim
      automatik i nivelit (onLevelChanged) kur perfundimi i materialit ose
      kuizit promovon nxenesin Easy -> Medium.
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx &
    src/components/club-tabs/members-tab.tsx:
    - Karta e Nivelit te Nxenesit (GET /clubs/:clubId/my-level) me checklist-in
      e sakte Easy -> Medium (5 tregues) dhe Formularin e Kerkeses & Motivimit
      Medium -> Hard (POST /clubs/:clubId/level-requests me evidence_project_id).
    - Paneli i mesuesit te members-tab.tsx: shfaq badge-in e nivelit prane cdo
      nxenesi (GET /clubs/:clubId/levels), listen e kerkesave Medium -> Hard me
      butona Aprovo -> Hard / Refuzo (me koment), dhe butonin 'Ngre ne Legendary'
      (ose ndryshim manual niveli per Admin) me arsyetim te detyrueshem.
  • frontendC/src/app/(dashboard)/projects/page.tsx,
    src/components/club-tabs/projects-tab.tsx &
    src/app/(dashboard)/projects/[projectId]/page.tsx:
    - Tab-i 'Vitrine Edukative — Projekte Hard' (/api/v1/projects/showcase) i
      dukshem per te gjithe nxenesit (perfshire Easy dhe Medium).
    - Krijimi i projektit me zgjedhje te project_tier (sipas nivelit te
      nxenesit), origin_type (standard / continuation me continued_from_project_id /
      public_catalog me catalog_reference_text) dhe kufijte e ekipit per
      Legendary (1-6 nxenes).
    - Detajet e projektit: badge-et project_tier & origin_type dhe paralajmerim
      i qarte per projektet Legendary pa asnje Mesues_Mentor te caktuar.
  • Verifikimet ne server (Proxmox LXC): build/restart i CT 128 (frontendC)
    pas aplikimit te migracionit 010 (CT 144), restart-it te CT 143/129/145
    dhe reload-it te Nginx ne CT 147.
- 2026-12-30 (Perditesimi #37 - Balancim & Stabilizim / Hapi 37A [Backend]):
  • routeC (src/lib/policy-engine.ts):
    - Archived Guard lejon 'project.dept_approve' qe Shef_Departamenti/Admin
      te mbyllin miratimin departamental te projekteve Hard/Legendary edhe kur
      klubi eshte arkivuar (ngjashem me 'report').
  • backendC (src/lib/internal-clients.ts):
    - U zgjerua union-i resource_type me 'school_material', 'equipment', 'quiz'
      dhe 'level' per perputhje te plote me routeC.
  • gatewayC (nginx/conf.d/klubet.conf):
    - U shtua 'level-requests' ne regex-in e clubC (:4003) per
      POST /api/v1/level-requests/:requestId/cancel.
  • clubC:
    - src/lib/internal-clients.ts: u shtua helper-i
      fetchDeptHeadOrAdminFallbackIds() qe njofton vetem Shef_Departamenti
      (dhe Admin vetem si fallback nese s'ka asnje Shef_Departamenti aktiv).
      U aktivizua ne clubs.ts, content.ts, projects.ts dhe reports.ts.
    - src/routes/clubs.ts: POST /clubs/:clubId/rollover perjashton materialet
      me status='rejected' (kopjon vetem 'active' dhe 'pending_approval').
    - src/routes/content.ts & src/routes/uploads.ts:
      * POST /materials/:materialId/complete (plus GET /open /download &
        files/:id/download) regjistron progresin dhe ndez promocionin
        automatik tryAutoPromoteEasyToMedium() VETEM nese nxenesi eshte anetar
        aktiv i atij klubi (jo-anetaret lejohen vetem te lexojne school_public).
      * GET /clubs/:clubId/materials/progress mbron numëruesit me
        canViewUnpublishedClub + club.read.
    - src/routes/projects.ts:
      * POST /clubs/:clubId/projects bllokon krijimin kur klubi nuk eshte
        'active' (409 CLUB_ARCHIVED / CLUB_NOT_ACTIVE).
      * Kur krijuesi eshte staf (CLUB_TEACHER_ELIGIBLE_ROLES ose
        primary_teacher/mentor aktiv), shtohet si team_role='mentor' (jo
        'leader'), pa zene vend nxenesi te team_size.
      * Rregullat strikte origin_type: 'continuation' kerkon
        continued_from_project_id (projekt Hard approved/evaluated i te
        njejtit club_lineage_id perfshire vitet e kaluara); 'public_catalog'
        kerkon catalog_reference_text jo-bosh.
      * U shtua GET /api/v1/clubs/:clubId/continuation-candidates (liston
        projektet Hard approved/evaluated neper te gjitha vitet e lineage-it).
      * PATCH /projects/:projectId kufizohet strikt te Leader_Projekti,
        Mesues_Primar dhe Admin (assertProjectLeaderOrManager).
      * POST /projects/:projectId/members perjashton te gjithe
        CLUB_TEACHER_ELIGIBLE_ROLES (jo vetem 'Mesues').
      * POST /projects/:projectId/dept-review verifikon edhe
        current_status IN ('approved', 'evaluated').
    - src/routes/quizzes.ts:
      * POST /attempts/start & POST /attempts/:attemptId/submit zbatojne
        Archived Guard, statusin 'active' te klubit/kuizit dhe club.read.
      * POST /attempts/:attemptId/submit kthen question_feedback
        ({ question_id, is_correct, points_earned, explanation }) pa ekspozuar
        opsionet e sakta.
      * PATCH /quizzes/:quizId dhe editimi/heqja e pyetjeve rrisin
        club.quizzes.version.
      * DELETE /quizzes/:quizId/questions/:questionId dhe endpoint-i i ri
        PATCH /quizzes/:quizId/questions/:questionId bllokohen me 409
        QUIZ_HAS_ATTEMPTS kur kuizi ka tentativa te regjistruara.
    - src/routes/levels.ts:
      * GET /clubs/:clubId/my-level dhe GET /clubs/:clubId/level-requests
        mbrohen me canViewUnpublishedClub + club.read.
      * POST /clubs/:clubId/members/:userId/promote-level verifikon qe
        :userId eshte anetar aktiv student/coordinator i klubit.
      * U shtua POST /api/v1/level-requests/:requestId/cancel (nga vete
        nxenesi kur status='pending', me Archived Guard).
    - src/routes/equipment.ts: showArchived verifikohet permes routeC
      (equipment.manage ose report.read) pa role te koduara.
    - src/routes/reports.ts: u shtua DELETE /api/v1/clubs/:clubId/reports/:reportId
      (vetem kur status='draft', me pastrim te shtojcave MinIO te pandara).
    - src/routes/internal.ts: /internal/stats/overview dhe /internal/stats/clubs
      u pasuruan me numëruesit e kuizeve, niveleve, raporteve dhe pajisjeve.
  • Dokumentacioni: u sinkronizuan seksionet 10-13 me gjendjen reale (10 rolet,
    rregullat e reja Nginx, kontratat #21-#37A) pa fshire asnje rresht ekzistues.
  • Gati per HAPIN 37B (frontendC UI).
- 2026-12-30 (Perditesimi #37B - Balancim & Stabilizim / Hapi 37B [Frontend UI]):
  • frontendC/src/lib/types.ts:
    - Shtuar fusha opsionale version?: number te QuizItem.
    - Shtuar tipet QuizQuestionFeedback (question_id, is_correct, points_earned,
      explanation) dhe ContinuationCandidate (kandidatet e vazhdimit nder-vite).
  • frontendC/src/components/quizzes-panel.tsx:
    - Pas dorezimit te kuizit (POST /quizzes/:quizId/attempts/:attemptId/submit),
      shfaqet question_feedback nen secilen pyetje (Sakte/Gabim, piket dhe
      shpjegimi explanation pa ekspozuar celesat para/gjate tentatives).
    - Shtuar checkbox-i "Perziej renditjen e pyetjeve" (shuffle_questions) ne
      formularin e krijimit dhe editimit/menaxhimit te kuizit.
    - Shtuar editimi inline i pyetjeve (PATCH /quizzes/:quizId/questions/:questionId)
      kur kuizi nuk ka tentativa (manageHasAttempts === false).
    - Kur kuizi ka tentativa (manageHasAttempts === true), butonat e editimit
      dhe fshirjes se pyetjeve fshihen/caktivizohen dhe shfaqet njoftimi shpjegues.
    - Shfaqet badge-i v{version} i kuizit dhe explanation ne pamjen e stafit.
  • frontendC/src/components/club-tabs/members-tab.tsx:
    - Butoni "Bej Koordinator" caktivizohet (disabled) per nxenesit me nivel
      'easy' (ose pa nivel te regjistruar) me tooltip "Kerkon nivelin Medium+".
  • frontendC/src/components/club-tabs/reports-tab.tsx:
    - Shtuar handleDeleteDraftReport dhe butoni "Fshi draftin"
      (DELETE /clubs/:clubId/reports/:reportId me konfirmim) per raportet me
      status === 'draft' si ne listen e raporteve ashtu edhe ne panelin e detajit.
  • frontendC/src/components/club-tabs/materials-tab.tsx:
    - Shtuar prop isActiveMember?: boolean (default true) dhe logjika
      isTrackedStudent = isStudent && isActiveMember.
    - Per jo-anetaret e klubit (p.sh. lexim school_public), fshihen/nuk nisen
      gjurmimi i progresit, shiriti i progresit, /open, "Sheno si te lexuar"
      dhe paneli i kuizeve; handleMarkComplete trajton member_only_tracking: true.
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx:
    - Shtuar school_role ne dependency array te loadClub (useCallback).
    - Shtuar handleCancelLevelRequest dhe butoni "Anulo kerkesen"
      (POST /level-requests/:requestId/cancel me konfirmim) kur kerkesa e
      nxenesit Medium -> Hard eshte me status === 'pending'.
    - Kufizuar canCreateProject vetem kur club.status === 'active'.
    - Kaluar isActiveMember={myClubRole !== null} te ClubMaterialsTab dhe
      isActiveClub={club.status === 'active'} te ClubProjectsTab.
  • frontendC/src/components/club-tabs/projects-tab.tsx:
    - Shtuar prop isActiveClub?: boolean (default true); fshihet "+ Projekt i ri"
      dhe shfaqet njoftimi informues kur klubi nuk eshte active (dhe jo arkivuar).
    - Kur zgjidhet origin_type = 'continuation', ngarkohen kandidatet nder-vite
      nga GET /clubs/:clubId/continuation-candidates dhe perzgjedhja eshte e
      detyrueshme (HTML required + validim JS).
    - Kur zgjidhet origin_type = 'public_catalog', catalog_reference_text behet
      e detyrueshme (HTML required + validim JS).
  • frontendC/src/app/(dashboard)/projects/page.tsx:
    - Filtruar creatableClubs vetem per c.status === 'active' (edhe per Admin).
    - Kur origin_type = 'continuation', ngarkohen kandidatet nga
      GET /clubs/:clubId/continuation-candidates me perzgjedhje te detyrueshme.
    - Kur origin_type = 'public_catalog', catalog_reference_text eshte e
      detyrueshme.
  • frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx:
    - canEditProject kufizohet strikt te !isArchived && (isTeamLeader ||
      isPrimaryTeacher || school_role === 'Admin') (jo per team_role = 'member').
    - Kur shtohet nxenesi i pare ne nje projekt te krijuar nga stafi
      (studentTeam.length === 0), caktohet automatikisht team_role = 'leader'.
    - Lista availableClubStudents kufizohet vetem te nxenesit (school_role = 'Nxenes').
  • Verifikim & Gatishmeri:
    - Hapi 37A (Backend) dhe Hapi 37B (Frontend) jane te kompletuar dhe te
      sinkronizuar. Pas deploy/build ne LXC (CT 143/129/145/128 + nginx reload
      ne CT 147), platforma eshte gati per dy blloqet e fundit (Manuali Zyrtar i
      Projekteve G1-G6 / Alfa-Beta-Release / Komisioni dhe Flete-Porosite &
      Rezervimi i Pajisjeve).
- 2026-12-31 (Perditesimi #38 - Blloku 2 / Hapi B1 [DB + Backend + Gateway]):
  • dbC (migrations/011_purchase_orders_reservations_catalog.sql + run-migrations.sh):
    - Skema "route": shtuar 11 leje atomike (is_delegable=FALSE):
      purchase_order.{create,verify,dept_approve,order,confirm_delivery},
      equipment.{reserve,reservation_review},
      catalog.{publish,propose,match_apply,match_approve}.
    - Skema "club":
      * club.purchase_orders & club.purchase_order_items (monedhat ALL/EUR/USD,
        project_id opsional per klubin ose hard/legendary, generated line_total,
        sekuence PO-YYYY-XXXX) + zgjerim i club.stored_files me owner_type='purchase_order'.
      * club.equipment_reservations (lidhur me club.club_equipment, afat max 14 dite,
        statuset pending/confirmed/rejected/cancelled/checked_out/returned,
        return_condition per raportim gjendjeje pas perdorimit).
      * club.project_catalog_topics (code CAT-YYYY-XXX, target_tier hard/legendary,
        max_parallel_teams default 1) & club.project_catalog_matches
        (pending_mentor -> pending_dept -> approved, created_project_id).
      * club.projects.catalog_topic_id (ruan catalog_reference_text ekzistues).
      * club.level_promotion_logs: shtuar 'catalog_match_approved'.
      * Pronesia club_user dhe SELECT per backup_reader per tabelat/sekuencat e reja.
    - Skema "core": core.notifications shton kategorite 'purchase_order',
      'equipment_reservation', 'catalog_match'.
  • routeC (src/lib/policy-engine.ts, src/routes/rbac.ts):
    - Zgjeruar ResourceType me 'purchase_order', 'equipment_reservation',
      'catalog_topic', 'catalog_match'.
    - Archived Guard perjashton vetem 'purchase_order.order',
      'purchase_order.confirm_delivery' dhe 'equipment.reservation_return'
      qe te mbyllen porosite/kthimet e pajisjeve edhe pas arkivimit te klubit.
    - Shef_Departamenti merr lejet globale per Flete-Porosite dhe Katalogun/Match.
  • backendC (src/lib/internal-clients.ts, src/lib/notifications.ts, src/routes/core.ts):
    - Sinkronizuar resource_type dhe kategorite e reja te njoftimeve.
  • gatewayC (nginx/conf.d/klubet.conf):
    - Shtuar purchase-orders, equipment-reservations, catalog-topics, catalog-matches
      te rregulli regex i clubC (:4003).
  • clubC:
    - Shtuar src/lib/equipment-availability.ts (algoritmi sweep-line [starts_at, ends_at)
      kunder double-booking konkurrues nen FOR UPDATE mbi club.club_equipment).
    - Shtuar src/routes/purchase-orders.ts (zinxhiri draft -> submitted -> teacher_verified
      -> approved -> ordered [Shef/Admin] -> delivered [Shef/Admin/Mesues_Primar],
      fatura/preventiva ne MinIO bucket club-materials).
    - Shtuar src/routes/equipment-reservations.ts (pending per nxenesit, confirmed
      direkt per stafin, max 14 dite, checkout & return me auto-perditesim te
      condition_status dhe njoftim te ekipeve me rezervime te ardhshme).
    - Shtuar src/routes/catalog.ts (Banka e Temave Publike, propozim nga nxenes hard+,
      rrjedha Match 2-hapeshe pending_mentor -> pending_dept -> approved qe krijon
      projektin dhe ben auto-promovim te kontrolluar hard -> legendary).
    - Perditesuar equipment.ts (bllokon me 409 EQUIPMENT_HAS_ACTIVE_RESERVATIONS uljen
      e sasise ose arkivimin me rezervime aktive), uploads.ts (owner_type='purchase_order',
      ext pdf/docx/xlsx/png/jpg/jpeg/webp), clubs.ts (my-permissions), internal.ts
      (numëruesit e rinj), schemas/common.ts, lib/storage.ts, lib/internal-clients.ts, server.ts.
  • Gati per HAPIN B2 (frontendC UI).
- 2026-12-31 (Perditesimi #39 - Blloku 2 / Hapi B2 [Frontend UI]):
  • frontendC/src/lib/types.ts:
    - Shtuar tipet CurrencyCode, PurchaseOrder, PurchaseOrderItem,
      PurchaseOrderStatus, EquipmentReservation, EquipmentReservationStatus,
      ReservationReturnCondition, EquipmentAvailabilitySlot, CatalogTopic,
      CatalogTopicStatus, CatalogMatch dhe CatalogMatchStatus.
    - Zgjeruar ClubPermissionsMap me 11 lejet e reja (purchase_order.*,
      equipment.reserve, equipment.reservation_review, catalog.*) dhe
      NotificationCategory me 'purchase_order', 'equipment_reservation',
      'catalog_match'; shtuar catalog_topic_id te ProjectItem.
  • frontendC/src/lib/format.ts:
    - Shtuar etiketat dhe badge-et me ngjyra ne shqip per Flete-Porosite,
      Rezervimet e Pajisjeve, return_condition, Katalogun Publik / Match dhe
      3 kategorite e reja te njoftimeve.
  • frontendC/src/lib/upload.ts:
    - Zgjeruar uploadFileTwoPhase() me ownerType: 'purchase_order' per
      ngarkimin e faturave dhe preventivave direkt ne MinIO (club-materials).
  • frontendC/src/app/(dashboard)/layout.tsx:
    - Shtuar lidhja "Katalogu i Projekteve" (/catalog) ne menune kryesore per
      te gjithe perdoruesit e autentikuar.
  • frontendC/src/components/club-tabs/purchase-orders-tab.tsx (i ri):
    - Listim me filtra (status / projekt), formular krijimi me rreshta
      artikujsh dhe llogaritje live te estimated_total, monedha ALL/EUR/USD,
      menaxhim shtojcash MinIO dhe zinxhiri i plote i butonave sipas rolit:
      Dorezo -> Verifiko Teknikisht / Kthe -> Aprovo Buxhetin / Kthe / Refuzo
      -> Sheno te Porositur -> Konfirmo Dorezimin ne laborator.
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx:
    - Shtuar tab-i "Fletë-Porositë" me mbeshtetje query params (?tab=&project_id=)
      dhe kaluar lejet e reja te ClubEquipmentTab dhe ClubPurchaseOrdersTab.
  • frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx:
    - Shtuar paneli i shpejte "Baza materiale & Pajisjet e laboratorit" per
      projektet Hard dhe Legendary me lidhje direkte te Flete-Porosite dhe
      rezervimi i pajisjeve.
  • frontendC/src/components/club-tabs/equipment-tab.tsx:
    - Shtuar sub-tab-i "Rezervimet e Pajisjeve" me formular rezervimi,
      kontroll live te disponueshmerise (sweep-line /availability),
      Konfirmo/Refuzo/Anulo, Check-out dhe Return me return_condition.
  • frontendC/src/app/(dashboard)/catalog/page.tsx (i ri):
    - Listim me filtra (kategoria, target_tier, kerkim), propozim/publikim
      temash (stafi publikon direkt; nxenesit Hard+ dergojne pending_approval),
      formular "Apliko / Match" me 1+ mentore te detyrueshem e kerkim ekipi,
      dhe paneli i Aplikimeve Match (Konfirmo Mentorimin / Aprovo Match ->
      hap projektin e krijuar /projects/[created_project_id]).
  • frontendC/src/app/(dashboard)/dashboard/page.tsx:
    - Shtuar radhet e Flete-Porosive ne pritje (/purchase-orders/pending-review)
      dhe aplikimeve Match ne pritje (/catalog-matches?status=pending_dept) per
      Shef_Departamenti dhe Admin.
  • Gatishmeria: Blloku 2 (Hapi B1 + Hapi B2) eshte i kompletuar dhe gati per
    deploy/build ne Proxmox LXC (CT 144 dbC migrimi 011, CT 143/129/145/128
    build/restart, CT 147 nginx reload).
- 2026-12-31 (Perditesimi #40 - Hapi 40A: Mbyllja e Devijimeve [DB 012 + Backend + Infra + Readme]):
  • dbC/migrations/012_audit_fixes_and_permissions.sql (i ri) & dbC/run-migrations.sh:
    - Regjistruar leja 'equipment.reservation_return' (is_delegable=FALSE) dhe
      mapuar te Admin, Mesues_Primar dhe Mesues_Mentor (perjashtim nga Archived Guard).
    - Mapuar 'catalog.publish' dhe 'catalog.propose' edhe te Mesues_Primar dhe
      Mesues_Mentor (perputhje ne kontekst klubi dhe /my-permissions).
    - Rikrijuar indeksi i pjesshem idx_club_po_pending_dept me statuset
      ('teacher_verified', 'approved', 'ordered').
  • clubC/src/routes/equipment-reservations.ts:
    - Hequr falsifikimi i club_status gjate /return; tani thirret drejtperdrejt
      assertRbac me 'equipment.reservation_return' dhe club_status real.
    - Zevendesuar kontrollet manuale te archived/pronesise te PATCH dhe /cancel
      me kontrolle zyrtare RBAC ne routeC (equipment.reservation_review / reserve).
  • clubC/src/routes/clubs.ts:
    - Shtuar 'equipment.reservation_return' ne GET /clubs/:clubId/my-permissions.
    - Zgjeruar bllokimi 409 CLUB_HAS_ACTIVITY te DELETE /clubs/:clubId per
      purchase_orders, equipment_reservations, club_reports dhe project_catalog_matches.
    - Shtuar Separation of Duties (403 SELF_APPROVAL_FORBIDDEN) te POST /clubs/:clubId/review.
    - Vendosur assertRbac/Archived Guard ne fillim te PATCH /members/:userId/role
      para thirrjeve te jashtme (authC/routeC/settings).
  • Separation of Duties (403 SELF_APPROVAL_FORBIDDEN, pervec Admin) shtuar edhe ne:
    - clubC/src/routes/content.ts (POST /materials/:materialId/review)
    - clubC/src/routes/reports.ts (POST /clubs/:clubId/reports/:reportId/review)
    - clubC/src/routes/projects.ts (POST /projects/:projectId/dept-review — krijuesi ose vleresuesi final)
    - clubC/src/routes/purchase-orders.ts (POST /verify dhe POST /dept-review)
    - clubC/src/routes/catalog.ts (POST /catalog-topics/:topicId/review dhe POST /catalog-matches/:matchId/dept-review)
  • clubC/src/routes/catalog.ts:
    - PATCH /catalog-topics/:topicId: shtuar assertRbac, bllokim statusi (propozuesi
      editon vetem draft/rejected; vetem Shef_Departamenti/Admin publikojne/arkivojne
      ose editojne temat e tjera) dhe ri-validim max_team_size sipas target_tier.
    - GET /catalog-matches: Mesues_Primar sheh te gjitha Match-et e klubit te vet.
    - POST /catalog-topics/:topicId/matches: ndaluar Admin si lead_student_id (403)
      dhe zevendesuar kontrolli i hardkoduar me assertRbac('catalog.match_apply').
    - dept-review: ri-verifikim i anetaresise aktive te ekipit/mentoreve para krijimit te projektit.
  • clubC/src/routes/purchase-orders.ts & clubC/src/routes/uploads.ts:
    - Shtrenguar pronesia (assertCanEditOrder & assertCanModifyPurchaseOrderFile):
      vetem po.created_by, anetar aktiv i projektit te lidhur, Mesues_Primar aktiv
      ose Admin mund te modifikojne/fshijne rreshtat dhe shtojcat e PO draft/returned
      (initiate, complete, DELETE /files/:fileId).
  • Integriteti i te dhenave:
    - clubC/src/routes/equipment.ts: arkivimi i pajisjes bllokohet per cdo rezervim
      checked_out (perfshire te vonuarat) ose pending/confirmed me ends_at > NOW().
    - clubC/src/lib/student-policy.ts & clubC/src/routes/policies.ts: kuota e
      nxenesit numeron vetem klubet active dhe pending_approval.
    - clubC/src/routes/quizzes.ts: POST /quizzes/:quizId/questions bllokohet me
      409 QUIZ_HAS_ATTEMPTS (me lock FOR UPDATE) dhe rrit club.quizzes.version.
    - clubC/src/routes/projects.ts: DELETE bllokohet (409 PROJECT_HAS_ACTIVITY) kur ka
      PO/rezervime te lidhura; Submit verifikon activeTeamSize === 1 per individual;
      Evaluations bllokon ri-vleresimin (409) kur dept_approval_status eshte approved/pending.
    - clubC/src/routes/internal.ts: pasuruar GET /internal/stats/academic-years/:yearId
      me statistikat #37/#38 (quizzes, levels, reports, equipment, purchase_orders,
      equipment_reservations, catalog dhe kolona per klub).
  • Hardening, backupC & Dokumentacion:
    - ENABLE_SWAGGER=false vendosur ne authC, routeC, backendC dhe clubC (.env.example).
    - Pastruar kodet e paperpunuara PostgreSQL SQLSTATE (5 karaktere) ne te 4
      error-handler.ts (authC, routeC, backendC, clubC).
    - backupC/scripts/backup.sh & restore-check.sh: .sha256 tani ruan emra relative
      qe verifikimi i weekly/monthly te funksionoje edhe pas rotacionit 7-ditor te daily/.
    - Sinkronizuar Seksionet 1, 6, 9, 10, 12 dhe 14 te Readme.txt dhe kopjuar
      identik te gatewayC/docs/Readme.txt (0 rreshta te fshire).
  • Shenim deploy pas 40A: ekzekuto migracionin 012 ne CT 144 (dbC), bej invalidate
    cache-it RBAC ne routeC (POST /internal/rbac/cache/invalidate ose restart CT 143),
    build/restart CT 142/143/129/145/149. Gati per Hapin 40B (frontendC UI).
- 2026-12-31 (Perditesimi #40B - Hapi 40B: frontendC UI + perjashtimi i rollover-it):
  • clubC/src/routes/clubs.ts:
    - DELETE /api/v1/clubs/:clubId: lejon fshirjen e klubit ne status 'pending_approval'
      ose 'draft' kur raporti i vetem ekzistues eshte 'start_of_year' me status 'draft'
      (pa raporte te dorezuara/aprovuara).
  • frontendC/src/middleware.ts & frontendC/src/app/(dashboard)/layout.tsx:
    - Shtuar '/catalog/:path*' ne config.matcher te middleware.ts.
    - Mobile Role Switcher shfaq tani etiketen ne shqip SCHOOL_ROLE_LABEL[role].
  • frontendC/src/lib/types.ts & frontendC/src/app/(dashboard)/admin/page.tsx:
    - Shtuar 'equipment.reservation_return' te ClubPermissionsMap.
    - Pasuruar ReportsOverview, ClubReportRow dhe AcademicYearReportResponse me
      metrikat #37/#38 (quizzes, levels, reports, equipment, purchase_orders,
      equipment_reservations, catalog).
    - Shfaqur kolonat dhe kartat e reja #37/#38 ne tabelen e Raportit te Klubeve
      dhe ne Raportin sipas Vitit Shkollor te /admin.
  • frontendC/src/app/(dashboard)/dashboard/page.tsx:
    - Shtuar radha "Tema katalogu në pritje miratimi" (GET /catalog-topics?status=pending_approval)
      me butonat Aprovo/Refuzo per Shef_Departamenti dhe Admin.
    - Zgjeruar rejectTarget me 'topic' dhe 'match' dhe shtuar butoni Refuzo (me
      review_note te detyrueshem) prane Aprovo Match te pendingMatches.
    - Shfaqur kartela "Klubet e mia" edhe per rolet mbikqyrese (Shef_Departamenti,
      Drejtoria, Zyra_Mesimore, Admin) kur drejtojne ose mentorohen ne nje klub.
  • frontendC/src/app/(dashboard)/clubs/[clubId]/page.tsx:
    - Kaluar currentUserId, isAdmin, isPrimaryTeacher (myClubRole === 'primary_teacher')
      dhe canReturnReservations te ClubPurchaseOrdersTab dhe ClubEquipmentTab.
  • frontendC/src/components/club-tabs/purchase-orders-tab.tsx:
    - Saktesuar canEditSelected (vetem krijuesi, anetar aktiv i projektit te lidhur,
      Mesues_Primar ose Admin) ne perputhje me backend-in #40A.
    - Shtuar formularet inline te editimit per metadatat e Flete-Porosise
      (PATCH /purchase-orders/:orderId) dhe per rreshtat e artikujve
      (PATCH /purchase-orders/:orderId/items/:itemId) ne status draft/returned.
  • frontendC/src/components/club-tabs/equipment-tab.tsx:
    - Saktesuar butonat Ndrysho/Anulo (vetem requested_by ose canReviewReservations)
      dhe Kthe (Return) (canReturnReservations ose canReviewReservations).
    - Shtuar formulari inline i editimit (PATCH /equipment-reservations/:reservationId)
      per ndryshimin e sasise, orarit dhe qellimit ne status pending/confirmed.
  • frontendC/src/app/(dashboard)/catalog/page.tsx:
    - Modali Match ngarkon klubet e anetaresimit aktiv (?mine=true&status=active&limit=50)
      per nxenesit; butoni Apliko/Match shfaqet vetem per Nxenes.
    - Shtuar butonat dhe formulari inline Ndrysho (PATCH /catalog-topics/:topicId)
      dhe Arkivo (DELETE /catalog-topics/:topicId) sipas rolit dhe statusit.
  • Gatishmeria: Perditesimi #40 (Hapi 40A + Hapi 40B) eshte i plote. Pas deploy-it
    duhet ekzekutuar migracioni 012 ne CT 144 (dbC), invalidim cache-i RBAC ne CT 143
    (routeC) dhe build/restart ne CT 142/143/129/145/128/149.
- 2026-12-31 (Perditesimi #41 - Blloku 3 / Hapi C1: Manuali Zyrtar i Projekteve [DB 013 + Backend]):
  • dbC/migrations/013_official_project_manual_gates_commission.sql (i ri) & dbC/run-migrations.sh:
    - Shtuar lejet RBAC (is_delegable=FALSE): project.gate_review,
      project.commission_manage dhe project.commission_evaluate (perjashtim Archived Guard).
    - Mapuar: Admin (te 3), Shef_Departamenti (te 3), Drejtoria & Mesues
      (project.commission_evaluate kur caktohen ne komision), Mesues_Primar (te 3),
      Mesues_Mentor (gate_review & commission_evaluate).
    - Zgjeruar club.projects me professional_field ('elektronike'|'informatike'|
      'mekatronike'|'ai'|'sisteme_smart'|'tjeter'), current_phase (1..7) dhe
      fushat e procesverbalit final te Komisionit.
    - Krijuar tabelat e reja (me pronesi club_user & SELECT per backup_reader):
      club.project_gates (G1–G6), club.project_certification_forms (Alfa/Beta/Release),
      club.project_individual_chapters (3+n & Deklarata e Autoresise),
      club.project_weekly_logs ("Di – Bën – Reklamon"),
      club.project_commission_members (min 2 staf, 1 chair) dhe
      club.project_commission_scores (Komponenti A + B, nota 4–10).
    - Shtuar kategorite e njoftimeve 'project_gate' dhe 'commission_evaluation'
      ne core.notifications.
  • routeC (CT 143) & backendC (CT 129):
    - routeC/src/lib/policy-engine.ts: perjashtim Archived Guard per
      'project.commission_evaluate' (mbyllja e procesverbalit edhe pas arkivimit);
      shtuar 3 lejet e reja te Shef_Departamenti.
    - routeC/src/routes/rbac.ts: shtuar resource_type 'project_gate' dhe 'project_commission'.
    - backendC/src/lib/notifications.ts & backendC/src/routes/core.ts: shtuar
      kategorite 'project_gate' dhe 'commission_evaluation'.
  • clubC (CT 145):
    - clubC/src/schemas/common.ts & clubC/src/lib/internal-clients.ts: shtuar
      skemat Zod, resource_type dhe kategorite e njoftimeve per Bllokun 3.
    - clubC/src/lib/project-manual.ts (i ri): GATE_DEFINITIONS, ensureProjectGates,
      scoreToGrade (0-100 -> 4-10), computeCommissionAverages dhe
      assertProjectFinalSubmitGates (G6 + Release + kapitujt 3+n me Deklarate Autoresie).
    - clubC/src/routes/project-manual.ts (i ri) & regjistruar ne server.ts:
      endpoint-et /projects/:projectId/{gates,certifications,chapters,weekly-logs,
      commission,official-dossier} me kalim sekuencial G1-G6, Separation of Duties,
      matrixe rolesh per cdo Gate/Formular, fshehje te drafteve/notave te paperfunduara
      nga nxenesit, dhe verifikim real i anetaresise se Komisionit (perjashtim Archived Guard).
    - clubC/src/routes/projects.ts & catalog.ts & clubs.ts: integruar professional_field,
      inicializimi G1-G6 per projektet Hard/Legendary (edhe nga Match), bllokimi
      i fshirjes me porta te miratuara/Komision, kontrolli final G6+3+n para Submit,
      dhe 3 lejet e reja te /my-permissions.
  • Shenim: Të gjitha rrugët e reja (/api/v1/projects/*) mbulohen automatikisht nga
    regex-i ekzistues ne gatewayC/nginx/conf.d/klubet.conf.
  • Gati per HAPIN C2 (frontendC UI + pamja zyrtare Print/PDF e dosjes).
- 2026-12-31 (Perditesimi #42 - Blloku 3 / Hapi C2: frontendC UI & Pamja Zyrtare Print/PDF):
  • frontendC/src/lib/types.ts & frontendC/src/lib/format.ts:
    - Shtuar tipet ProfessionalField, GateCode, GateStatus, ProjectGate,
      CertificationFormType, CertificationDecision, CertificationForm,
      ProjectGatesResponse, ChapterStatus, IndividualChapter,
      ChapterTeamCompletion, ProjectChaptersResponse, WeeklyLogEntry,
      CommissionRole, CommissionMember, CommissionScore,
      CommissionProjectAverage, CommissionIndividualAverage,
      CommissionResponse dhe OfficialDossierResponse.
    - Zgjeruar ProjectItem (professional_field, current_phase,
      commission_finalized_*, commission_final_*), ClubPermissionsMap
      ('project.gate_review', 'project.commission_manage',
      'project.commission_evaluate') dhe NotificationCategory ('project_gate',
      'commission_evaluation').
    - Shtuar etiketat dhe badge-et ne shqip per drejtimet profesionale, 7 Fazat,
      portat G1–G6 dhe rolet e autorizuara, formularet Alfa/Beta/Release,
      kapitujt 3+n, rolet e Komisionit dhe 2 kategorite e reja te njoftimeve.
  • frontendC/src/app/(dashboard)/layout.tsx:
    - Shtuar klasat print:hidden / print:bg-white / print:p-0 qe sidebar-i,
      header-i dhe mesazhet AD te fshihen automatikisht gjate printimit PDF.
  • frontendC/src/components/club-tabs/projects-tab.tsx & projects/page.tsx:
    - Shtuar perzgjedhja dhe badge-i i drejtimit profesional (professional_field)
      ne krijimin e projekteve dhe kartat e projekteve (perfshire Vitrinen Hard).
  • frontendC/src/components/project-manual-panel.tsx (i ri):
    - Paneli i plote i Manualit Zyrtar "Harry Fultz" per projektet Hard dhe Legendary:
      (A) shiriti vizual 7-fazor + kartat e portave sekuenciale G1–G6 (Dorezo /
          Mirato / Kthe per rishikim me koment);
      (B) formularet interaktive Alfa (G3), Beta (G5) dhe Release (G6) me
          checklist-et zyrtare, riskun teknik, stabilitetin, performancen dhe
          perputhjen SMART;
      (C) Kapitulli Individual 3+n me te gjitha nenseksionet e Manualit,
          Deklaraten e detyrueshme te Autoresise, dukshmerine e kapitujve te
          dorezuar te shokeve te ekipit dhe verifikimin nga mentori;
      (D) Regjistri Javor "Di – Bën – Reklamon" me verifikim mentori;
      (E) Komisioni Vleresues (kerkim stafi, min. 2 anetare, 1 chair), formularët
          A (0–100 -> nota 4–10) e B (individual per cdo nxenes) edhe ne klub te
          arkivuar, dhe mbyllja e procesverbalit nga Kryetari.
  • frontendC/src/app/(dashboard)/projects/[projectId]/page.tsx:
    - Shtuar professional_field ne editim (PATCH) + badge-et e drejtimit dhe
      fazes aktuale; integruar <ProjectManualPanel /> per projektet Hard/Legendary.
  • frontendC/src/app/(dashboard)/projects/[projectId]/dossier/page.tsx (i ri):
    - Faqe e dedikuar /projects/[projectId]/dossier per pamjen zyrtare Print/PDF
      (GET /projects/:projectId/official-dossier) me CSS print:* te paster:
      koka "Harry Fultz", te dhenat & ekipi, G1–G6, Alfa–Beta–Release,
      Kapitujt 3+n, Regjistri Di–Bën–Reklamon dhe Procesverbali me nenshkrimet.
  • Gatishmeria: Blloku 3 (Hapi C1 + Hapi C2) eshte kompletuar. Pas deploy-it
    duhet ekzekutuar migracioni 013 ne CT 144 (dbC), invalidim cache-i RBAC ne
    CT 143 (routeC) dhe build/restart ne CT 143 (routeC), CT 129 (backendC),
    CT 145 (clubC) dhe CT 128 (frontendC).
- 2027-01-01 (Perditesimi #43 - Hapi D1: Entiteti Departament & Kufijte Dinamike):
  • Qellimi: Prezantimi i `club.departments` me caktim te Shefit te Departamentit
    (`head_user_id`), kufij dinamike per departament (me fallback te `core.system_settings`)
    dhe izolim strikt i radheve/miratimeve/njoftimeve sipas departamentit (pa mutuar
    `auth.users.school_role` qe sinkronizohet nga Active Directory cdo 300s).
  • dbC:
    - Migracioni i ri idempotent `dbC/migrations/014_departments_and_dynamic_limits.sql`
      (shtuar edhe te `dbC/run-migrations.sh`):
      * Leja RBAC `department.manage` (is_delegable=FALSE, vetem Admin).
      * Celesi global fallback `max_projects_per_student = 2` ne `core.system_settings`.
      * Tabela `club.departments` (code, slug, name, description, head_user_id,
        max_clubs_per_student, max_projects_per_student, default_team_min/max,
        is_active, archived_at; pronesi club_user, SELECT per backup_reader).
      * Seed kanonik i 5 departamenteve: elektronike, informatike, mekatronike,
        ai_smart, pergjithshme.
      * Shtuar dhe backfill `department_id NOT NULL` ne `club.clubs` (nga `category`)
        dhe `club.project_catalog_topics` (nga `domain_category`), duke ruajtur
        fushat ekzistuese si etiketa dytesore.
      * Zgjeruar `chk_club_project_team_bounds` ne 1..6 per projektet group medium/hard.
  • routeC:
    - `policy-engine.ts` & `rbac.ts`: shtuar resource_type `'department'` dhe flamuri
      i kontekstit `is_department_head` (kaluar nga clubC). Per `Shef_Departamenti`,
      Shtresa 1 (`school_material.manage`, `school_quiz.manage`) dhe leximi global
      mbeten globale, ndersa veprimet e miratimit/buxhetit/G3/katalogut kerkojne
      `is_department_head !== false` (ndryshe bien ne hapi 4 per rolin e klubit).
  • backendC & gatewayC:
    - `backendC/src/lib/core-repository.ts`: shtuar validator per `max_projects_per_student`.
    - `gatewayC/nginx/conf.d/klubet.conf`: shtuar `departments` ne regex-in e clubC.
  • clubC:
    - Modul i ri `clubC/src/lib/departments.ts`: Redis cache (`clubc:departments:all`),
      `resolveEffectiveDepartmentLimits`, `isDepartmentHeadForUser` (Opsioni A: rol AD
      `Shef_Departamenti` + `head_user_id`), `fetchHeadedDepartmentIds`,
      `fetchDepartmentHeadOrAdminFallbackIds` (fallback te Admin kur head mungon ose eshte
      jo-aktiv ne AD) dhe `enforceStudentProjectQuota`.
    - Router i ri `clubC/src/routes/departments.ts` (regjistruar ne `server.ts`):
      GET/POST `/api/v1/departments`, GET/PATCH/DELETE `/api/v1/departments/:departmentId`
      (fshirje fizike vetem kur s'ka klube/tema; arkivim kur s'ka active/pending/published;
      409 DEPARTMENT_HAS_ACTIVE_ITEMS perndryshe; verifikim qe head eshte staf aktiv ne AD).
    - `internal-clients.ts`: shtuar `'department'`, `is_department_head` dhe
      `max_projects_per_student` ne `DynamicSettings`/Redis cache; shenuar `@deprecated`
      te `fetchDeptHeadOrAdminFallbackIds` (0 thirrje aktive te mbetura).
    - `student-policy.ts`: kontroll kumulativ (total shkolle + kufiri brenda departamentit,
      409 `MAX_DEPT_CLUBS_REACHED`).
    - `clubs.ts`, `content.ts`, `reports.ts`, `purchase-orders.ts`, `projects.ts`,
      `catalog.ts`, `project-manual.ts`, `uploads.ts`, `internal.ts`:
      * `POST /clubs` & `POST /catalog-topics` kerkojne `department_id` aktiv;
        `rollover` trashegon `department_id`; `PATCH /clubs/:id` dhe `PATCH /catalog-topics/:id`
        lejojne ndryshimin e `department_id` vetem per Admin (me invalidim Redis).
      * Te 8 rrjedhat e njoftimeve dhe te 6 radhet e miratimit (+ `uploads.ts`,
        `my-permissions`, `G3/Alfa`, `purchase_order.{order,confirm_delivery}`)
        kufizohen strikt sipas `head_user_id` te departamentit perkates (+ Admin).
      * Match nder-departamental drejtohet te Shefi i departamentit te temes
        (`topic.department_id`), ndersa Shefi i departamentit te klubit merr njoftim CC;
        `GET /catalog-matches` kthen `can_dept_review`.
      * `Shef_Departamenti` krijon/publikon tema katalogu vetem per departamentin e vet.
      * Kuota `max_projects_per_student` zbatohet ne `POST /projects`, `POST /projects/:id/members`
        dhe aplikim/aprovim Match (medium/hard/legendary; leader/member, jo mentor).
      * `internal.ts` kthen `department_id`, `department_name`, `department_code`.
  • Shenim: Ky eshte Hapi D1. Ndryshimet e UI-se (`frontendC`) vijne ne Hapin D2.
- 2027-01-01 (Perditesimi #44 - Hapi D2: frontendC UI per Departamentet & Kufijte Dinamike):
  • Qellimi: Lidhja e plote e kontratave te reja `club.departments`, kufijve dinamike
    (`max_clubs_per_student`, `max_projects_per_student`, `default_team_min/max`) dhe
    izolimit te miratimeve/Match-eve ne nderfaqen e `frontendC` (komente ne shqip).
  • frontendC/src/lib/types.ts & format.ts:
    - Shtuar `DepartmentEffectiveLimits`, `DepartmentItem`, `DepartmentsListResponse`.
    - Zgjeruar `ClubItem` (`department_id`, `department_name`, `department_code`, `department_limits?`),
      `ActiveClubSummary`, `MaterialItem`, `ClubReportItem`, `PurchaseOrder`,
      `CatalogTopic`, `CatalogMatch` (`topic_department_*`, `club_department_*`, `can_dept_review?`),
      `ProjectItem`, `ClubReportRow`, `AcademicYearReportResponse.report.clubs[]`,
      dhe `ClubPermissionsMap` me `'department.manage'`.
    - Shtuar `DEPARTMENT_STATUS_LABEL/CLASS` dhe `SYSTEM_SETTING_FALLBACK_NOTE`
      (per `max_projects_per_student`, `max_clubs_per_student`, `default_project_team_min/max`).
  • frontendC/src/components/departments-tab.tsx (i ri) & admin/page.tsx:
    - Tab-i i ri "Departamentet" (i dukshem per Admin dhe rolet mbikqyrese; CRUD vetem per Admin):
      tabela me statusin e `head_user_id` (paralajmerim kur mungon ose s'ka rolin AD
      `Shef_Departamenti` -> fallback te Admin), kufijte efektive (dept vs global),
      numrin e klubeve/temave, formular krijimi/editimi me kerkim stafi ne `/auth/users/search`
      (prioritizon `Shef_Departamenti`), placeholder fallback globale dhe buton Fshi/Arkivo.
    - Tab-i "Cilësimet": badge "Fallback global" dhe pershkrim i qarte per `max_projects_per_student`.
    - Tab-i "Raportet": shfaq `department_name` nen emrin e klubit.
  • frontendC/src/app/(dashboard)/clubs/page.tsx & clubs/[clubId]/page.tsx:
    - `clubs/page.tsx`: perzgjedhje e detyrueshme `department_id` ne krijim, filter dropdown
      sipas departamentit dhe badge departamenti ne cdo karte klubi.
    - `clubs/[clubId]/page.tsx`: badge departamenti, rresht permbledhes me kufijte efektive,
      selector `department_id` vetem per Admin ne editim dhe kalimi i `departmentLimits` /
      `departmentName` te `<ClubProjectsTab />`.
  • frontendC/src/app/(dashboard)/catalog/page.tsx & dashboard/page.tsx:
    - `catalog/page.tsx`: perzgjedhje e detyrueshme `department_id` ne krijim/propozim teme
      (per `Shef_Departamenti` kufizohet vetem te departamentet ku eshte `head_user_id`),
      filter sipas departamentit, badge departamenti ne tema dhe Match-e (me indikator CC
      nder-departamental) dhe respektim i `can_dept_review` per butonat Aprovo/Refuzo Match.
    - `dashboard/page.tsx`: badge departamenti ne te 7 radhet e miratimit (Klube, Materiale,
      Projekte, Raporte, Flete-Porosi, Tema katalogu dhe Match-e).
  • frontendC/src/app/(dashboard)/projects/page.tsx, club-tabs/projects-tab.tsx &
    components/student-policies-tab.tsx:
    - `projects/page.tsx` & `projects-tab.tsx`: perdorin kufijte efektive te departamentit
      (`default_team_min`–`default_team_max` parazgjedhje brenda 1–6 per Medium/Hard; 1–6 per
      Legendary) dhe shfaqin shenim informues per `max_projects_per_student`.
    - `student-policies-tab.tsx`: shfaq shenim shpjegues qe `max_clubs_override` zbatohet
      kumulativisht krahas kufirit te secilit departament.
  • Gatishmeria: Perditesimi #43/#44 (Hapi D1 + Hapi D2) eshte kompletuar. Pas deploy-it
    ekzekutoni migracionin 014 ne CT 144 (dbC), invalidoni cache-in RBAC ne CT 143 (routeC),
    beni `nginx -t`/reload ne CT 147 (gatewayC) dhe build/restart ne CT 143, CT 129, CT 145 dhe CT 128.
- 2027-01-01 (Perditesimi #45: Paketa Fillestare Idempotente Didaktike & Testi Baze Easy):
  • Qellimi: Lehtesimi i venies ne pune te Shtreses 1 ne `/materials` nga Admin,
    Shef_Departamenti dhe Zyra_Mesimore pa migracion DB dhe pa rrezik dublikatesh.
  • clubC/src/lib/school-didactics-defaults.ts (i ri):
    - Permban tekstet zyrtare ne shqip te 3 moduleve/materialeve (Easy, published,
      `is_required_for_level_up = TRUE`):
      1) Hyrje ne Klubet e Shkolles "Harry Fultz" (Rregullorja, Perfitimet, Easy -> Legendary).
      2) Metodologjia e Realizimit te Projekteve (SMART, 7 Fazat, G1–G6, Kapitulli 3+n).
      3) Siguria ne Laborator & Etika Akademike (CNC, Printer 3D, Pajisje, Anti-Plagjiatura / AI).
    - Permban Testin e Pergjithshem Orientues (scope='school', Easy, 70%, 3 tentativa,
      30 min cooldown, 15 min kohemates, published) me 5 pyetje (1 pike secila) dhe `explanation`.
  • clubC/src/routes/school-materials.ts:
    - Endpoint i ri `POST /api/v1/school-materials/seed-defaults` (kerkon te dyja lejet
      `school_material.manage` dhe `school_quiz.manage`).
    - Idempotence atomike: `pg_advisory_xact_lock(hashtext('clubc:school_didactics_seed_v1'))`
      + perputhje `LOWER(title) = LOWER($1)`. Anashkalon elementet ekzistuese (perfshire
      ato me `status = 'archived'`, duke respektuar vendimin e stafit). Pyetjet e kuizit
      shtohen vetem kur kuizi krijohet i ri ose kur ekziston aktiv me 0 pyetje & 0 tentativa.
    - Regjistron audit log `school_didactics.defaults_seeded` dhe kthen `{ created, skipped, summary }`.
  • frontendC/src/app/(dashboard)/materials/page.tsx:
    - Shtuar butoni "Ngarko Paketen Fillestare (Easy)" per stafin + banner orientues
      kur Shtresa 1 eshte bosh; rifreskim i menjehershem i `<QuizzesPanel />` permes
      `key={quizzesReloadKey}`.
    - Shtuar badge-i i `club.department_name` krahas `club.category` te kartat e klubeve.
  • Shenim: Zero migracion DB dhe zero ndryshim ne gatewayC (regex-i mbulon `school-materials`).
- 2027-01-01 (Perditesimi #46: Korrigjime TypeScript build `routeC` & `clubC`):
  • `routeC/src/lib/policy-engine.ts`: shtuar `'project_gate'` dhe `'project_commission'`
    te tipi `ResourceType` per perputhje te plote (20/20 vlera) me `routeC/src/routes/rbac.ts`
    dhe `clubC/src/lib/internal-clients.ts`.
  • `clubC/src/routes/departments.ts`:
    - Ne `validateDepartmentHeadUser`: shtuar kontrolli `if (!user)` (401 `UNAUTHORIZED`)
      perpara aksesimit te `user.is_active` / `user.school_role` (rregullon TS18047).
      [Saktësim #46]: Kodi i kthimit u unifikua në `404 HEAD_USER_NOT_FOUND`
      ('Përdoruesi i zgjedhur si Shef Departamenti nuk u gjet.') për përputhje me konvencionin e `clubC`.
    - Ne `GET /api/v1/departments/:departmentId`: tipizuar qarte
      `Promise.resolve(new Map<string, UserSummary>())` per `strictNullChecks`.
  • Audit i shpejte i skedareve te tjere te rinj (`departments.ts`, `school-materials.ts`,
    `school-didactics-defaults.ts`, `clubs.ts`, `policies.ts`, `project-manual.ts`, `projects.ts`):
    zero raste te tjera te pamrojtura `fetchUserByIdStrict` ose mospërputhje `ResourceType`.

--------------------------------------------------------------------------------
7. KËRKESAT FUNKSIONALE TË KONFIRMUARA (2026-12-29)
--------------------------------------------------------------------------------
7.1 Rolet dhe Active Directory
- Rolet: Admin, Drejtoria (lexim/raporte), Mesues, Koordinator_Klubi (nxenes me
  leje te shtuara ne klubin perkates), Nxenes.
- AD (CT 142 authC): autentikim + percaktim i rolit baze te shkolles (grupet
  Mesuesit, Nxenesit, IT_Admins, [Drejtoria - TBD] dhe OU e klasave).
- DB (dbC / routeC): rolet dhe lejet specifike brenda klubeve.
- Protokolli AD: LDAPS (636) si kryesor, me fallback ne LDAP (389) via .env.

7.2 Klubet dhe Regjistrimi
- Modalitetet (te konfigurueshme per klub): veteregjistrim i lire (open) dhe me
  miratim (approval); plus shtim manual nga mesuesi/admini.
- Kufizime: max_members per klub (opsionale), max_clubs_per_student global (p.sh.
  2-3 klube njekohesisht ne vitin shkollor aktiv).
- Viti shkollor (academic_year, p.sh. 2026-2027): ne fund te vitit klubet
  arkivohen (read-only) pa fshire historikun.

7.3 Projektet dhe Versionimi
- Lloji: individuale ose ne grup (ekipe 2-5 nxenes te te njejtit klub).
- Formate te lejuara: PDF, DOCX, PPTX, ZIP, imazhe/video te shkurtra, plus
  linqe te jashtme (GitHub, Figma, Google Drive, YouTube).
- Kufiri standard i ngarkimit: 100 MB per skedar (i konfigurueshem).
- Versionimi: cdo dorezim (submission) ruan versionin (v1, v2, ...) me
  storageC (MinIO Versioning) dhe historik te plote.
- Statuset: Draft -> Submitted -> Needs_Revision -> Approved / Evaluated.
- Vleresimi: feedback tekstual + pike dhe/ose nivel (rubrike fleksibel).

7.4 Materialet Mesimore dhe Dukshmeria
- Ngarkuesit: Mesuesi i klubit dhe Koordinator_Klubi (me leje te dhene nga
  mesuesi).
- Organizimi: Module / Tema (p.sh. "Java 1: Hyrje ne Robotike").
- Dukshmeria: Club_Only, School_Public, Draft/Scheduled (me publish_at).

--------------------------------------------------------------------------------
8. ARKITEKTURA E RRJEDHAVE TË TË DHËNAVE (Përmbledhje)
--------------------------------------------------------------------------------
- Hyrja e vetme (gatewayC CT 147): terminim TLS, rate-limiting, proxy per
  frontendC, backendC/API, authC dhe endpoint-in publik te storageC (MinIO) per
  Presigned URLs (client-i nuk flet kurre direkt me IP-te 192.168.200.x).
- Autentikimi (authC CT 142): AD (LDAPS 636 / LDAP 389) -> upsert profili me
  ad_object_guid -> JWT Access Token afatshkurter (RS256/EdDSA, JWKS) +
  Refresh Token i hash-uar ne dbC (schema auth) dhe cookie HttpOnly + revokim
  ne Redis (queueC).
- Autorizimi RBAC (routeC CT 143): Policy Decision Point (PDP) qe vlereson
  rolin global AD, rolin ne klub, lejet e deleguara te koordinatorit,
  statusin archived (read-only) dhe visibility. Vendimet keshohen shkurt ne
  Redis dhe invalidohen ne ndryshime rolesh/anetaresimesh.
- Regjistrimi ne klube (clubC CT 145): validim ne transaksion DB me lock ne
  rreshtin e klubit (parandalim over-enrollment), kontroll i limitit global per
  vitin aktiv, event ne queueC per njoftime dhe invalidim cache RBAC.
- Ngarkim/Shkarkim skedaresh (Presigned 2-phase):
  1) clubC kontrollon RBAC/madhesine/tipin, krijon rekord pending, gjeneron
     Presigned PUT URL me hostin publik te gatewayC.
  2) Klienti ngarkon direkt ne MinIO permes gatewayC (pa ngarkuar backend RAM).
  3) Klienti therret complete -> clubC verifikon me HeadObject, merr VersionId
     te MinIO-s, aktivizon rekordin dhe dergon job ne queueC (thumbnail/scan/
     njoftim).
  4) Shkarkimet kthejne Presigned GET URL afatshkurter te lidhur me VersionId.
- Publikim i planifikuar & punet ne sfond (queueC CT 148): Redis mban detyrat
  e planifikuara (publish_at), njoftimet, pastrimin e upload-eve pending te
  skaduara dhe arkivimin vjetor.
- Backup (backupC CT 149): pg_dump/WAL nga dbC (192.168.200.44), mc mirror /
  replikim me versione nga storageC (192.168.200.46) dhe backup i enkriptuar i
  konfigurimeve (.env, celesat JWT, certifikatat).

--------------------------------------------------------------------------------
9. SKEMA LOGJIKE E DATABAZËS (dbC CT 144 - PostgreSQL 16)
--------------------------------------------------------------------------------
Parim: 1 instance PostgreSQL me 4 skema te izoluara dhe perdorues DB te ndare;
lidhjet nder-skema behen me UUID logjik (pa FK fizike nder-skema) per te
ruajtur izolimin e sherbimeve.

- Skema "auth" (pronesi: authC):
  users, ad_group_mappings, user_ad_groups, refresh_sessions, auth_audit_logs
- Skema "route" (pronesi: routeC):
  roles, permissions, role_permissions, club_role_assignments,
  user_club_permission_overrides, policy_audit_logs
- Skema "club" (pronesi: clubC):
  academic_years, clubs, club_members, enrollment_requests, modules,
  materials, projects, project_members, project_submissions, project_links,
  stored_files, evaluations
- Skema "core" (pronesi: backendC / platforma):
  system_settings, notifications, background_jobs_log, global_audit_logs,
  backup_runs

(Fushat e plota dhe mardheniet ER do te rafinohen para krijimit te migracioneve
ne fazen e zhvillimit; asnje kod SQL nuk eshte shkruar ende.)
[Perditesuar 2026-12-29]: Migracionet dhe seed data SQL u implementuan ne
dbC/migrations/ dhe dbC/seeds/ gjate Fazes 1B.
[Sinkronizuar 2026-12-31 — Përditësimi #40 (Tabelat & migracionet 008–012)]:
- Skema "club" (shtesat nga 008-012):
  student_club_policies (008), club_equipment, club_reports,
  school_didactic_modules, school_didactic_materials,
  student_school_material_progress, student_club_material_progress (009),
  quizzes, quiz_questions, quiz_options, quiz_attempts, quiz_attempt_answers,
  student_club_levels, level_promotion_requests, level_promotion_logs (010),
  purchase_orders (+ purchase_order_code_seq), purchase_order_items,
  equipment_reservations, project_catalog_topics (+ catalog_topic_code_seq),
  project_catalog_matches (011).
- Migracioni 012: shton 'equipment.reservation_return', zgjeron mapimet e
  'catalog.publish'/'catalog.propose' per Mesues_Primar/Mesues_Mentor dhe
  perfshin 'ordered' te indeksi club.idx_club_po_pending_dept.
- Migracioni 013 (Blloku 3 — Manuali Zyrtar i Projekteve):
  club.projects (professional_field, current_phase, commission_final_*),
  project_gates, project_certification_forms, project_individual_chapters,
  project_weekly_logs, project_commission_members, project_commission_scores;
  kategorite core.notifications: 'project_gate', 'commission_evaluation'.
- Migracioni 014 (Perditesimi #43 — Departamentet & Kufijte Dinamike):
  club.departments (head_user_id, max_clubs_per_student, max_projects_per_student,
  default_team_min/max, is_active, archived_at), department_id NOT NULL ne club.clubs
  dhe club.project_catalog_topics; seed i 5 departamenteve kanonike; fallback global
  max_projects_per_student=2 ne core.system_settings; leja RBAC 'department.manage'
  vetem per Admin; zgjerim chk_club_project_team_bounds ne 1..6 per group medium/hard.

--------------------------------------------------------------------------------
10. MATRICA E PORTAVE, RRJETIT DOCKER DHE FIREWALL (PROXMOX LXC)
--------------------------------------------------------------------------------
Parim: Ekzekutim 100% Docker/Docker Compose (ADR-013). Vetem gatewayC (.47)
ekspozohet ne rrjetin e shkolles; kontrollet e aksesit nder-CT zbatohen ne
Proxmox Firewall (pasi Docker/iptables anashkalon UFW ne Linux).

| CT  | Sherbimi   | IP             | Portat Docker | Roli / Trafiku                    | Allowlist (Inbound)                                   |
|-----|------------|----------------|---------------|-----------------------------------|-------------------------------------------------------|
| 147 | gatewayC   | 192.168.200.47 | 80, 443/tcp   | Hyrja e vetme (HTTP->HTTPS/TLS)   | Rrjeti i shkolles (klientet/shfletuesit)              |
| 128 | frontendC  | 192.168.200.40 | 3000/tcp      | Next.js UI                        | Vetem gatewayC (.47)                                  |
| 129 | backendC   | 192.168.200.41 | 4000/tcp      | Core API / Settings / Reports     | gatewayC (.47), clubC (.45), backupC (.49 callback)   |
| 142 | authC      | 192.168.200.42 | 4001/tcp      | Auth API + /.well-known/jwks.json | gatewayC (.47), backendC (.41), clubC (.45), routeC (.43) |
| 143 | routeC     | 192.168.200.43 | 4002/tcp      | Policy & RBAC PDP (vetem internal)| Vetem backendC (.41), clubC (.45)                     |
| 145 | clubC      | 192.168.200.45 | 4003/tcp      | Klube/Materiale/Projekte/Uploads  | gatewayC (.47), backendC (.41)                        |
| 144 | dbC        | 192.168.200.44 | 5432/tcp      | PostgreSQL 16 (4 skema)           | authC (.42), routeC (.43), clubC (.45), backendC (.41), backupC (.49) |
| 146 | storageC   | 192.168.200.46 | 9000, 9001/tcp| S3 API (9000) / Console (9001)    | 9000: gatewayC (.47), clubC (.45), backupC (.49); 9001: vetem Admin IP |
| 148 | queueC     | 192.168.200.48 | 6379/tcp      | Redis 7 (AOF + requirepass/ACL)   | authC (.42), routeC (.43), clubC (.45), backendC (.41) |
| 149 | backupC    | 192.168.200.49 | Asnje inbound | Outbound-only (cron+pg_dump+mc)   | Inbound: asnje (vetem SSH admin). Outbound: .44:5432, .46:9000, .41:4000 |

- Outbound nga authC (.42): LDAPS 636/tcp (primary) ose LDAP 389/tcp (fallback
  via .env) drejt serverit AD te shkolles.
- Rutimi ne gatewayC (Nginx):
  - /                       -> frontendC:3000
  - /api/v1/auth/*          -> authC:4001
  - /api/v1/core/*          -> backendC:4000
  - /api/v1/{academic-years,clubs,modules,materials,projects,submissions,uploads,files}/* -> clubC:4003
  - /internal/*             -> BLLOKUAR (403/404) ne gatewayC
  - storage.<domain>        -> storageC:9000 (virtual host i dedikuar per te
    ruajtur Host header / S3 SigV4; proxy_buffering off, client_max_body_size 110m)
- Health checks: /healthz dhe /readyz ekspozohen vetem ne rrjetin e brendshem.

[Sinkronizuar 2026-12-30 — Përditësimi #37A]:
- Modaliteti aktual i aksesit me IP (Pa DNS): https://192.168.200.47 (443/tcp)
  dhe Storage S3 TLS proxy: https://192.168.200.47:9000 (9000/tcp -> .46:9000).
- Regex aktiv ne gatewayC/nginx/conf.d/klubet.conf per clubC (:4003):
  /api/v1/(academic-years|clubs|modules|materials|school-materials|quizzes|
  level-requests|projects|submissions|uploads|files|student-policies|
  purchase-orders|equipment-reservations|catalog-topics|catalog-matches)(/|$)
- Domenet e brendshme te konfirmuara (per kur aktivizohet DNS):
  klubet.harryfultz.local dhe storage.klubet.harryfultz.local (AD: harryfultz.local).
[Sinkronizuar 2026-12-31 — Përditësimi #40]:
- Korrigjim ne tabelen e CT 147 (gatewayC): portat aktive inbound Docker jane
  80, 443 dhe 9000/tcp (porta 9000 eshte TLS S3 proxy -> storageC 192.168.200.46:9000
  per Presigned URLs pa DNS klienti).
- Shtesa API ne regex-in e clubC ne klubet.conf: prefikset
  purchase-orders|equipment-reservations|catalog-topics|catalog-matches jane
  shtuar ne Perditesimin #38 (2026-12-31), jo ne #37A (2026-12-30).
- ENABLE_SWAGGER=false eshte parazgjedhja e prodhimit ne authC, routeC,
  backendC dhe clubC (.env.example).
[Sinkronizuar 2027-01-01 — Përditësimi #43]:
- Regex-i aktiv i clubC ne gatewayC/nginx/conf.d/klubet.conf perfshin tani edhe
  prefiksin `departments` (/api/v1/departments*).

--------------------------------------------------------------------------------
11. STRUKTURA E JWT PAYLOAD DHE MENAXHIMI I SESIONEVE
--------------------------------------------------------------------------------
- Algoritmi: EdDSA (Ed25519) ose RS256 (celes privat vetem ne authC; celesi
  publik ne /.well-known/jwks.json me "kid" per rotacion).
- Access Token: TTL 15 min, HttpOnly + Secure + SameSite=Lax cookie (ose Bearer
  ne thirrje nder-sherbime); nuk mban anetaresimet e klubeve per te shmangur
  leje te vjetruara dhe zmadhim te header-eve.
- Refresh Token: string random opake (SHA-256 hash ne auth.refresh_sessions),
  TTL 7-14 dite, rotacion ne cdo refresh + zbulim ripërdorimi.
- Fushat (claims) te Access JWT:
  iss ("https://<domain>/auth"), aud ("school-clubs-platform"),
  sub (UUID auth.users.id), jti (UUID per revokim ne Redis),
  sid (UUID auth.refresh_sessions.id), iat, nbf, exp,
  username (sAMAccountName), name, email,
  school_role (Admin | Drejtoria | Mesues | Nxenes),
  ad_ou (p.sh. Klasa-11A ose null), ver (versioni i skemes/rolit).

[Sinkronizuar 2026-12-30 — Përditësimi #37A]:
- Rolet globale zyrtare (6): Admin | Drejtoria | Zyra_Mesimore |
  Shef_Departamenti | Mesues | Nxenes (migracioni 007).
- Prioriteti AD: IT_Admins (6) > Drejtoria (5) > Zyra_Mesimore (4) >
  Shefa_Departamenti (3) > Mesuesit (2) > Nxenesit (1).
- Multi-Group Role Switch: auth.refresh_sessions.active_role (migracioni 006)
  ruan rolin aktiv vetem per sesionin aktual; JWT claim school_role pasqyron
  rolin aktiv te sesionit.
- Sinkronizim AD: periodik cdo AD_SYNC_INTERVAL_SECONDS (300s) + stale check
  gjate /refresh + manual /api/v1/auth/sync-ad.

--------------------------------------------------------------------------------
12. MATRICA RBAC (ROLET GLOBALE + TE KLUBIT + ARCHIVED GUARD)
--------------------------------------------------------------------------------
Rolet: Admin, Drejtoria, Mesues (pronar i klubit vs mesues tjeter),
Koordinator_Klubi (nxenes me role te deleguara), Nxenes (anetar vs jo-anetar).
Rregull absolut: Ne klubet me status "archived", cdo veprim shkrimi/ngarkimi/
regjistrimi/dorezimi/vleresimi BLOKOHET (409 CLUB_ARCHIVED).

- Konfigurime sistemi / AD mappings / Backup status / Audit global:
  Admin (R/W), Drejtoria (Audit/Reports R), te tjeret (-).
- Vite shkollore (krijim/aktivizim/arkivim): Admin (R/W), te tjeret (R).
- Raporte globale te shkolles: Admin (R), Drejtoria (R), te tjeret (-).
- Krijim klubi: Admin, Mesues. Modifikim/Arkivim klubi: Admin, Mesues i klubit.
- Shikim klubi/materialesh/projektesh:
  - School_Public: te gjithe rolet e autentikuara.
  - Club_Only: Admin, Drejtoria (R), Mesues i klubit, Koordinator, Anetar.
  - Draft/Scheduled: Admin, Mesues i klubit, Koordinator (nese ka leje).
- Regjistrim / Miratim kerkesash / Shtim manual / Caktim Koordinatori:
  - Join/request: Nxenes (kur klubi eshte aktiv & nen limite).
  - Approve/reject/manual add/remove: Admin, Mesues i klubit.
  - Promote Koordinator + override leje: Admin, Mesues i klubit.
- Ngarkim/modifikim materialesh: Admin, Mesues i klubit, Koordinator_Klubi
  (vetem nese ka user_club_permission_overrides = allow per material.upload /
  material.publish).
- Projekte & dorezime (Draft/Submit/Files/Links):
  - Anetar/Koordinator: per projektet e veta/ekipit te vet.
  - Mesues i klubit & Admin: shikim te gjithave + vleresim (evaluate /
    needs_revision / approve). Drejtoria: lexim/raporte.

[Sinkronizuar 2026-12-30 — Përditësimi #37A]:
- 10 rolet zyrtare: 6 globale (Admin, Drejtoria, Zyra_Mesimore,
  Shef_Departamenti, Mesues, Nxenes) + 4 te klubit/projektit (Mesues_Primar,
  Mesues_Mentor, Koordinator_Klubi, Leader_Projekti).
- Lejet e shtuara (007-010, te gjitha is_delegable=FALSE):
  club.approve, material.approve, project.dept_approve, project.evaluate_final,
  student.policy_manage, equipment.manage, equipment.update_status,
  club_report.{draft,submit,review}, club.rollover, school_material.manage,
  material_progress.read_all, school_quiz.manage, club_quiz.{manage,draft},
  level.{promote,read_all}.
- Perjashtimet e Archived Guard: resource_type='report', action='club.rollover'
  dhe action='project.dept_approve' (Shef_Departamenti/Admin mbyllin miratimin
  departamental te projekteve Hard/Legendary edhe pas arkivimit).
- Rregulla strikte: PATCH/DELETE projekti, Submit, menaxhim ekipi & fshirje
  draft-i lejohen vetem per Leader_Projekti, Mesues_Primar ose Admin.
  Mesues_Mentor kufizohet te needs_revision + feedback_text.
[Sinkronizuar 2026-12-31 — Përditësimi #40 (Lejet 011–012 & Separation of Duties)]:
- 12 lejet shtese te Bllokut 2 & #40 (te gjitha is_delegable=FALSE):
  purchase_order.{create,verify,dept_approve,order,confirm_delivery},
  equipment.{reserve,reservation_review,reservation_return},
  catalog.{publish,propose,match_apply,match_approve}.
  ('equipment.reservation_return' u shtua ne 012 per Admin, Mesues_Primar,
  Mesues_Mentor; 'catalog.publish'/'catalog.propose' u mapuan edhe te
  Mesues_Primar dhe Mesues_Mentor ne 012.)
- Perjashtimet shtese te Archived Guard (pervec report, club.rollover dhe
  project.dept_approve): 'purchase_order.order', 'purchase_order.confirm_delivery'
  dhe 'equipment.reservation_return' (me club_status real, pa falsifikim).
- Separation of Duties: vetë-miratimi (actor === creator/requester/verifikues/
  vleresues final/mentor konfirmues) bllokohet me 403 SELF_APPROVAL_FORBIDDEN
  per Shef_Departamenti dhe Mesues_Primar (perjashtim vetem per Admin) ne:
  klube, materiale school_public, raporte, projekte (dept-review), Flete-Porosi
  (verify/dept-review), tema katalogu (review) dhe Match (dept-review).
[Sinkronizuar 2026-12-31 — Përditësimi #41 (Blloku 3 / Manuali Zyrtar G1–G6 & Komisioni)]:
- 3 lejet e reja (013, te gjitha is_delegable=FALSE):
  project.gate_review, project.commission_manage, project.commission_evaluate.
- Perjashtim shtese i Archived Guard: 'project.commission_evaluate' (Komisioni
  Vleresues mund te vendose notat A+B dhe Kryetari te mbylle procesverbalin edhe
  kur klubi eshte arkivuar ne fund te vitit shkollor).
- Matrixa e miratimit te portave & formularëve (vetem Hard/Legendary; strikt sekuenciale):
  G1/G2/G4/G5 (dhe Beta) -> Mesues_Mentor / Mesues_Primar / Admin;
  G3 (dhe Alfa)          -> Mesues_Primar / Shef_Departamenti / Admin;
  G6 (dhe Release)       -> Mesues_Primar / Admin.
  Separation of Duties zbatohet edhe te miratimi i portave Gate (submitter != reviewer).
[Sinkronizuar 2027-01-01 — Përditësimi #43 (Skopi i Departamentit & department.manage)]:
- Leja e re (014, is_delegable=FALSE): `department.manage` (vetem Admin).
- Per `Shef_Departamenti` (Opsioni A, rol AD + `club.departments.head_user_id`),
  Shtresa 1 dhe leximi global mbeten globale; miratimet, radhet dhe veprimet e
  buxhetit/G3/katalogut/porosive (`purchase_order.order`, `confirm_delivery`)
  autorizohen strikt per departamentet qe ai drejton (me fallback te Admin kur
  `head_user_id IS NULL` ose i caktivizuar ne AD). match-i nder-departamental
  autorizohet nga Shefi i departamentit te temes (`topic.department_id`).

--------------------------------------------------------------------------------
13. PËRMBLEDHJA E KONTRATAVE API (/api/v1/* DHE /internal/*)
--------------------------------------------------------------------------------
Konvencione: JSON UTF-8, ISO-8601 UTC timestamps, UUID IDs, paginim
(page/limit ose cursor), envelope standard gabimi (code, message, details,
trace_id).

- authC (CT 142):
  POST /api/v1/auth/login | /refresh | /logout | /logout-all
  GET  /api/v1/auth/me | /sessions | /ad-mappings
  DELETE /api/v1/auth/sessions/:sessionId
  PUT  /api/v1/auth/ad-mappings (Admin)
  [Internal] GET /.well-known/jwks.json | GET /internal/users/batch?ids=...

- backendC (CT 129):
  GET/PATCH /api/v1/core/settings(/:key)
  GET  /api/v1/core/notifications | PATCH /:id/read | POST /read-all
  GET  /api/v1/core/reports/{overview,clubs,academic-years/:yearId}
  GET  /api/v1/core/audit-logs | GET /api/v1/core/backups
  [Internal] POST /internal/notifications/dispatch (in_app + SMTP opsional)
  [Internal] POST /internal/audit-logs
  [Internal] POST /internal/backups/report (nga backupC)

- clubC (CT 145):
  GET/POST /api/v1/academic-years | POST /:id/{activate,archive}
  GET/POST /api/v1/clubs | GET/PATCH /api/v1/clubs/:clubId | POST /:clubId/archive
  POST /api/v1/clubs/:clubId/join
  GET/POST /api/v1/clubs/:clubId/members | DELETE /:userId | PATCH /:userId/role
  GET /api/v1/clubs/:clubId/enrollment-requests | POST /:reqId/review
  GET/POST /api/v1/clubs/:clubId/modules | PATCH/DELETE /api/v1/modules/:moduleId
  GET/POST /api/v1/clubs/:clubId/materials | GET/PATCH/DELETE /api/v1/materials/:materialId
  GET /api/v1/materials/:materialId/download (Presigned GET)
  GET/POST /api/v1/clubs/:clubId/projects | GET/PATCH /api/v1/projects/:projectId
  POST/DELETE /api/v1/projects/:projectId/members(/:userId)
  POST/DELETE /api/v1/projects/:projectId/links(/:linkId)
  GET/POST /api/v1/projects/:projectId/submissions
  GET /api/v1/submissions/:submissionId | POST /:submissionId/submit
  POST /api/v1/submissions/:submissionId/evaluations
  POST /api/v1/uploads/initiate | POST /api/v1/uploads/:fileId/complete
  GET /api/v1/files/:fileId/versions | GET /api/v1/files/:fileId/download?versionId=...
  [Internal] GET /internal/users/:userId/active-clubs
  [Internal] GET /internal/stats/{overview,clubs,academic-years/:yearId}

- routeC (CT 143 - VETEM /internal/*, kurre publik):
  POST /internal/rbac/check | /internal/rbac/batch-check
  GET  /internal/rbac/clubs/:clubId/assignments
  PUT/DELETE /internal/rbac/clubs/:clubId/assignments/:userId
  POST /internal/rbac/cache/invalidate

[Sinkronizuar 2026-12-30 — Përditësimi #37A (Endpoint-et shtese #21-#37A)]:
- authC (CT 142):
  POST /api/v1/auth/switch-role | /api/v1/auth/sync-ad
  GET  /api/v1/auth/users/search?q=...
  [Internal] GET /internal/users/by-username | /internal/users/by-roles
- backendC (CT 129):
  DELETE /api/v1/core/notifications/:id | /api/v1/core/notifications?read_only=true
  [Internal] GET /internal/settings | POST /internal/jobs/log
- clubC (CT 145):
  PATCH/DELETE /api/v1/academic-years/:id
  DELETE /api/v1/clubs/:clubId | POST /:clubId/{submit-for-approval,review,rollover}
  GET    /api/v1/clubs/:clubId/my-permissions | /clubs/pending-reports
  GET/POST/PATCH/DELETE /api/v1/clubs/:clubId/equipment(/:equipmentId)
  GET/POST/PATCH/DELETE /api/v1/clubs/:clubId/reports(/:reportId) | POST .../{submit,review}
  GET/POST/PATCH/DELETE /api/v1/school-materials(/modules)(/:id) | GET /:id/download | POST /:id/{open,complete} | GET /progress/summary | POST /seed-defaults
  GET    /api/v1/materials/pending-approval | POST /materials/:materialId/{review,open,complete} | GET /clubs/:clubId/materials/progress
  GET/POST/PATCH/DELETE /api/v1/quizzes(/:quizId) | POST/PATCH/DELETE /quizzes/:quizId/questions(/:questionId)
  POST   /api/v1/quizzes/:quizId/attempts/start | POST .../attempts/:attemptId/submit | GET .../{my-attempts,attempts}
  GET    /api/v1/clubs/:clubId/{my-level,levels,level-requests} | POST .../level-requests | POST .../level-requests/:requestId/review
  POST   /api/v1/level-requests/:requestId/cancel | POST /clubs/:clubId/members/:userId/promote-level
  GET/PUT /api/v1/student-policies(/:userId)
  GET    /api/v1/projects/{showcase,pending-dept-approval} | GET /clubs/:clubId/continuation-candidates
  DELETE /api/v1/projects/:projectId | PATCH /projects/:projectId/members/:userId | PATCH /projects/:projectId/links/:linkId
  POST/DELETE /api/v1/projects/:projectId/mentors(/:userId) | POST /projects/:projectId/dept-review
  PATCH/DELETE /api/v1/submissions/:submissionId | DELETE /api/v1/files/:fileId
  [Internal] GET /internal/users/:userId/search-privilege

[Sinkronizuar 2026-12-31 — Përditësimi #38 (Blloku 2 / Hapi B1)]:
- clubC (CT 145):
  GET  /api/v1/purchase-orders/pending-review
  GET/POST /api/v1/clubs/:clubId/purchase-orders | GET/PATCH/DELETE /api/v1/purchase-orders/:orderId
  POST/PATCH/DELETE /api/v1/purchase-orders/:orderId/items(/:itemId)
  POST /api/v1/purchase-orders/:orderId/{submit,verify,dept-review,procurement,cancel}
  GET  /api/v1/clubs/:clubId/equipment/:equipmentId/availability?from=...&to=...
  GET/POST /api/v1/clubs/:clubId/equipment-reservations | PATCH /api/v1/equipment-reservations/:reservationId
  POST /api/v1/equipment-reservations/:reservationId/{cancel,review,checkout,return}
  GET/POST /api/v1/catalog-topics | GET/PATCH/DELETE /api/v1/catalog-topics/:topicId | POST .../:topicId/review
  GET  /api/v1/catalog-matches | POST /api/v1/catalog-topics/:topicId/matches
  POST /api/v1/catalog-matches/:matchId/{mentor-review,dept-review,cancel}

[Sinkronizuar 2026-12-31 — Përditësimi #41 (Blloku 3 / Hapi C1 — Manuali Zyrtar)]:
- clubC (CT 145):
  GET  /api/v1/projects/:projectId/gates
  POST /api/v1/projects/:projectId/gates/:gateCode/{submit,review}
  GET  /api/v1/projects/:projectId/certifications
  PUT  /api/v1/projects/:projectId/certifications/:formType
  GET  /api/v1/projects/:projectId/chapters | PUT .../chapters/me | POST .../chapters/me/submit
  POST /api/v1/projects/:projectId/chapters/:userId/review
  GET  /api/v1/projects/:projectId/weekly-logs | PUT .../weekly-logs/:weekNumber
  POST /api/v1/projects/:projectId/weekly-logs/:logId/verify
  GET  /api/v1/projects/:projectId/commission | PUT .../commission/members
  PUT  /api/v1/projects/:projectId/commission/scores/project
  PUT  /api/v1/projects/:projectId/commission/scores/individual/:studentUserId
  POST /api/v1/projects/:projectId/commission/finalize
  GET  /api/v1/projects/:projectId/official-dossier
- Departamentet & Kufijte Dinamike (Perditesimi #43 / 014):
  GET  /api/v1/departments (?include_archived=true per Admin)
  GET  /api/v1/departments/:departmentId
  POST /api/v1/departments (Admin / department.manage)
  PATCH /api/v1/departments/:departmentId (Admin / department.manage)
  DELETE /api/v1/departments/:departmentId (Admin: fshirje ose arkivim)

--------------------------------------------------------------------------------
14. UDHËZUES DEPLOYMENT & VERIFIKIM NË PROXMOX LXC (PAS FAZËS 2E)
--------------------------------------------------------------------------------
Rradha e rekomanduar e ngritjes dhe testimit ne subnetin 192.168.200.0/24:
1. Parakushtet:
   - Sinkronizim NTP mes AD-se dhe CT-ve 192.168.200.40 - 192.168.200.49.
   - DNS i brendshem: klubet.shkolla.local -> .47 dhe
     storage.klubet.shkolla.local -> .47.
   - Proxmox Firewall: zbato allowlist-in e Seksionit 10 (pasi Docker
     anashkalon UFW).
2. Sherbimet e Infrastruktures (repo-t individuale ne rrenje — riorganizuar 2026-12-29):
   - CT 144 (dbC/): kopjo .env.example -> .env, docker compose up -d,
     dhe ekzekuto dbC/run-migrations.sh (4 skemat + seed data).
   - CT 146 (storageC/): kopjo .env.example -> .env, fikso tag release MinIO,
     docker compose up -d.
   - CT 148 (queueC/): kopjo .env.example -> .env, docker compose up -d.
   - CT 147 (gatewayC/): vendos certifikatat TLS ne certs/ (ose
     scripts/generate-dev-cert.sh), testo "nginx -t", docker compose up -d.
3. Sherbimet Aplikative (secili me npm/Docker build check):
   - CT 142 (authC): gjenero celesat me scripts/generate-keys.sh ed25519,
     ploteso .env (AD LDAPS/LDAP, DB, Redis DB 2), docker compose up -d --build.
   - CT 143 (routeC): ploteso .env (DB, Redis DB 1), docker compose up -d --build.
   - CT 129 (backendC): ploteso .env (DB, Redis DB 0 & 2, ADMIN_ALERT_USER_IDS,
     SMTP_ENABLED=false), docker compose up -d --build.
   - CT 145 (clubC): ploteso .env (DB, Redis DB 0 & 2, S3 keys),
     docker compose up -d --build.
   - CT 128 (frontendC): ploteso .env (NEXT_PUBLIC_*), docker compose up -d --build.
4. Backup (backupC/):
   - CT 149 (backupC/): kopjo .env.example -> .env (backup_reader,
     backupc-readonly, BACKUP_ENCRYPTION_KEY, BACKUP_REPORT_ENABLED=true),
     docker compose up -d --build, testo restore-check.sh me
     "docker compose exec backup /usr/local/bin/restore-check.sh".
5. Verifikim E2E:
   - Kontrollo /readyz ne authC, routeC, backendC, clubC.
   - Hyrja AD -> /dashboard -> krijim klubi -> regjistrim nxenesi -> ngarkim
     materiali 2-fazor (Progress Bar -> MinIO) -> dorezim projekti v1/v2 ->
     vleresim mesuesi -> njoftim -> audit log -> backup run.
6. Detyra operacionale te prodhimit:
   - Bej commit/push te 10 repo-ve ne GitHub (dokumentacioni master versionohet
     ne gatewayC/docs/ sipas ADR-018).
   - Konfiguro ruajtje offsite/NAS per backup-et e CT 149 dhe opsionalisht
     MinIO Bucket Replication (mc replicate) per replikim te plote te
     versioneve historike S3.

[Sinkronizuar 2026-12-31 — Përditësimi #40]:
- Domenet e brendshme zyrtare (kur aktivizohet DNS): klubet.harryfultz.local dhe
  storage.klubet.harryfultz.local -> .47 (AD: harryfultz.local). Modaliteti
  aktual pa DNS klienti: https://192.168.200.47 (443/tcp) dhe
  https://192.168.200.47:9000 (9000/tcp TLS S3 proxy).
- Hapi shtese DB & RBAC: ekzekutoni dbC/migrations/012_audit_fixes_and_permissions.sql
  (permes dbC/run-migrations.sh) ne CT 144 dhe invalidoni cache-in RBAC ne routeC
  (POST /internal/rbac/cache/invalidate ose restart CT 143).
- ENABLE_SWAGGER=false eshte parazgjedhje ne prodhim ne authC/routeC/backendC/clubC.
- backupC (CT 149): skriptet backup.sh & restore-check.sh perdorin emra relative
  ne .sha256 qe verifikimi i backup-eve weekly/monthly te mos varet nga daily/.
- Blloku 3 / Hapi C1 (#41): ekzekutoni dbC/migrations/013_official_project_manual_gates_commission.sql
  (permes run-migrations.sh) ne CT 144, invalidoni cache-in RBAC ne routeC (CT 143)
  dhe beni build/restart CT 143 (routeC), CT 129 (backendC) dhe CT 145 (clubC).
- Perditesimi #43 / Hapi D1 (Departamentet): ekzekutoni
  dbC/migrations/014_departments_and_dynamic_limits.sql (permes run-migrations.sh)
  ne CT 144, invalidoni cache-in RBAC ne routeC (CT 143), beni `nginx -t` / reload
  ne CT 147 (gatewayC) dhe build/restart CT 143 (routeC), CT 129 (backendC) dhe
  CT 145 (clubC). Pas deploy-it, caktoni `head_user_id` dhe kufijte per departament
  nga Admin UI (Hapi D2) ose API `/api/v1/departments`.
