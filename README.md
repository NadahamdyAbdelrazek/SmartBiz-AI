# SmartBiz AI

**Run Your Business Smarter with AI**

SmartBiz AI is a mobile app (built with Flutter) that helps small and medium business owners manage their daily operations — customers, products, invoices, and reports — from one place, instead of juggling WhatsApp, Excel sheets, and paper invoices.

This repo currently contains **Phase 1** of the project: authentication and customer management. AI features, invoicing, and reports are planned for later phases (see [Roadmap](#roadmap) below).

---

## Who is it for?

- Small and medium business owners (shops, clinics, real estate offices, marketing agencies, freelancers)
- Business owners currently relying on scattered tools (Excel, WhatsApp, paper)
- Anyone who wants a fast, mobile-first way to manage customers and daily business tasks

## Why AI?

Small business owners don't have time to write marketing posts, reply to every customer message, or dig through numbers to understand their sales. The AI Assistant (planned for a later phase) is there to save that time — drafting replies, summarizing sales, suggesting reports — so the owner can focus on running the business, not on repetitive admin work.

---

## Tech Stack

- **Flutter** & **Dart**
- **Riverpod** — state management
- **GoRouter** — navigation
- **Supabase** — authentication & PostgreSQL database

## Phase 1 Scope

- Authentication: Login, Register, Forgot Password
- Simple Dashboard
- Customers: Add, Edit, Delete, View

Not included yet: AI Assistant, Products/Inventory, Invoices, Reports, Web Dashboard, Admin Portal.

## Roadmap

| Phase | Includes |
|---|---|
| **Phase 1** (current) | Auth, Dashboard, Customers |
| **Phase 2** | Products & Inventory, Invoices + PDF export, Reports |
| **Phase 3** | AI Assistant, Web Dashboard, multiple user roles |

---

## Getting Started

1. Clone the repo:
   ```bash
   git clone https://github.com/NadahamdyAbdelrazek/SmartBiz-AI.git
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

## Branching Workflow

- `main` — stable, working code only
- `develop` — active development, all features merge here first
- `feature/*` — one branch per feature (e.g. `feature/auth`, `feature/customers`)

Work happens on a `feature/*` branch, then gets merged into `develop` via Pull Request. `main` is only updated once `develop` is stable and ready.


