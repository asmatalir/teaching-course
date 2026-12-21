# Teaching Course — Project Knowledge (upload this to the Claude Project)

> Upload this ONE file into your Claude Project once. Then, in any new chat in that Project,
> paste the short prompt in the next box and just change the day/topic. No re-uploading.

## ⬇️ PASTE THIS IN EACH NEW CHAT (change only the day/topic)
```
Build the next teaching PDF for our Angular course using the house style in the project
knowledge. TODAY'S DOC: Day 11 — Lifecycle Hooks.
Deliver it as a downloadable PDF. Keep it example-heavy, minimal theory, College domain.
```
After it finishes: **download the PDF to your phone, THEN delete the chat.**
When you start the next one, change "Day 11 — Lifecycle Hooks" to the next item in the plan below.

---

## 1. What this is
I (Asmat) teach a self-paced full-stack course: **SQL → C#/.NET → ASP.NET Core Web API (Dapper +
stored procs) → Git → Angular.** Backend phase is done. We're **mid-Angular**, building a
**College Management** frontend feature-by-feature against the Web API. You generate one teaching
PDF per topic, matching the house style below. Students know Java/C++/SQL, so move fast and draw
**C# parallels** in the Angular phase.

## 2. House style (follow for EVERY doc)
- **Build as an HTML file → render to PDF.** In this environment use weasyprint:
  `python3 -c "from weasyprint import HTML; HTML('x.html').write_pdf('/mnt/user-data/outputs/Name.pdf')"`
  (if missing: `pip install weasyprint --break-system-packages`). Deliver the PDF file.
- **Angular theme = red `#c0392b`** (section headers). Dark code blocks (`#1e1e1e` bg, light text).
- **Example-heavy, minimal theory.** Show code first, explain briefly.
- **No "Day X" labels inside the student-facing content** — use numbered topics/headings.
- **C# PARALLEL callouts** (purple box) — relate each Angular idea to C#.
- **Interview callouts** (purple) — a likely interview question + crisp answer.
- **PROJECT TIE-IN notes** — how the concept wires into the College app feature being built.
- **Flow diagrams / ASCII traces**, numbered STEP badges, a one-screen recap table at the end,
  and **College-domain homework** at the very end.

## 3. The Angular plan (project-driven, College domain)
**Foundations (done):** TypeScript → Intro/Setup → Data Binding & Events → Directives/Pipes/Styling
→ Services & DI → Component Communication (@Input/@Output).
**Feature build (done):** Student List (HttpClient, *ngFor, CORS) → Folder structure → Search & Filter
(debounce) → Pagination (PagedResult) → Student Detail + Routing.

**Remaining — build in THIS order (one PDF each):**
1. **Day 11 — Lifecycle Hooks** ← NEXT. ngOnInit (data load), ngOnChanges (uses @Input), **ngOnDestroy
   + unsubscribe from Observables** (the key payoff — both prerequisites now exist); view/content hooks
   at awareness level; which hooks are used day-to-day (mostly ngOnInit + ngOnDestroy).
2. Day 12 — Add form (**template-driven forms**, validators, POST).
3. Day 13 — Edit form (**reactive forms**, pre-fill, PUT; compare template vs reactive — interview favourite).
4. Day 14 — Delete (confirm dialog, DELETE, refresh).
5. Day 15 — Mark Attendance (shared service, mark whole class, POST to a transaction endpoint).
6. Day 16 — Login & JWT (reactive login form, store JWT, AuthService).
7. Day 17 — HTTP interceptor + route guards (CanActivate) + role UI (Admin/Faculty/Student).

> After you finish a doc, the "next" is simply the following line here. If this file hasn't been
> updated, assume the lowest-numbered unbuilt day.

## 4. College domain
Tables: **Users** (login + role: Admin/Faculty/Student), **Students**, **Faculty**, **Subject**,
**Attendance** (Student + Subject + Faculty + date + status).
Student fields used in docs: `id, name, dept, cgpa, email`.
Role story: Admin manages faculty/subjects; Faculty marks attendance; Students view their own.

## 5. Canonical code to build on (keep consistent)
```typescript
// models/student.ts
export interface Student { id: number; name: string; dept: string; cgpa: number; email: string; }

// models/paged-result.ts
export interface PagedResult<T> { items: T[]; page: number; pageSize: number; totalCount: number; }
```
```typescript
// StudentService (services/student.service.ts)
@Injectable({ providedIn: 'root' })
export class StudentService {
  private apiUrl = 'http://localhost:5000/api/students';
  constructor(private http: HttpClient) {}
  getStudents(page = 1, pageSize = 10, search = '', dept = ''): Observable<PagedResult<Student>> {
    let params = new HttpParams().set('page', page).set('pageSize', pageSize);
    if (search) params = params.set('search', search);
    if (dept)   params = params.set('dept', dept);
    return this.http.get<PagedResult<Student>>(this.apiUrl, { params });
  }
  getById(id: number): Observable<Student> { return this.http.get<Student>(`${this.apiUrl}/${id}`); }
}
```
```typescript
// app.config.ts — providers
providers: [ provideRouter(routes), provideHttpClient() ]
// app.routes.ts
{ path: '', redirectTo: 'students', pathMatch: 'full' },
{ path: 'students', component: StudentListComponent },
{ path: 'student/:id', component: StudentDetailComponent },
{ path: '**', component: NotFoundComponent }   // 404 last
```
```csharp
// CORS on the .NET API (Program.cs) — required before Angular can call it
builder.Services.AddCors(o => o.AddPolicy("AllowAngular", p =>
    p.WithOrigins("http://localhost:4200").AllowAnyHeader().AllowAnyMethod()));
var app = builder.Build();
app.UseCors("AllowAngular");   // before MapControllers
```
Standalone components (imports arrays). Files kebab-case + dot-suffix (`student-list.component.ts`);
classes PascalCase + type suffix (`StudentListComponent`).

## 6. Folder structure (reference)
`src/app/` → `core/` (guards, interceptors, services) · `layout/` (header, sidebar) ·
`modules/` (students, faculty, subjects, attendance — each with list/detail/form/models/services) ·
`shared/` (student-card, confirm-dialog) · `app.config.ts` · `app.routes.ts`.
