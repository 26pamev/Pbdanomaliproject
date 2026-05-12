# Firestore Security Specification for Strategic Command App

## 1. Data Invariants
- Each user can only manage their own profile.
- Reports are publicly readable by authenticated users (or restricted to project).
- Reports are immutable by users (system writes only).

## 2. The "Dirty Dozen" Payloads (Examples)
1. Write to another user's profile: `PATCH /users/otherUserId { data }` -> Denied
2. Inject ghost field in user profile: `POST /users/myId { ..., isAdmin: true }` -> Denied
3. ... (will expand in test runner)

## 3. Test Runner (Conceptual)
`firestore.rules.test.ts` to be implemented.
