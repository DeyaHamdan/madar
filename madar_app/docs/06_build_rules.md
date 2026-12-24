# Madar — Build Rules for AI Agent

## Main Rule

Build the app from scratch in a clean Flutter project, but use the provided documents as the source of truth.

Read before coding:
- 01_vision.md
- 02_product_interpretation.md
- 03_deep_design_analysis.md
- 04_architecture_blueprint.md
- 05_figma_reference.md

## Technical Rules

- Flutter + Dart
- Material 3
- GoRouter for navigation
- Riverpod for state management
- Mock data only
- No backend
- No real authentication
- No real payment processing
- No real map API
- No real drone telemetry

## Architecture Rules

Follow the architecture from architecture_blueprint.md:
- core
- data
- domain
- features
- router
- providers

Preserve domain boundaries for future:
- user mobile app
- user web app
- provider dashboard
- authority dashboard

## Quality Rules

- No screen file should exceed 300 lines.
- Use reusable widgets.
- Use centralized design tokens.
- Do not hardcode colors in screens.
- Do not hardcode text styles in screens.
- Do not build the whole app in one giant file.
- Run flutter analyze after every phase.
- Report changed files after every phase.

## Visual Matching Rules

The Figma/PDF design is the visual source of truth.

Each screen should match:
- screen structure
- spacing
- typography
- colors
- button shapes
- card shapes
- shadows
- status colors
- navigation behavior

## Build Phases

Phase 0:
Foundation, architecture, theme, router, models, mock data, reusable widgets, placeholder screens.

Phase 1:
Splash, onboarding, auth, verification, password flows.

Phase 2:
Main shell and dashboard.

Phase 3:
Request mission flow.

Phase 4:
Provider details, confirm request, request submitted.

Phase 5:
Mission status lifecycle, payment, tracking, completed rating.

Phase 6:
History, notifications, profile, support, about.

Phase 7:
Final Figma matching pass.

Phase 8:
Analyze, cleanup, performance, demo readiness.