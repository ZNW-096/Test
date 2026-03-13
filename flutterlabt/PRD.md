# Product Requirements Document (PRD)
## Class Check-in MVP

## Problem Statement
University classes often rely on manual attendance and unstructured post-class feedback. This causes slow administrative processing, poor data quality, and limited insight into student learning experience. The MVP should provide a simple mobile workflow for students to check in at class start and submit reflection at class end, while storing records locally on device.

## Target User
- Primary user: University students attending scheduled classes.
- Secondary stakeholder: Instructors who provide in-class QR codes and review participation/reflection outcomes (outside current MVP app scope).

## Feature List
- Home class selection screen:
  - Shows a list of classes and instructors.
  - Each class card has two actions: `Check-in` and `Check-out`.
- Check-in flow:
  - Start check-in action records timestamp and mock GPS.
  - QR scanner placeholder section supports simulated scan.
  - Form captures previous topic, expected topic, and mood (1-5).
  - Submission saves data locally and returns to Home.
- Finish class flow:
  - Finish action records timestamp and mock GPS.
  - QR scanner placeholder section supports simulated scan.
  - Reflection form captures learned topic and class feedback.
  - Submission saves data locally and returns to Home.
- Local persistence:
  - SQLite database initialized once via singleton service.
  - Data stored in `checkins` and `class_completions` tables.

## User Flow
1. Student opens app and lands on Home screen.
2. Student selects a class card action:
   - `Check-in` for start-of-class attendance.
   - `Check-out` for end-of-class completion/reflection.
3. Student presses start button on selected screen:
   - Check-in: `Start Check-in`.
   - Finish class: `Finish Class`.
4. System records timestamp (`DateTime.now()`) and mock GPS (`14.072`, `100.607`).
5. Student performs QR scan using placeholder simulated scan control.
6. Student fills required form inputs.
7. Student submits:
   - Check-in: saves row to `checkins`.
   - Finish class: saves row to `class_completions`.
8. App shows success SnackBar and navigates back to Home.

## Data Fields
### Table: `checkins`
- `id` INTEGER PRIMARY KEY AUTOINCREMENT
- `className` TEXT
- `timestamp` TEXT
- `latitude` REAL
- `longitude` REAL
- `previousTopic` TEXT
- `expectedTopic` TEXT
- `mood` INTEGER

### Table: `class_completions`
- `id` INTEGER PRIMARY KEY AUTOINCREMENT
- `className` TEXT
- `timestamp` TEXT
- `latitude` REAL
- `longitude` REAL
- `learnedToday` TEXT
- `feedback` TEXT

## Tech Stack
- Framework: Flutter (Dart)
- UI pattern: Reusable atoms/molecules and feature-based screens
- Local database: SQLite via `sqflite`
- Path utilities: `path`
- Navigation: `Navigator.push` / `Navigator.pop`
- State management: Local `StatefulWidget` state (MVP)

## MVP Scope and Constraints
- Uses mock GPS and simulated QR behavior (no camera/GPS hardware integration yet).
- No backend sync, authentication, or cloud analytics in this phase.
- Focus on simple, readable code and reliable local data capture.
