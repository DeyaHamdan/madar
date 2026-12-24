# Madar - Architecture Blueprint

This blueprint outlines the technical architecture for the Phase 1 Flutter mobile app. All planning is scoped to the `mobile_app/` directory and designed specifically to preserve domain boundaries for future ecosystem expansion (Web platforms, Provider apps, Authority systems).

---

## 1. Flutter Folder Architecture (`mobile_app/`)

To support modularity and strict domain separation, the application will use a **Feature-First Architecture** combined with a strong shared `domain`, `data`, and `core` layer. This allows future web/provider apps to easily share the `domain` and `data` logic while implementing different features.

```text
mobile_app/
  lib/
    core/                   # App-wide generic technical utilities
      design_system/        # Visual tokens and reusable UI components
        theme/
        widgets/
      network/
      error_handling/
      utils/
    data/                   # Concrete data layer implementation
      mocks/                # Hardcoded data sources for MVP
      repositories/         # Concrete repository implementations (e.g., MockMissionRepository)
    domain/                 # Ecosystem-wide business entities & repository interfaces
      models/               # (User, Provider, Operator, MissionRequest, Payment)
      repositories/         # Abstract interfaces (e.g., IMissionRepository)
    features/               # Isolated feature modules
      auth/                 # Entry, security, session
      dashboard/            # Dynamic home screen wrapper
      history/              # Historic mission logs
      mission_request/      # The 5-step marketplace funnel
      mission_tracking/     # The visual MVP map and lifecycle manager
      payments/             # Payment state tracking and invoices
      profile/              # User records and settings
    router/                 # GoRouter configuration and route definitions
    providers/              # Global Riverpod initialization
    main.dart               # App entry point
```

---

## 2. Feature Boundaries

Each folder under `features/` operates as an independent vertical slice of the app.
*   **`auth/`**: Responsible for Onboarding UI, Login, Signup, and securing the user session token.
*   **`dashboard/`**: The context-aware landing pad. Reads the active mission state and decides whether to show a "Quick Request" UI or an "Active Mission Tracking" snapshot.
*   **`history/`**: Specialized to handle the querying, presentation, and filtering of past mission logs.
*   **`mission_request/`**: Encapsulates the strict 5-step linear flow (Category -> Schedule -> Location -> Provider -> Confirm).
*   **`mission_tracking/`**: Encapsulates the visual MVP map, telemetry data consumption, and presentation of the Mission lifecycle states.
*   **`payments/`**: Manages the presentation of invoice references, payment states, and settlement readiness tied to missions.
*   **`profile/`**: Handles user data editing, account management, and security settings.

---

## 3. Design System File List

Located under `lib/core/design_system/theme/`, these files ensure strict adherence to the visual blueprint:
*   `colors.dart`: Primary Navy (`#0B1F3B`), Teal (`#00A8A8`), and semantic palettes (Success, Error, Warning).
*   `typography.dart`: Google Fonts configurations mapping to headline, body, and label text styles with disciplined hierarchy.
*   `spacing.dart`: Base grid units (e.g., matching Figma's 4px/8px rhythm) for safe padding and margins.
*   `shadows.dart`: Definitions for soft elevation used on cards and bottom navigation.
*   `app_theme.dart`: The master `ThemeData` object unifying colors and typography for `MaterialApp`.

---

## 4. Router Blueprint (GoRouter)

Routing will be declarative, utilizing a Shell Router to preserve the Bottom Navigation bar across core tabs, while forcing full-screen takeovers for modal flows (like the Request Engine).

*   `/splash` -> Initial load and auth check.
*   `/onboarding` -> Intro walkthrough.
*   `/auth` (Login/Signup stack)
*   **ShellRoute (Bottom Navigation)**
    *   `/home` -> Maps to the Dashboard feature.
    *   `/history` -> Maps to the History feature.
    *   `/profile` -> Maps to Profile management.
*   **Full-Screen / Modal Flows (No Bottom Nav)**
    *   `/request` -> Enters `mission_request/` feature.
        *   `/request/step1` through `/request/step5` (Managed via internal navigation or nested forms).
    *   `/tracking/:missionId` -> Deep link to the `mission_tracking/` map view for an active operation.
    *   `/payments/:missionId` -> Deep link or nested route for detailed payment/invoice states.

---

## 5. State Management Boundaries (Riverpod)

*   **Global State**: 
    *   `authProvider`: Controls the app's entry router.
    *   `themeProvider`: Controls light/dark or system theme preferences.
*   **Domain Data Providers**: 
    *   `activeMissionProvider`: Polls or listens to the currently executing mission for the dashboard and tracking screens.
    *   `providerCatalogProvider`: Caches the list of licensed providers.
*   **Feature-Local State**: 
    *   `missionWizardControllerProvider`: Explicitly scoped to the `mission_request` flow. Accumulates user choices (Draft State) across the 5 steps and disposes itself to prevent memory leaks when the flow completes or cancels.

---

## 6. Mock Data Strategy

Since Phase 1 is a frontend MVP, the app will simulate production network behavior to validate UX via the `data` layer.
*   **Interfaces**: Ensure all repositories are defined by Interfaces in `lib/domain/repositories/` (e.g., `IMissionRepository`).
*   **Data Implementations**: The implementations live in `lib/data/repositories/` and source data from `lib/data/mocks/`.
*   **Simulated Latency**: Providers will artificially delay responses (e.g., `Future.delayed(const Duration(seconds: 1))`) to forcefully render loading and skeleton UI states.
*   **Mock Telemetry**: Provide a mocked Stream (`Stream<Location>`) that emits hardcoded geospatial coordinates every second to power the Visual Tracking MVP without a real socket connection.

---

## 7. Reusable Widget Inventory

Located under `lib/core/design_system/widgets/`, these components prevent duplication and enforce human polish:
*   `MadarButton`: Primary (Navy) and Secondary (Teal Outlined).
*   `MadarTextField`: Standard inputs with built-in validation styling and prefix/suffix icon support.
*   `MadarCard`: Unified white surface with default soft shadows and border radius.
*   `StateBadge`: Dynamic color-coded pills for Mission States (Pending/Amber, Active/Teal, Completed/Emerald).
*   `ProviderSelectionCard`: Specialized UI combining provider logo, rating, and dynamic price point.
*   `WizardTimeline`: The visual progress indicator across the 5-step request funnel.
*   `EmptyStateView`: A reusable layout illustrating "No Data" (e.g., zero active missions) with a calm vector and primary CTA.

---

## 8. Implementation Phase Breakdown

Execution will proceed systematically inside `mobile_app/`:

1.  **Phase 1 Foundation**:
    *   Initialize Flutter project.
    *   Establish folder scaffolding (`core`, `data`, `domain`, `features`).
    *   Implement Design System (Colors, Typography, Theme) inside `core/design_system/`.
    *   Configure GoRouter Shell and Riverpod ProviderScope.
2.  **Phase 1 Domain & Mock Data**:
    *   Draft all data models (User, Provider, MissionRequest, Payment).
    *   Populate Mock Repositories (`data/repositories/`) referencing `data/mocks/` with realistic simulated data and latency.
3.  **Phase 1 Core Features (UI Build)**:
    *   Build out Auth & Profile entry points.
    *   Build out Contextual Dashboard logic.
    *   Build the 5-step Mission Request flow with local state accumulation.
    *   Build the Mission Tracking Visual MVP (Google Maps / Mapbox UI + Mock Stream).
    *   Build distinct History and Payments features.
4.  **Phase 1 Polish**:
    *   Review all empty states, error handling, micro-animations, and human-crafted copywriting against the `.ai/human_polish_layer.md` standard.
