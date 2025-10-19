# StudyTrack iOS App

StudyTrack is a SwiftUI-based productivity companion designed for university and high school students. It helps you plan and measure your study habits across degrees, manage tasks, review Magister homework, pull events from Google Calendar, and stay focused with automation tools.

## Features

- **Smart study timer** – Track focused sessions per degree with manual logging and automatic streak tracking.
- **Degree dashboards** – Monitor weekly progress goals for each degree and review historical notes for the next session.
- **Tasks and agenda** – Create checklists, attach tasks to specific degrees, and build a personal study agenda. Import Google Calendar events via ICS feeds and schedule reminders.
- **Magister integration** – Link a Magister account (mock service in this demo) and fetch homework and agenda assignments in one tap.
- **Focus and wellness** – Enable focus automation that shields distracting apps (via Screen Time APIs), silences notifications, and surfaces a Live Activity with session progress.
- **Streaks and motivation** – Keep daily momentum with streak tracking and week views.

## Architecture

The project follows a lightweight MVVM approach:

- `Models/` contains simple codable entities for degrees, tasks, agenda events, and Magister homework.
- `Services/` provides local persistence, API placeholders (Magister, Google Calendar), notification scheduling, focus automation, and streak logic.
- `ViewModels/` orchestrate business rules for each tab using `@MainActor` state containers.
- `Views/` are SwiftUI screens composed into a `TabView` driven by dependency-injected view models.

The Xcode project lives inside `StudyTrack/StudyTrack.xcodeproj`. Open the workspace in Xcode 15 or newer, select the *StudyTrack* scheme, and run on an iOS 16+ simulator.

## Next steps

- Wire the Magister and Google Calendar services to real network APIs (OAuth + REST calls).
- Expand Focus Mode integration with DeviceActivity report scheduling for automatic session blocking.
- Persist data with Core Data or CloudKit for multi-device sync.
- Add widgets and Apple Watch companions for quick logging.

## Requirements

- macOS with Xcode 15 or newer.
- iOS 16.0 or higher target devices.

