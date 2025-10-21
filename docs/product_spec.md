# Product Spec (v0.1)

## Problem
Issuers (City/County/State) run recurring public calls across domains (culture, sports, tourism, veterans…). NGOs need a unified portal to discover calls, apply, get evaluated transparently, and manage post-award duties.

## Goals
- Multi-tenant **Issuers** publish Calls (schema-driven).
- **NGOs** create profiles and submit applications.
- **Call Designer** lets Issuers turn sections/fields on/off, set required/optional, per-lot overrides, rules, and scoring rubric.
- Transparent **review** (eligibility + scoring) and **decision** workflows.
- Post-award **contracts**, **disbursements**, and **reports**.
- Strong audit, GDPR, and open-data outputs.

## Roles
- SuperAdmin, IssuerAdmin, CallOwner, Reviewer, FinanceOfficer, NGO Admin/Editor, Public.

## High-level Features
- Browse & filter calls; application wizard with autosave; attachments bundle; budget builder with caps; indicators builder; submission receipts.
- Eligibility screening; reviewer assignment; per-criterion weighted scoring; rank list; decision generator; publish results and notify.
- Contracts & tranches; interim/final reports; finance approval; late flags; exports.

## Non-functionals
GDPR-compliant storage, RBAC, audit log, signed URLs, virus scanning, reliability (autosave, retries, backups), internationalization.
