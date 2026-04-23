# BigUp V3 — Feature Tracker

**Last Updated:** 2026-04-13
**Phase:** Phase 2 — Talent App Screens (COMPLETE) → Phase 3 next

## Status Legend
- Not Started
- In Progress
- Complete
- Blocked

## Foundation (Phase 1)

| Feature | Status | Notes |
|---------|--------|-------|
| Monorepo structure | Complete | apps/, packages/shared/, path deps |
| Design system tokens | Complete | colors, typography, spacing, gradients |
| App theme (ThemeData) | Complete | Light theme configured |
| Model classes | Complete | 8 models: Skill, TalentProfile, RecruiterProfile, Job, PsychometryTest, Message, NotificationItem, Transaction |
| Repository interfaces | Complete | 4 interfaces: Profile, Job, Test, Message |
| Mock implementations | Complete | All 4 repos with simulated delay |
| Mock data | Complete | Realistic West African data, 8-12 items per collection, edge cases included |
| Route definitions | Complete | All routes for both apps defined in constants |
| GoRouter config (Talent) | Complete | All P0 routes live; P1 routes use placeholders |
| GoRouter config (Recruiter) | Complete | All routes use placeholders |
| Service locator (DI) | Complete | Provider-based, single swap file per app |
| App entry points | Complete | Both apps launch with theme + router |
| Shared widgets (Phase 1 wave 1) | Complete | GradientHeader, HeaderLogoRow, AppBottomNavBar, SkillCard, OpportunityCard, SectionHeader, UserAvatar, VerifiedBadge |
| Shared widgets (Phase 1 wave 2) | Complete | PrimaryButton, SecondaryButton, StatCard, SearchBarCustom, EmptyState, LoadingSkeleton |

## Talent App Screens (Phase 2)

| Screen ID | Screen | Status | Notes |
|-----------|--------|--------|-------|
| S01 | Splash | Complete | 2s auto-nav to home |
| S02 | Language Selection | Not Started | Placeholder |
| S03-S05 | Onboarding (3-step) | Complete | PageView + dots + skip |
| S06 | Login | Complete | Email + password + biometric mock |
| S07 | Sign Up | Complete | 4-field form, mock submit |
| S08 | Email Verification | Complete | Mock "check inbox" + resend |
| S09 | Forgot Password | Complete | Email field → success state |
| T01 | Dashboard / Home | Complete | Gradient header, skills, community, opportunities |
| T02 | Profile View | Complete | Stats, bio, skill list, test history |
| T03 | Profile Edit | Complete | Pre-filled form, mock save, delete dialog |
| T04 | Skill Detail | Complete | Circular progress, level breakdown, test history |
| T05 | Test List | Complete | Category filter + test cards |
| T06 | Test Detail | Complete | Info tiles, instructions, start CTA |
| T07 | Test In Progress | Complete | Q&A flow, timer, progress bar, exit dialog |
| T08 | Test Results | Complete | Score circle, level badge, cert CTA |
| T09 | Test History | Complete | Results list with retake link |
| T10 | Certificate View | Complete | Gold-bordered cert, share/download mock |
| T11 | Job Search | Complete | Search + category filter chips + job list |
| T12 | Job Filters | Complete | Multi-select: location, category, contract |
| T13 | Job Detail | Complete | Full listing, requirements, sticky apply |
| T14 | Application Confirm | Complete | Success screen with navigation CTAs |
| T15 | My Applications | Complete | Status badges: Sent/Viewed/Interview/Accepted/Rejected |
| T16 | Community Feed | Complete | Feed tab + Groups tab (WhatsApp list) |
| T17 | Community Post | Complete | Full post + comments + like toggle |
| T18 | WhatsApp Groups | Complete | Embedded in Community Feed Groups tab |
| T19 | Messages List | Complete | Conversations list with unread badges |
| T20 | Message Thread | Complete | Chat bubbles, live send, date separators |
| T21 | Notifications | Complete | All types, mark-read, tap-to-navigate |
| T22 | Settings | Complete | Profile link, lang toggle POC, logout |
| T23 | Wallet | Complete | Balance card, quick-buy, recent txns |
| T24 | Payment Checkout | Complete | Amount + method select, mock confirm |
| T25 | Transaction History | Complete | Full txn list with status badges |

## Recruiter App Screens (Phase 3)

| Screen ID | Screen | Status | Notes |
|-----------|--------|--------|-------|
| R01 | Dashboard | Not Started | Placeholder |
| R02 | Talent Search | Not Started | |
| R03 | Search Results | Not Started | |
| R04 | Talent Profile | Not Started | |
| R05-R08 | Job Posting Flow | Not Started | 4 screens |
| R09 | My Listings | Not Started | |
| R10 | Listing Detail | Not Started | |
| R11 | Candidate List | Not Started | |
| R12 | Candidate Detail | Not Started | |
| R13 | Schedule Interview | Not Started | |
| R14 | Messages List | Not Started | |
| R15 | Message Thread | Not Started | |
| R16 | Favorites | Not Started | |
| R17 | Analytics | Not Started | |
| R18 | Settings | Not Started | |
| R19 | Company Profile | Not Started | |
| R20 | Notifications | Not Started | |
| R21 | Subscription | Not Started | |

## Polish (Phase 4)

| Feature | Status | Notes |
|---------|--------|-------|
| Hero animations | Not Started | |
| Loading skeletons | Not Started | |
| Progress bar animations | Not Started | |
| Screen transitions | Not Started | |
| Language toggle POC | Not Started | |
| APK generation | In Progress | Debug APKs built and installed |
