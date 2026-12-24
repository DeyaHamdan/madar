# Madar - Product Interpretation

Based on the `deep_design_analysis.md` and the core startup engineering principles, the following artifacts interpret the design into a strict product blueprint.

---

## 1. Product Brief

**Core Problem**: Requesting and contracting licensed drone services in Jordan is currently a disjointed, manual, and untracked experience.
**Core Value**: A trusted, regulated marketplace that provides a single point of access for users to request, schedule, and track drone missions with licensed providers.
**Target User (Phase 1)**: Individuals or businesses needing drone services (e.g., aerial photography, site inspection) but who do not operate drones themselves.
**Long-term Vision**: A complete ecosystem seamlessly connecting demand (users), supply (licensed providers/operators), and oversight (authorities).

---

## 2. Strict MVP Definition

The Phase 1 Mobile MVP strictly connects demand to supply without over-engineering backend complexity.
*   **Authentication**: Secure Phone/Email signup and login.
*   **Marketplace (Request Engine)**: A linear 5-step flow to select Category, Date/Time, Location, Licensed Provider, and Confirm.
*   **Contextual Dashboard**: A home screen that dynamically shifts from "Start Request" (idle state) to "Active Mission Overview" based on status.
*   **Live Tracking (Visual MVP)**: A map-based tracking view utilizing mock telemetry and placeholder logic to establish visual completeness and user trust, without requiring real-time drone hardware integration yet.
*   **Mission & Payment Tracker**: Clear state progression for operations (Draft -> Submitted -> Pending Review -> Approved -> Scheduled -> Active -> Completed / Rejected) and payment visibility (displaying invoice reference, payment state, and settlement readiness).
*   **User Profile Basics**: Editing personal contact info and viewing a simplified history list.

---

## 3. Non-MVP Scope

Features explicitly excluded from the first release to maintain execution speed and product focus:
*   **Real-time Hardware Telemetry**: Live drone data streams (deferred to future phases; handled via Visual MVP now).
*   **In-app Payment Processing**: While the app strictly tracks invoice references and payment states, the actual execution of transaction holds and credit card clearing is executed externally.
*   **Complex Quoting Engine**: Dynamic price calculation based on geofence size or exact duration.
*   **Provider & Authority Dashboards**: Deferred to Phase 2/3 Web platforms.
*   **Heavy Onboarding**: The 6-step pre-signup walkthrough will be condensed to minimize drop-off.
*   **Advanced Settings**: Biometric auth and granular notification preferences.

---

## 4. Product Risks

*   **Offline Transaction Leakage**: Users and providers might use the platform for discovery but complete the transaction and data delivery offline.
*   **Booking Concurrency**: Race conditions where multiple users request the same provider for the same time slot before the provider can accept or reject.
*   **Trust in Mock Data**: If the "Visual MVP" live tracking behaves erratically or breaks illusion, it will severely damage user trust in the platform's reliability.
*   **Empty Supply Pool**: If the "Find a Provider" list is empty in a given region, the user's journey hits a fatal dead end.

---

## 5. Assumptions

*   **Provider Onboarding**: We assume providers will be manually onboarded or managed via a separate internal admin panel initially, as there is no provider-app in Phase 1.
*   **Pricing**: We assume pricing negotiations or flat fees are handled outside the strict mobile flow, as the app currently lacks a dynamic per-hour cost calculator.
*   **Data Delivery**: We assume heavy mission results (e.g., 4K video, topographical maps) will be delivered to the user via an external secure web link rather than downloaded directly into local mobile storage.

---

## 6. Domain Model Draft

To preserve ecosystem boundaries and allow for future expansion, the core entities must be strictly domain-separated from day one:
*   **User**: The requesting entity (Demand side). Owns Profile and Mission Request History.
*   **Provider**: The licensed business entity (Supply side). Owns Service Catalog and Pricing.
*   **Operator**: The physical drone pilot employed/assigned by the Provider.
*   **Drone**: The physical hardware asset.
*   **Mission Request**: The core lifecycle object. Contains Category, Schedule, Location, and User/Provider foreign keys.
    *   *Lifecycle States*: Draft -> Submitted -> Pending Review -> Approved -> Scheduled -> Active -> Completed / Rejected.
*   **Payment**: Tracks the financial lifecycle linked to the Mission Request. Includes `invoice_reference`, `payment_state`, and `settlement_readiness`.
*   **Tracking Session**: The telemetry event stream (mocked for Phase 1 MVP).

---

## 7. Feature Priority Order

Implementation must proceed in this exact sequence to ensure foundational stability before visual complexity:

### Phase 1 Foundation
1.  **Core Architecture & State**: Setup Riverpod, GoRouter, and a modular domain-driven folder structure.
2.  **Auth & Entry**: Simplified secure entry (Login/Signup).

### Phase 1 Core Features
3.  **Contextual Dashboard**: The state-driven home screen logic (Idle vs. Active).
4.  **Service Request Engine (5 Steps)**: The primary marketplace conversion funnel.
5.  **Mission Tracking (Visual MVP) & Payments**: The trust-building map view, mission lifecycle progression, and payment state visibility.
6.  **Profile & Basic History**: Essential user record-keeping.

### Phase 1 Polish
7.  **Human Polish Layer**: Final application of premium typography, generous spacing, smooth micro-interactions, and realistic empty states.
