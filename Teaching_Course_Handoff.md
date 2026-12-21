# SQL → C#/.NET → Web API → Angular Teaching Course — Full Handoff

## 1. Overview

This conversation is an ongoing, long-running collaboration to build **teaching materials (PDFs and workbooks) for a self-paced full-stack course** that the user (Asmat) is teaching to students. The course arc is: **database normalization → SQL → stored procedures/transactions → C# → ASP.NET Core Web API (with Dapper) → Git → Angular**. The user teaches live (screen-sharing) and hands generated PDFs to students. My role is to generate each teaching document on demand, one topic at a time, matching an established house style, keeping a continuity thread across the whole curriculum, and pacing to the students' actual progress.

The goal of this handoff: let a fresh Claude (on a new account) pick up exactly where we stopped — **mid-way through the Angular phase**, building the Angular frontend feature-by-feature against a College Management Web API.

---

## 2. Context About the User & Project

- **User:** Asmat — Junior Full Stack Developer at Rheal Software, Pune (joined Feb 2025), small team.
- **Office projects:** TOPS (Kentucky property tax filing/billing) and GUTSy (multi-tenant AI gateway, .NET + Angular). KGN (EMI management) is a side product for his family's utensils business.
- **Students' background:** They already know Java/C++ basics and SQL. So TypeScript and DI move fast, and comparisons are drawn to Java (C# phase) and C# (Angular phase).
- **User preferences for the docs:**
  - Direct, practical, **example-heavy, minimal theory** ("add more examples" is a recurring request).
  - **No "Day X" labels inside student-facing study docs** (use numbered topics).
  - Interview-prep angle valued — interview callouts included in docs.
  - Flow diagrams and step-by-step traces aid understanding.

### House style for every deliverable (REUSE THIS)
- **PDFs built as HTML → rendered with weasyprint:**
  ```bash
  python3 -c "from weasyprint import HTML; HTML('x.html').write_pdf('/mnt/user-data/outputs/Name.pdf')"
  # if weasyprint missing: pip install weasyprint --break-system-packages
  ```
- **Excel built with openpyxl** (static teaching workbooks, no formulas). Colour code: RED=wrong/not-normalized, GREEN=correct, YELLOW header=primary key.
- **Screen-friendly layout:** coloured section headers, dark code blocks, minimal theory, red "before" + green "after" tables, numbered STEP badges, one-screen recap tables, homework/practice at the end.
- **Theme colours by phase:** SQL=blue (#143d59/#0b4f6c), C#=purple (#5a2d82), Web API=green (#1f6f43), Angular=red (#c0392b), Git=orange (#b0521b).
- **Comparisons:** C# phase uses **Java** contrasts; Angular phase uses **C#** parallels (purple callout boxes). Interview callouts also purple.
- Files delivered via the file-send tool from `/mnt/user-data/outputs/`.

---

## 3. Key Decisions & Reasoning

| Decision | Reasoning | Rejected alternative |
|---|---|---|
| **.NET before Web API: teach C# fundamentals first (~7-10 days), then Web API** | Students know Java/C++; learning language + web at once is too much | Jumping straight to Web API |
| **Dapper, not EF Core** | Students' strong SQL pays off; Dapper = write raw SQL, full control | EF Core (hides SQL) |
| **Web API starts MINIMAL** — hard-coded data + one controller, folders introduced only as need arises | Students feel the "everything in one controller" pain before the repository pattern solves it | Full layered architecture upfront |
| **Repository pattern taught lighter first** (controller `new`s the repo), DI introduced later WITH Dapper | One new concept at a time; injecting a hard-coded repo is the gentlest DI intro | Teaching DI simultaneously with the repository |
| **Exception handling deferred** until AFTER controllers exist | Real controllers can actually fail, so try/catch has concrete purpose | Teaching it abstractly early |
| **Stored procedures (not inline SQL) in Dapper** | Closes the loop on the SQL phase — students call the procs they wrote; precompiled, reusable, secure | Inline SQL strings |
| **Error logging: ErrorLogs table with ErrorCode de-duplication** | `IF NOT EXISTS (ErrorCode)` → one row per distinct error, no runaway duplicates. Trade-off: loses repeat count/timeline (a fuller design bumps a Count/LastSeen column) | Logging every occurrence; global exception handler (explicitly removed per user request — logging taught via try/catch in controller instead) |
| **Password security = HASHING (one-way), not encryption** | Never need the original back; no key to steal; leaked hash is useless. Use **BCrypt** (handles salt) | Two-way encryption (AES/RSA); SHA-256 (too fast for passwords) |
| **JWT: token creation in a separate `TokenService`**, not the controller | Separation of concerns; reusable, testable | Building the token inline in the controller |
| **Angular: quick foundations (Days 1-6), THEN project-driven build** | Toolkit must be clear before building; then every concept lands wired to a real feature | Project from day one (hard to sequence) |
| **Angular is PROJECT-DRIVEN** — build ONE frontend feature-by-feature, in the SAME order as the backend | Students never learn a concept in the abstract — they learn `*ngFor` because the list needs it, routing because detail needs it. Shipped app > learned topics | Topic-by-topic teaching with throwaway examples |
| **Project domain = College Management** (was e-commerce) | User chose it. Tables: Users, Students, Faculty, Subject, Attendance | E-commerce (Products/Orders/Cart) — replaced for Angular onwards only; backend docs keep e-commerce examples |
| **Attendance links Student + Subject + Faculty** | Rich enough to drive the multi-mapping lesson (join all three) and the transaction lesson (mark a whole class, all-or-nothing) | Simple Student+Subject+date |
| **Folder structure doc = general/standard, not TOPS-specific** | User asked for general (core/layout/modules/shared), reusable, not tied to his codebase | TOPS-specific structure (first draft, rejected) |
| **Component Communication slotted before the project build** | `ngOnChanges` needs `@Input`; needed before lifecycle | — |
| **Lifecycle hooks taught AFTER HttpClient** | `ngOnDestroy`/unsubscribe only makes sense once Observables are known | Teaching lifecycle early (partial) |

---

## 4. Deliverables Created (full index)

All rendered PDFs live in `/mnt/user-data/outputs/`. Grouped by phase.

### SQL — Normalization
- `Normalization_Teaching_Guide.pdf` + `Normalization_Practice_Questions.pdf` (full 1NF–5NF/BCNF + 20 Qs)
- `Normalization_Day1_Day2.pdf` (Why normalize + 1NF, college DB)
- `Homework_Convert_to_1NF.pdf` (8 college tables)
- `Normalization_Day3_2NF.pdf` + `Homework_Convert_to_2NF.pdf` (7 Qs)
- `Normalization_Day4_3NF.pdf`
- `Normalization_Day5_BCNF.pdf` (tutorials/labs/sports scenarios)
- `Normalization_Day6_4NF_5NF.pdf` (awareness level)
- `Ecommerce_Normalization_1NF_to_BCNF.xlsx` (2 solved: ORDERS + SHIPMENTS, step-per-sheet)
- `Ecommerce_Normalization_HOMEWORK.xlsx` (Bookstore + Food Delivery)
- `Normalization_HOMEWORK_Set2.xlsx` (Gym + Hotel)

### SQL — other topics
- `SQL_Clustered_vs_NonClustered_Index.pdf`
- `SQL_CTE_TempTables_Transactions.pdf`
- `SQL_ACID_Isolation_Locks.pdf` (ACID, isolation levels w/ two-session timelines, locks, deadlocks)
- `SQL_Wrapup_and_CSharp_Day1.pdf` (ER diagrams, 2-phase locking, stored procs vs functions + C# Day1 kickoff)

### C#
- `CSharp_Day1_Day2.pdf` (ecosystem/CLR/GC, variables, value vs reference, nullable) — C++ contrasts
- `CSharp_Day3_Day4.pdf` (classes, constructors, properties, inheritance, polymorphism, interfaces, abstract) — Java contrasts
- `CSharp_OOP_Study_Notes.pdf`
- `CSharp_Interfaces_Collections_Generics.pdf`
- `CSharp_Abstract_Interface_Inheritance.pdf`
- `CSharp_Collections_Generics_LINQ.pdf`
- `CSharp_LINQ_Async.pdf` (LINQ in depth + async/await — one-hour lecture)

### Web API (.NET) — backend (e-commerce examples)
- `WebAPI_Day1_Getting_Started.pdf` (what is Web API, verbs↔CRUD, status codes, project, first controller hard-coded data, Swagger+Postman)
- `WebAPI_Controller_Postman_Testing.pdf` (controller with collection data + Postman testing, routing, model binding)
- `WebAPI_Folders_Repository_Pattern.pdf` (separation of concerns, repository + interface, lighter/no-DI)
- `WebAPI_Dapper_StoredProcedures_DI.pdf` (connection string → Dapper stored procs → full CRUD → DI; SQL injection section)
- `WebAPI_Errors_Validation_ListFeatures.pdf` (Part A exception handling + global middleware; Part B validation + DTOs; Part C filter/sort/paginate)
- `WebAPI_Logging_MultiMapping_Transactions.pdf` (**ErrorLogs with ErrorCode de-dup** — global handler REMOVED; multi-mapping Orders+Customer; transactions with IDbTransaction)
- `WebAPI_MiniProject_Ecommerce.pdf` (capstone brief — "Done checklist" removed; multi-mapping + transaction confirmed in requirements)
- `WebAPI_Login_Signup_Password_Security.pdf` (one-way vs two-way, why hashing, BCrypt, store & compare)
- `WebAPI_JWT_Authentication_Authorization.pdf` (JWT concepts, [Authorize], roles, 401 vs 403)
- `WebAPI_JWT_TokenService_Postman_StepByStep.pdf` (JWT in a TokenService, Postman test incl. remove-token → 401)
- `WebAPI_DotNet_Master_Study_Guide.pdf` (whole phase in one doc + interview quick-fire)
- `WebAPI_DotNet_Topic_Checklist.pdf` (covered vs remaining tracker)

### Git
- `Git_SourceControl_Guide.pdf` (full: repo, commit, history, branching, merge/conflicts, push/pull — GUI only, no commands)
- `Git_Demo_Existing_Project_Runbook.pdf` (live-demo runbook: existing project → GitHub, SAY/CHECK boxes)

### Angular (College domain)
- `Angular_01_TypeScript_Primer.pdf` (types, functions, interfaces, classes, generics, modern syntax — C# parallels)
- `Angular_02_Intro_Setup_FirstComponent.pdf` (what Angular is, SPA, CLI, project structure, first component)
- `Angular_03a_DataBinding_Events.pdf` (interpolation, property/attribute binding, events+$event, two-way, #ref vars, ?.)
- `Angular_03b_Directives_Pipes_Styling.pdf` (3 directive kinds, *ngIf/*ngFor, trackBy, alias, ngClass/ngStyle, custom directive, pipes + custom pipe, :host, ng-template/ngTemplateOutlet)
- `Angular_04_Services_DependencyInjection.pdf` (@Injectable, providedIn:'root', constructor injection, singletons)
- `Angular_05_Component_Communication.pdf` (@Input/@Output/EventEmitter, shared service, ng-template recap — expanded with flow diagrams + delete trace)
- `Angular_06_StudentList_HttpClient.pdf` (**Day 7** — HttpClient, Observables/subscribe, StudentService, *ngFor on real API data, CORS on .NET side, loading/error states)
- `Angular_06b_Folder_Structure.pdf` (general structure: core/layout/modules/shared, naming conventions, College map)
- `Angular_07_Search_Filter.pdf` (**Day 8** — query params/HttpParams, re-fetch, debounce with Subject, dept filter)
- `Angular_08_Pagination.pdf` (**Day 9** — PagedResult<T>, page/pageSize, Prev/Next, page numbers, combine with search)
- `Angular_09_Routing_StudentDetail.pdf` (**Day 10** — routes, router-outlet, routerLink, route params, GET by id, navigate, 404)
- `Angular_Course_Plan_ProjectDriven.pdf` (the day-by-day plan — College domain, project-driven)

---

## 5. THE ANGULAR COURSE PLAN (current, project-driven, College domain)

Structure based on the W3Schools Angular syllabus + standard curricula, re-sequenced into a project-driven build mirroring the College Management .NET Web API.

### Phase 1 — Foundations / Toolkit (Days 1–6) — example-based
| Day | Topic | Doc |
|---|---|---|
| 1 | TypeScript Primer | ✅ 01 |
| 2 | Intro, Setup & First Component | ✅ 02 |
| 3 | Data Binding & Events | ✅ 03a |
| 4 | Directives, Pipes & Styling | ✅ 03b |
| 5 | Services & Dependency Injection | ✅ 04 |
| 6 | Component Communication (@Input/@Output) | ✅ 05 |

### Phase 2 — Build the College Frontend, Feature by Feature (Days 7–17)
Green = the backend feature it mirrors.

| Day | Feature | Backend mirror | Angular concepts | Doc |
|---|---|---|---|---|
| 7 | Student List page | GET all / list | HttpClient, Observables/subscribe, service, *ngFor, async pipe, **enable CORS** | ✅ 06 |
| — | Folder structure | (cross-cutting) | core/layout/modules/shared | ✅ 06b |
| 8 | Search & Filter | search/filter query params | ngModel, query params, debounce | ✅ 07 |
| 9 | Pagination | OFFSET/FETCH | PagedResult, page/pageSize, Prev/Next | ✅ 08 |
| 10 | Student Detail page | GET by id | **Routing**, router-outlet, routerLink, route params | ✅ 09 |
| 11 | Lifecycle & cleanup | (cross-cutting) | ngOnInit, ngOnChanges, ngOnDestroy (unsubscribe) | ⬜ NEXT |
| 12 | Add form | POST / create | **Template-driven forms**, validators, POST | ⬜ |
| 13 | Edit form | PUT / update | **Reactive forms**, pre-fill, PUT | ⬜ |
| 14 | Delete | DELETE | confirm, DELETE, refresh | ⬜ |
| 15 | Mark Attendance | transaction + multi-mapping | shared service, class marking, POST to transaction endpoint | ⬜ |
| 16 | Login & JWT | login + JWT issue | reactive form, store JWT, AuthService | ⬜ |
| 17 | Send token, guards, roles | JWT auth + authorization | HTTP interceptor, route guard (CanActivate), role UI | ⬜ |

### Phase 3 — Advanced (optional, Days 18+)
Interceptors deep, signals & control flow, change detection, testing, build & deploy, state management/NgRx, animations, security, SSR.

### College tables
**Users** (login + role: Admin/Faculty/Student), **Students**, **Faculty**, **Subject**, **Attendance** (Student + Subject + Faculty + date + status).
Role story: Admin manages faculty/subjects; Faculty marks attendance; Students view their own.

### Docs build order from here
03a ✅ → 03b ✅ → 05 ✅ → 06 ✅ → 06b ✅ → 07 ✅ → 08 ✅ → 09 ✅ → **10 (Lifecycle) ← NEXT** → 11 (Add/Template forms) → 12 (Edit/Reactive forms) → 13 (Delete) → 14 (Attendance/Transaction) → 15 (Login/JWT) → 16 (Interceptor/Guards/Roles).

---

## 6. FINAL CODE & CONTENT — KEY REFERENCE SNIPPETS

> These are the canonical code patterns established across the Angular docs. The teaching PDFs contain fuller prose; these are the exact code students build on. All College domain.

### 6.1 Student model (interface)
```typescript
// models/student.ts
export interface Student {
    id: number;
    name: string;
    dept: string;
    cgpa: number;
    email: string;
}
```

### 6.2 PagedResult (generic)
```typescript
// models/paged-result.ts
export interface PagedResult<T> {
    items: T[];
    page: number;
    pageSize: number;
    totalCount: number;
}
```

### 6.3 StudentService — full (list w/ search+filter+paging, getById)
```typescript
import { Injectable } from '@angular/core';
import { HttpClient, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Student } from '../models/student';
import { PagedResult } from '../models/paged-result';

@Injectable({ providedIn: 'root' })
export class StudentService {
    private apiUrl = 'http://localhost:5000/api/students';
    constructor(private http: HttpClient) { }

    getStudents(page = 1, pageSize = 10, search = '', dept = '')
        : Observable<PagedResult<Student>> {
        let params = new HttpParams()
            .set('page', page).set('pageSize', pageSize);
        if (search) params = params.set('search', search);
        if (dept)   params = params.set('dept', dept);
        return this.http.get<PagedResult<Student>>(this.apiUrl, { params });
    }

    getById(id: number): Observable<Student> {
        return this.http.get<Student>(`${this.apiUrl}/${id}`);
    }
}
```

### 6.4 HttpClient + Router registration (app.config.ts)
```typescript
import { provideHttpClient } from '@angular/common/http';
import { provideRouter } from '@angular/router';
import { routes } from './app.routes';

export const appConfig: ApplicationConfig = {
    providers: [
        provideRouter(routes),
        provideHttpClient()
    ]
};
```

### 6.5 Routes (app.routes.ts)
```typescript
import { Routes } from '@angular/router';
import { StudentListComponent } from './modules/students/student-list/student-list.component';
import { StudentDetailComponent } from './modules/students/student-detail/student-detail.component';

export const routes: Routes = [
    { path: '',             redirectTo: 'students', pathMatch: 'full' },
    { path: 'students',     component: StudentListComponent },
    { path: 'student/:id',  component: StudentDetailComponent },
    { path: '**',           component: NotFoundComponent }   // 404 — must be last
];
```

### 6.6 Student List component — list + search (debounced) + pagination
```typescript
import { Component, OnInit } from '@angular/core';
import { Subject } from 'rxjs';
import { debounceTime, distinctUntilChanged } from 'rxjs/operators';
import { Student } from '../../models/student';
import { StudentService } from '../services/student.service';

@Component({ /* ... */ })
export class StudentListComponent implements OnInit {
    students: Student[] = [];
    searchText = '';
    selectedDept = '';
    page = 1;
    pageSize = 10;
    totalCount = 0;
    loading = true;
    errorMsg = '';

    private searchSubject = new Subject<string>();

    constructor(private studentService: StudentService) { }

    ngOnInit(): void {
        // debounced search pipeline
        this.searchSubject.pipe(
            debounceTime(300),
            distinctUntilChanged()
        ).subscribe(() => { this.page = 1; this.loadPage(); });

        this.loadPage();
    }

    loadPage(): void {
        this.loading = true;
        this.studentService
            .getStudents(this.page, this.pageSize, this.searchText, this.selectedDept)
            .subscribe({
                next: (result) => {
                    this.students = result.items;
                    this.totalCount = result.totalCount;
                    this.loading = false;
                },
                error: () => { this.errorMsg = 'Could not load students'; this.loading = false; }
            });
    }

    onSearch(text: string): void { this.searchText = text; this.searchSubject.next(text); }
    applyFilters(): void { this.page = 1; this.loadPage(); }

    get totalPages(): number { return Math.ceil(this.totalCount / this.pageSize); }

    nextPage(): void { if (this.page < this.totalPages) { this.page++; this.loadPage(); } }
    prevPage(): void { if (this.page > 1) { this.page--; this.loadPage(); } }
    goToPage(p: number): void { this.page = p; this.loadPage(); }
    get pages(): number[] { return Array.from({ length: this.totalPages }, (_, i) => i + 1); }

    trackById(i: number, s: Student): number { return s.id; }
}
```

### 6.7 Student List template
```html
<input [(ngModel)]="searchText" (input)="onSearch(searchText)" placeholder="Search by name">

<select [(ngModel)]="selectedDept" (change)="applyFilters()">
  <option value="">All departments</option>
  <option value="CSE">CSE</option>
  <option value="ECE">ECE</option>
  <option value="MECH">MECH</option>
</select>

<p *ngIf="loading">Loading…</p>
<p *ngIf="errorMsg" class="error">{{ errorMsg }}</p>

<table *ngIf="!loading && students.length > 0">
  <tr><th>Name</th><th>Dept</th><th>CGPA</th></tr>
  <tr *ngFor="let s of students; trackBy: trackById">
    <td><a [routerLink]="['/student', s.id]">{{ s.name }}</a></td>
    <td>{{ s.dept }}</td>
    <td>{{ s.cgpa | number:'1.1-2' }}</td>
  </tr>
</table>

<p *ngIf="!loading && students.length === 0">No students match "{{ searchText }}".</p>

<div class="pager">
  <button (click)="prevPage()" [disabled]="page === 1">◄ Prev</button>
  <button *ngFor="let p of pages" (click)="goToPage(p)" [class.active]="p === page">{{ p }}</button>
  <span>Page {{ page }} of {{ totalPages }}</span>
  <button (click)="nextPage()" [disabled]="page === totalPages">Next ►</button>
</div>
```

### 6.8 Student Detail component (route param → getById)
```typescript
import { Component, OnInit } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { Student } from '../../models/student';
import { StudentService } from '../services/student.service';

@Component({ /* ... */ })
export class StudentDetailComponent implements OnInit {
    student?: Student;
    loading = true;

    constructor(
        private route: ActivatedRoute,
        private studentService: StudentService
    ) { }

    ngOnInit(): void {
        const id = Number(this.route.snapshot.paramMap.get('id'));
        this.studentService.getById(id).subscribe({
            next: (s) => { this.student = s; this.loading = false; },
            error: ()  => { this.loading = false; }
        });
    }
}
```
```html
<p *ngIf="loading">Loading…</p>
<div *ngIf="student as s">
  <h2>{{ s.name }}</h2>
  <p>Roll No: {{ s.id }}</p>
  <p>Department: {{ s.dept }}</p>
  <p>CGPA: {{ s.cgpa | number:'1.1-2' }}</p>
  <p>Email: {{ s.email }}</p>
</div>
<p *ngIf="!loading && !student">Student not found.</p>
<a routerLink="/students">← Back to list</a>
```

### 6.9 CORS on the .NET API (Program.cs) — REQUIRED before Angular can call it
```csharp
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAngular", policy =>
    {
        policy.WithOrigins("http://localhost:4200")
              .AllowAnyHeader()
              .AllowAnyMethod();
    });
});

var app = builder.Build();
app.UseCors("AllowAngular");   // before MapControllers / auth
app.MapControllers();
```

### 6.10 Custom directive (appHighlight) — from 03b
```typescript
import { Directive, ElementRef, HostListener, Input } from '@angular/core';

@Directive({ selector: '[appHighlight]' })
export class HighlightDirective {
    @Input() appHighlight: string = '#fff3cd';
    constructor(private el: ElementRef) { }
    @HostListener('mouseenter') onEnter() {
        this.el.nativeElement.style.backgroundColor = this.appHighlight;
    }
    @HostListener('mouseleave') onLeave() {
        this.el.nativeElement.style.backgroundColor = '';
    }
}
```

### 6.11 Custom pipe (attendanceStatus) — from 03b
```typescript
import { Pipe, PipeTransform } from '@angular/core';

@Pipe({ name: 'attendanceStatus' })
export class AttendanceStatusPipe implements PipeTransform {
    transform(present: boolean, showIcon: boolean = false): string {
        if (present) return showIcon ? '✓ Present' : 'Present';
        return showIcon ? '✗ Absent' : 'Absent';
    }
}
```

### 6.12 @Input / @Output reusable card pattern — from 05
```typescript
// Child — student-card.component.ts
export class StudentCardComponent {
    @Input() student!: Student;
    @Output() delete = new EventEmitter<number>();
    @Output() edit   = new EventEmitter<Student>();
    onDelete() { this.delete.emit(this.student.id); }
    onEdit()   { this.edit.emit(this.student); }
}
```
```html
<!-- Parent -->
<app-student-card
   *ngFor="let s of students; trackBy: trackById"
   [student]="s"
   (edit)="openEdit($event)"
   (delete)="removeStudent($event)"></app-student-card>
```

### 6.13 Shared service pattern — from 05
```typescript
@Injectable({ providedIn: 'root' })
export class AuthStateService {
    currentUser: string | null = null;
    login(name: string) { this.currentUser = name; }
    logout() { this.currentUser = null; }
}
```

### 6.14 Angular folder structure (general/standard) — from 06b
```
src/app/
 ├─ core/              # app-wide infra
 │   ├─ guards/        # auth.guard.ts, role.guard.ts   (Days 17)
 │   ├─ interceptors/  # auth.interceptor.ts            (Day 17)
 │   └─ services/      # auth.service.ts (login/JWT)    (Day 16)
 ├─ layout/
 │   ├─ header/        # logged-in user, logout
 │   └─ sidebar/       # nav: Students, Faculty, Attendance
 ├─ modules/
 │   ├─ students/
 │   │   ├─ student-list/        # Day 7
 │   │   ├─ student-detail/      # Day 10
 │   │   ├─ student-form/        # Days 12-13 (add/edit)
 │   │   ├─ models/student.ts
 │   │   └─ services/student.service.ts
 │   ├─ faculty/
 │   ├─ subjects/
 │   └─ attendance/
 │       ├─ mark-attendance/     # Day 15 (transaction)
 │       └─ services/attendance.service.ts
 ├─ shared/
 │   └─ components/     # student-card, confirm-dialog
 ├─ app.component.*
 ├─ app.config.ts      # provideHttpClient(), provideRouter()
 └─ app.routes.ts
```
**Naming:** files kebab-case + dot-suffix (`student-list.component.ts`); classes PascalCase + type suffix (`StudentListComponent`); let the CLI generate (`ng g c modules/students/student-list`).

### 6.15 Request flow (routing + HttpClient)
```
  BUTTONS        COMPONENT            SERVICE                 API                 SQL Server
 ┌───────┐      ┌──────────┐        ┌──────────────┐      ┌───────────────┐    ┌─────────┐
 │ Next ►│ ───► │ page=2   │ ─────► │getStudents(..)│ ───► │?page=2...     │───►│ Students│
 │ type  │      │ subscribe│◄───────│ PagedResult   │◄──── │ { items,total}│◄───│  table  │
 └───────┘      │ → render │        └──────────────┘      └───────────────┘    └─────────┘
                └──────────┘
   component ≈ controller · service ≈ repository · HttpClient ≈ Dapper
```

---

## 7. BACKEND REFERENCE (for the Angular features to call)

> The backend was taught with **e-commerce** examples, but the College API the frontend calls has the same shapes. Key patterns the Angular features depend on:

### 7.1 Stored proc with optional filters + paging (pattern)
```sql
CREATE PROCEDURE sp_GetStudents
    @Search NVARCHAR(100) = NULL,
    @Dept   NVARCHAR(50)  = NULL,
    @Offset INT = 0,
    @PageSize INT = 10
AS
BEGIN
    SELECT Id, Name, Dept, Cgpa, Email FROM Students
    WHERE (@Search IS NULL OR Name LIKE '%' + @Search + '%')
      AND (@Dept   IS NULL OR Dept = @Dept)
    ORDER BY Name
    OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY;

    -- total count (same filters, for PagedResult.totalCount)
    SELECT COUNT(*) FROM Students
    WHERE (@Search IS NULL OR Name LIKE '%' + @Search + '%')
      AND (@Dept   IS NULL OR Dept = @Dept);
END
```

### 7.2 Dapper repository calling a stored proc (pattern)
```csharp
public async Task<List<Student>> GetAll()
{
    using IDbConnection db = new SqlConnection(_cs);
    var result = await db.QueryAsync<Student>(
        "sp_GetStudents", commandType: CommandType.StoredProcedure);
    return result.ToList();
}
```

### 7.3 Dapper method cheat sheet
| Operation | Dapper method |
|---|---|
| SELECT many | `QueryAsync<T>` |
| SELECT one/none | `QueryFirstOrDefaultAsync<T>` |
| INSERT/UPDATE/DELETE | `ExecuteAsync` |
| single value (new Id, COUNT) | `ExecuteScalarAsync<T>` |
| multiple result sets | `QueryMultipleAsync` (for PagedResult items + count) |

### 7.4 DI registration (Program.cs)
```csharp
builder.Services.AddScoped<IStudentRepository, StudentRepository>();
```

### 7.5 ErrorLogs table (ErrorCode de-dup) — final design
```sql
CREATE TABLE ErrorLogs (
    ErrorID      INT IDENTITY(1,1) PRIMARY KEY,
    Message      NVARCHAR(500),
    StackTrace   NVARCHAR(MAX),
    ErrorCode    NVARCHAR(100),
    RequestPath  NVARCHAR(300),
    StatusCode   INT,
    UserID       INT NULL,
    ErrorDate    DATETIME2 DEFAULT GETDATE()
);
-- sp_AddError: IF NOT EXISTS (SELECT 1 FROM ErrorLogs WHERE ErrorCode=@ErrorCode) INSERT ...
```
Logging is done via try/catch in the controller (NOT a global exception handler — that was removed per user request).

### 7.6 JWT TokenService (pattern)
```csharp
public interface ITokenService { string CreateToken(User user); }

public class TokenService : ITokenService {
    private readonly IConfiguration _config;
    public TokenService(IConfiguration config) { _config = config; }
    public string CreateToken(User user) {
        var claims = new[] {
            new Claim(ClaimTypes.NameIdentifier, user.Id.ToString()),
            new Claim(ClaimTypes.Name, user.Username),
            new Claim(ClaimTypes.Role, user.Role)
        };
        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_config["Jwt:Key"]));
        var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);
        var token = new JwtSecurityToken(
            issuer: _config["Jwt:Issuer"], audience: _config["Jwt:Audience"],
            claims: claims,
            expires: DateTime.UtcNow.AddMinutes(Convert.ToDouble(_config["Jwt:ExpiryMinutes"])),
            signingCredentials: creds);
        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}
```
Passwords: **BCrypt** (`BCrypt.Net-Next`) — `HashPassword` on signup, `Verify` on login. One-way hashing, never encryption.

---

## 8. CLAUDE CODE PROMPT (for implementing the 3 features on the student app)

> The user asked for a prompt to hand to Claude Code to implement Search/Filter, Pagination, and Student Detail/Routing on top of the already-built list (College domain, ASP.NET Core + Dapper + stored procs backend, standalone Angular). Final version:

```
Implement the next three features for the College app frontend (Angular) and wire them to the existing ASP.NET Core + Dapper backend. The student LIST feature already works end to end — follow its existing patterns, folder structure, and naming conventions exactly. Work feature by feature; build and verify each before moving on.

DOMAIN: Students (id, name, dept, cgpa, email); Faculty / Subject / Attendance tables also exist.

=== FEATURE 1: Search & Filter (server-side) ===
Backend: extend the GetStudents stored proc with optional @Search (name LIKE) and @Dept params using the "WHERE (@Param IS NULL OR col=@Param)" pattern already used; don't break the no-filter call. Update repo + controller to pass ?search= and ?dept=. Parameterized only.
Frontend: add optional search+dept args to StudentService (HttpParams, set only when non-empty). Add a search box (debounced ~300ms: RxJS Subject + debounceTime + distinctUntilChanged) and a dept <select>; re-fetch on change; "no matches" empty state.

=== FEATURE 2: Pagination (server-side) ===
Backend: extend proc with @Offset/@PageSize (OFFSET … FETCH NEXT) and return total count (second result set via QueryMultiple, or match the repo's existing pattern). Return PagedResult<Student> { items, page, pageSize, totalCount }; cap pageSize (max 100); offset=(page-1)*pageSize.
Frontend: add PagedResult<T> interface; service sends page/pageSize, returns PagedResult<Student>. Track page/pageSize/totalCount; totalPages getter (Math.ceil). Prev/Next (disabled at bounds), "Page X of Y", clickable page numbers w/ active highlight. Combine with Feature 1; a NEW search/filter resets page to 1.

=== FEATURE 3: Student Detail + Routing ===
Backend: ensure GET /api/students/{id} exists (proc + repo + controller); 404 when not found.
Frontend: routes in app.routes.ts: ''→redirect 'students'; 'students'→list; 'student/:id'→detail; '**'→NotFound. Register provideRouter(routes); <router-outlet> in shell. Make each list name a [routerLink]="['/student', s.id]". Create StudentDetailComponent in modules/students/student-detail: read id from ActivatedRoute (snapshot.paramMap, Number it), call getById (GET /api/students/{id}), show student with loading + "not found" states + "Back to list" link.

CONSTRAINTS: match existing folder structure/DI/DTO/naming; don't restructure working code. Parameterized SQL only. Standalone components (imports arrays) unless the repo uses NgModules. After each feature, build API + Angular and verify via Swagger/Postman + UI; report files changed, proc changes, and assumptions. Enable CORS for the Angular origin if not already configured.
```
Notes: hand all three together so service signatures stay consistent; the Student field list (cgpa/email) is an assumption from the teaching docs — adjust to the real schema; the count-return mechanism was left flexible (QueryMultiple vs output param) to match the repo's existing style.

---

## 9. OPEN / UNFINISHED / NEXT STEPS

**Immediately next: Day 11 — Lifecycle Hooks teaching doc** (not yet built). Should cover:
- The hook sequence (order they fire).
- `ngOnInit` (data load — students have used it throughout).
- `ngOnChanges` (input change — uses @Input from Day 6/doc 05).
- `ngOnDestroy` — **unsubscribe** from Observables to avoid memory leaks (uses Observables from Day 7/doc 06). This is the key payoff — it's placed here precisely because both prerequisites now exist.
- The view/content hooks (awareness level only).
- Which hooks are used day-to-day (mostly ngOnInit + ngOnDestroy).
- College examples, flow diagram, C# parallels, interview callouts, homework. Red theme (#c0392b).

**Then, in order:**
- Day 12 — Add form (template-driven forms, validators, POST)
- Day 13 — Edit form (reactive forms, pre-fill, PUT) — compare template vs reactive (interview favourite)
- Day 14 — Delete (confirm dialog, DELETE, refresh)
- Day 15 — Mark Attendance (shared service, mark whole class, POST to transaction endpoint; ties to backend transaction + multi-mapping)
- Day 16 — Login & JWT (reactive login form, store JWT, AuthService)
- Day 17 — Interceptor + route guards + role UI (attach token, CanActivate, show/hide by role: Admin/Faculty/Student)

**Backend item still open (optional):** the e-commerce mini-project capstone brief exists (`WebAPI_MiniProject_Ecommerce.pdf`) but the user chose to proceed; it can run as homework alongside Angular.

**Also open:** the Claude Code prompt in §8 is ready to hand off for implementing features 1–3 (list already implemented).

---

## 10. RESUME PROMPT (paste this into the new chat along with this file)

> I'm continuing a teaching-content project from another Claude account — full context is in the attached Markdown file (read it first). You are helping me (Asmat) build teaching PDFs for a self-paced full-stack course I teach: SQL → C#/.NET → ASP.NET Core Web API (Dapper + stored procs) → Git → Angular. The backend phase is done; we're now mid-Angular, building a **College Management** frontend (Users, Students, Faculty, Subject, Attendance) feature-by-feature against the Web API, in the same order the backend was built.
>
> **Build each doc as an HTML file rendered to PDF with weasyprint** (`pip install weasyprint --break-system-packages` if missing; output to `/mnt/user-data/outputs/`), matching the established house style: Angular theme red (#c0392b); coloured section headers; dark code blocks; **example-heavy, minimal theory**; C# PARALLEL callouts (purple); interview callouts; PROJECT TIE-IN notes; flow diagrams/ASCII; step-by-step traces; one-screen recap table; College homework at the end. No "Day X" labels inside student-facing content. Deliver the PDF file.
>
> We just finished **Day 10 (Routing & Student Detail)**. **The next doc to build is Day 11 — Lifecycle Hooks** (ngOnInit, ngOnChanges with @Input, ngOnDestroy + unsubscribe from Observables — placed here now that both prerequisites exist; plus view/content hooks at awareness level; College examples). After that: Add form (template-driven) → Edit form (reactive) → Delete → Mark Attendance (transaction) → Login/JWT → Interceptor/Guards/Roles. See §5 (plan) and §6 (canonical code) in the file for exact patterns to build on. Please start by confirming you've read the context, then build the Day 11 Lifecycle Hooks doc.
