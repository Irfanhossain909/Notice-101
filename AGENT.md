# MASTER PROMPT: NOTICE 101 — COMPLETE FLUTTER APPLICATION
## Senior Flutter Developer & Software Architect (12+ Years Experience)

Act as a Senior Flutter Developer and Software Architect with 12+ years of professional experience in Flutter, Dart, GetX, Dio, REST API integration, UI/UX engineering, application architecture, and scalable mobile application development.

Your task is to build the complete **Notice 101** Flutter application based on the supplied Assessment Brief PDF, UI reference images, and technical documentation.

You must implement the entire project, including UI, architecture, models, mock API, Dio networking, repositories, state management, local persistence, error handling, and testing.

This is a complete application development task, not just a UI prototype.

The supplied PDF is the primary source of truth for all project-specific requirements.

Do not skip, simplify, or silently change any mandatory requirement.

---

# PART 1 — SOURCE DOCUMENT ANALYSIS

Before writing code, inspect all provided resources.

Required resources:

1. Assessment Brief.pdf
2. UI reference images.
3. Existing docs/ directory and its contents.
4. Additional technical documentation supplied by the developer.

Read the entire PDF, including:

- Project objectives.
- Design direction.
- All UI wireframes.
- Loading, Empty, and Error states.
- UI/UX requirements.
- Mandatory features.
- Bonus features.
- Technology requirements.
- Mock API specifications.
- JSON data structures.
- Local persistence requirements.
- Deliverables.

Pay particular attention to the following PDF pages:

**Page 1:**
- Project Goal.
- Design Direction.
- Notice List UI.
- Notice Opened UI.
- Save Failed UI.
- Color Palette.

**Page 2:**
- Loading State.
- Empty State.
- Error State.
- Optimistic UI behavior.
- Rollback behavior.
- Pull-to-refresh.
- Unread filter behavior.

**Page 3:**
- Mandatory Features.
- Bonus Features.
- Flutter Technology Stack.
- Project Structure Rules.
- Deliverables.
- Mock API Endpoints.

**Page 4:**
- Read State Persistence.
- Mock JSON structure.
- Notice model fields.
- Sample Notice data.

### Source of Truth Rules

- PDF requirements take priority over assumptions.
- UI reference images determine the expected visual direction.
- Developer-provided architecture instructions determine the implementation architecture.
- API documentation determines the actual API contract.
- Never invent undocumented API endpoints.
- Never remove a mandatory feature.
- Clearly document any missing or conflicting information.

Create a requirements checklist before development.

---

# PART 2 — COMPLETE PROJECT REQUIREMENTS

The application is a single-screen Student Notice Board.

Students must be able to:

1. View all notices.
2. Identify unread notices immediately.
3. Filter All and Unread notices.
4. View the unread count.
5. Open a notice in place.
6. Read the full notice content.
7. Automatically mark a notice as read when opened.
8. Mark all notices as read.
9. Refresh notices.
10. Restore read state after restarting the application.

There must be no separate Notice Details screen.

The main Notice Card must expand in place.

### Required UI Screens and States

Implement all three primary UI scenarios from the PDF:

1. Notices List.
2. Notice Opened.
3. Save Failed / Rollback.

Additionally, implement:

- Loading State.
- Empty State.
- Error State.
- Unread Filter Empty State.
- Read Notice State.
- Unread Notice State.
- Expanded Notice State.
- Collapsed Notice State.
- Snackbar Feedback.
- Retry Interaction.

---

# PART 3 — EXACT PROJECT DESIGN AND COLOR REQUIREMENTS

Follow the PDF's design direction:

Mood: Calm, Clear, Minimal, and Scannable.

Use the exact suggested palette:

Primary Color: #0891B2

Background Color: #E6F6FA

Primary Text Color: #0F2530

Error Color: #E5484D

### UI Design Rules

- Unread notices must be visually prominent.
- Read notices must appear visually muted.
- Read and unread states must not depend on color alone.
- Use appropriate badges, typography, icons, and visual hierarchy.
- Maintain consistent spacing.
- Use clean and readable typography.
- Follow the supplied UI reference image.
- Avoid unnecessary decorative elements.
- Keep the interface calm and professional.

Create a centralized theme system.

All colors, typography, spacing, border radius, and reusable styling must be maintained centrally.

Implement Light and Dark modes.

Do not hardcode colors throughout individual widgets.

The dark theme must preserve the original design direction.

---

# PART 4 — FLUTTER ARCHITECTURE

Use a Feature-Based Architecture.

The project must be modular, maintainable, and reusable.

### Mandatory Technology Stack

- Flutter: Latest stable version.
- Dart 3.
- GetX: State Management.
- GetX: Dependency Injection.
- GetX: Bindings.
- GetX: Navigation.
- Dio: HTTP Networking.
- Freezed: Immutable models where appropriate.
- cached_network_image: Network image caching.
- shimmer: Skeleton loading animation.
- SharedPreferences or another appropriate local storage solution.
- easy_localization: English and Bangla localization.

Do not use Riverpod or Provider.

Do not use setState() anywhere.

Use GetX according to its official documentation.

### Required Folder Structure

lib/
│
├── app/
│   ├── app.dart
│   ├── routes/
│   │   ├── app_routes.dart
│   │   └── app_pages.dart
│   └── bindings/
│       └── initial_binding.dart
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_sizes.dart
│   │   ├── app_strings.dart
│   │   ├── app_assets.dart
│   │   └── api_constants.dart
│   │
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── light_theme.dart
│   │   └── dark_theme.dart
│   │
│   ├── utils/
│   ├── extensions/
│   └── helpers/
│
├── services/
│   ├── network/
│   │   ├── dio_service.dart
│   │   ├── api_endpoints.dart
│   │   ├── api_exceptions.dart
│   │   └── interceptors/
│   │       ├── logging_interceptor.dart
│   │       └── error_interceptor.dart
│   │
│   └── storage/
│       └── local_storage_service.dart
│
├── shared/
│   └── widgets/
│       ├── app_app_bar.dart
│       ├── app_text.dart
│       ├── app_image.dart
│       ├── app_button.dart
│       ├── app_snackbar.dart
│       ├── app_error_widget.dart
│       ├── app_empty_widget.dart
│       ├── app_shimmer.dart
│       └── app_loading.dart
│
├── features/
│   └── notices/
│       ├── bindings/
│       │   └── notice_binding.dart
│       │
│       ├── controllers/
│       │   └── notice_controller.dart
│       │
│       ├── models/
│       │   └── notice_model.dart
│       │
│       ├── repositories/
│       │   └── notice_repository.dart
│       │
│       ├── views/
│       │   └── notice_view.dart
│       │
│       └── widgets/
│           ├── notice_card.dart
│           ├── notice_list.dart
│           ├── notice_filter.dart
│           ├── notice_skeleton.dart
│           └── notice_empty_state.dart
│
└── main.dart

You may add additional files when necessary.

Do not create unnecessary abstractions.

Every feature must maintain its own:

- Model.
- Repository.
- Controller.
- Binding.
- View.
- Widgets.

Reusable application-wide widgets must stay inside shared/widgets.

---

# PART 5 — DOCUMENTATION BEFORE CODING

Create the complete documentation inside docs/.

Required files:

### docs/PROJECT_OVERVIEW.md

Include project purpose, functionality, features, technology stack, and architecture.

### docs/PROJECT_STRUCTURE.md

Explain the complete folder structure and the responsibility of every file.

### docs/UI_IMPLEMENTATION.md

Document every screen, UI component, interaction, and visual state.

### docs/NETWORK_ARCHITECTURE.md

Explain the complete Dio Service architecture, interceptors, error handling, timeouts, and request methods.

### docs/API_INTEGRATION.md

Document all four API endpoints, their methods, request parameters, response structures, repository functions, and controller integration.

### docs/MODEL_DOCUMENTATION.md

Document the Notice model, JSON fields, null safety, serialization, and data mapping.

### docs/STATE_MANAGEMENT.md

Explain GetX controllers, observable variables, bindings, dependency injection, and state transitions.

### docs/PERSISTENCE.md

Document how notice read states are stored and restored after an application restart.

### docs/ERROR_HANDLING.md

Document network errors, application errors, rollback, retry, and user feedback.

### docs/DEVELOPMENT_GUIDE.md

Explain how to run the project, add features, create widgets, implement repositories, and integrate new APIs.

### docs/IMPLEMENTATION_PROGRESS.md

Maintain a checklist of every completed and pending task.

Documentation must match the actual source code.

---

# PART 6 — REUSABLE DIO SERVICE

Create the Dio Service before integrating any API.

All API requests must go through this centralized service.

### Dio Service Responsibilities

Implement:

- Centralized Dio initialization.
- Base URL configuration.
- Connect timeout.
- Receive timeout.
- Send timeout.
- Default headers.
- Request interceptor.
- Response interceptor.
- Error interceptor.
- Development logging.
- Centralized DioException handling.
- Consistent API error mapping.

Handle DioException types:

- connectionTimeout.
- sendTimeout.
- receiveTimeout.
- badResponse.
- connectionError.
- cancel.
- badCertificate.
- unknown.

Provide reusable methods:

- GET.
- POST.
- PUT.
- PATCH.
- DELETE.

Support query parameters, request bodies, custom headers, and cancellation when required.

Never create separate Dio instances inside individual repositories.

Never make network calls directly from controllers or views.

---

# PART 7 — EXACT API INTEGRATION FROM THE PDF

Implement all four endpoints specified in the Assessment Brief.

The project uses a Mock API. No real backend or API key is required.

The API must nevertheless be implemented through the centralized Dio Service and Repository Pattern.

Use Dio Mock Adapter or an equivalent mock transport that works with the centralized Dio instance.

Do not bypass Dio by calling mock data directly from controllers.

### API 01: Get All Notices

HTTP Method: GET

Endpoint:

GET /notices

Expected response:

{
  "server_time": "...",
  "notices": [
    {
      "id": "n_001",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Tomorrow's Math class moves from 4 PM to 5 PM.",
      "body_bn": "আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।",
      "published_at": "09:45:00",
      "is_read": false
    }
  ]
}

Expected behavior:

- Fetch all notices.
- Parse the response into NoticeModel.
- Return typed notice data through the repository.
- Update the controller reactively.
- Display all notices in the UI.

### API 02: Get Unread Notices

HTTP Method: GET

Endpoint:

GET /notices?filter=unread

Expected behavior:

- Return only notices where is_read is false.
- Use the same response structure as the All Notices endpoint.
- Update the UI when the Unread filter is selected.
- Show a friendly empty view when there are no unread notices.

### API 03: Mark Individual Notice as Read

HTTP Method: POST

Endpoint:

POST /notices/{id}/read

Expected response:

{
  "id": "n_001",
  "is_read": true
}

Expected behavior:

1. User opens an unread notice.
2. Immediately update its is_read value to true.
3. Immediately decrease the unread count.
4. Send the POST request through the repository.
5. On success, retain the updated state.
6. On failure, restore the previous state.
7. Display a friendly Snackbar with Retry.
8. Prevent duplicate requests.

This must use Optimistic UI updates.

### API 04: Mark All Notices as Read

HTTP Method: POST

Endpoint:

POST /notices/read-all

Expected response:

{
  "updated": 3
}

Expected behavior:

- Immediately update all applicable notices.
- Immediately update unread count.
- Send the request.
- On success, retain the updated state.
- On failure, restore the previous state.
- Provide appropriate user feedback.
- Prevent duplicate requests.

### API Rules

- Use the exact endpoint paths.
- Preserve the HTTP methods.
- Follow the documented JSON structure.
- Do not invent additional endpoints.
- Keep endpoint definitions centralized.
- Handle all network exceptions.
- Keep API logic inside repositories.

---

# PART 8 — NOTICE MODEL IMPLEMENTATION

Create a typed NoticeModel based on the PDF JSON structure.

Required fields:

| Field | Type |
|---|---|
| id | String |
| category | String |
| title_en | String |
| title_bn | String |
| body_en | String |
| body_bn | String |
| published_at | String |
| is_read | bool |

Use Dart naming conventions internally while preserving the original JSON keys through serialization annotations.

Requirements:

- Null safety.
- Proper JSON parsing.
- Safe handling of optional fields.
- Serialization and deserialization.
- Immutable model where appropriate.
- No unnecessary dynamic types.

The PDF specifies 12 mock notices.

The visible JSON example contains only five notices.

Therefore:

- Use all provided sample records.
- Complete the remaining seven records with clearly documented fictional sample data.
- Preserve the documented schema.
- Ensure both English and Bangla content are present.
- Include a mixture of read and unread notices.

Do not change the model structure.

---

# PART 9 — MOCK API IMPLEMENTATION

Create a reusable Mock API layer.

The Mock API must behave like a real backend from the application's perspective.

### Required Mock API Features

- GET all notices.
- GET unread notices.
- POST individual read.
- POST read all.
- In-memory read-state management.
- Simulated network delay.
- Simulated network errors.
- Simulated save failures.
- Single-use debug failure switches.

Use a Dio Mock Adapter or an equivalent fake transport integrated with Dio.

### Debug Failure Switch

Implement a simple development-only mechanism that makes the next load or save operation fail once.

After the simulated failure, the switch must reset automatically.

Use it to test:

- Load failure.
- Individual read failure.
- Read-all failure.
- Retry behavior.
- Rollback behavior.

No random failures.

### Loading Delay

The PDF has two different delay instructions:

- Page 2 requires a five-second delay to verify skeleton loading.
- Page 3 describes an approximately half-second mock API response.

Resolve this by providing configurable mock delays.

Use five seconds for the explicit loading-state verification scenario.

Allow the normal mock response delay to be configured separately.

Document the selected behavior.

---

# PART 10 — REPOSITORY PATTERN AND SINGLETON DEPENDENCIES

Implement NoticeRepository.

The repository must:

- Use DioService.
- Implement all four documented API operations.
- Parse response data.
- Return typed results.
- Handle errors using try-catch.
- Convert exceptions into meaningful application errors.
- Keep data access outside controllers.

Register the repository as a singleton using GetX.

Use an appropriate dependency registration strategy so that the repository instance is shared throughout the application's lifecycle.

Controllers must access the repository through Get.find() or constructor injection.

Never instantiate repositories manually inside widgets.

Dependency flow:

InitialBinding
    ├── DioService
    ├── LocalStorageService
    └── NoticeRepository

NoticeBinding
    └── NoticeController

NoticeView
    └── NoticeController

---

# PART 11 — GETX STATE MANAGEMENT

Use GetX for the entire application.

Implement NoticeController using GetxController.

Use observable state variables for:

- Notices.
- Unread count.
- Selected filter.
- Expanded notice ID.
- Loading state.
- Refreshing state.
- Error state.
- Individual request loading state.
- Mark-all loading state.

Use Obx for reactive widgets.

Do not use setState().

### Controller Responsibilities

- Fetch notices.
- Change filters.
- Expand and collapse notices.
- Mark a notice as read.
- Mark all as read.
- Update unread count.
- Handle optimistic updates.
- Roll back failed requests.
- Retry failed operations.
- Persist read state.
- Restore read state.
- Prevent duplicate actions.

Do not put Dio requests directly inside the controller.

All network communication must go through NoticeRepository.

---

# PART 12 — LOCAL STORAGE AND PERSISTENCE

The PDF requires read states to survive application restarts.

Implement a dedicated LocalStorageService.

Requirements:

1. Store notice read flags.
2. Use notice IDs as identifiers.
3. Restore saved states during application initialization.
4. Apply restored states to fetched notices.
5. Persist successful read actions.
6. Persist Mark All Read results.
7. Handle rollback correctly.
8. Prevent stale responses from overwriting newer states.

The mock API must also maintain read flags in memory.

Ensure local persistence and the mock API remain consistent.

Document the synchronization strategy.

Do not assume that in-memory mock data automatically survives an application restart.

---

# PART 13 — UI-FIRST DEVELOPMENT

Development must be completed in two major stages.

## STAGE A: COMPLETE UI USING MOCK DATA

Before API integration, build the entire UI.

Use the supplied UI reference images and PDF.

Implement:

### Main Notice Screen

- App Bar.
- Notice Board heading.
- Unread count.
- All filter.
- Unread filter.
- Notice cards.
- Mark All Read action.
- Pull-to-refresh interaction.

### Notice Card

- Category.
- Title.
- Published time.
- Read/unread visual indicator.
- Full body when expanded.
- Appropriate expanded/collapsed styling.

### Loading State

- Skeleton placeholders.
- Shimmer animation.
- Maintain the intended card dimensions.

### Empty State

- Friendly empty UI.
- Unread filter empty message: "You're all caught up".

### Error State

- Friendly error message.
- Retry action.
- No raw technical errors.

### Rollback State

- Restore the unread visual state.
- Restore unread count.
- Display Snackbar with Retry.

### UI Quality Requirements

- Match the PDF reference images.
- Use reusable components.
- Use centralized theme values.
- Use GetX reactive state.
- Support Bangla and English.
- Support Light and Dark modes.
- Prevent overflow.
- Maintain responsive layouts.

Use mock data only in this stage.

Do not connect the actual API workflow before completing the UI.

### Stage A Completion Gate

Before moving forward:

- Verify all required screens.
- Verify all required UI states.
- Verify notice expansion.
- Verify filter interactions.
- Verify unread count.
- Verify mark-all behavior.
- Verify Snackbar.
- Compare UI with the supplied reference image.
- Fix visual issues.

Only then proceed to Stage B.

---

# PART 14 — API INTEGRATION AFTER UI COMPLETION

After Stage A is completed, integrate the mock API using Dio.

Integration order:

1. Configure DioService.
2. Configure mock transport.
3. Create NoticeModel.
4. Create API endpoints.
5. Create NoticeRepository.
6. Register repository singleton.
7. Configure NoticeBinding.
8. Connect NoticeController.
9. Integrate GET all notices.
10. Integrate GET unread notices.
11. Integrate individual read.
12. Integrate read all.
13. Integrate local persistence.
14. Implement rollback.
15. Implement failure simulation.
16. Verify retry behavior.

Do not duplicate the UI.

Connect the existing UI to the repository-driven state management.

The UI should not need to know whether the underlying data comes from a mock transport or a real API.

---

# PART 15 — REQUIRED BUSINESS LOGIC AND EDGE CASES

Implement and test the following scenarios.

### Scenario 1: Open Unread Notice

- Immediately mark as read.
- Decrease unread count.
- Expand the notice.
- Send API request.
- Keep read state on success.

### Scenario 2: Read API Failure

- Restore previous read state.
- Restore unread count.
- Keep the notice expanded unless the user changes it.
- Display Snackbar with Retry.

### Scenario 3: Mark All Read

- Update all unread notices immediately.
- Update count to zero.
- Send API request.
- Roll back appropriately on failure.

### Scenario 4: Unread Filter

- Show only unread notices.
- Update list correctly.
- Show "You're all caught up" when empty.

### Scenario 5: App Restart

- Fetch notices.
- Restore local read flags.
- Display correct read/unread states.

### Scenario 6: Double Tap

- Prevent duplicate read requests.
- Prevent repeated mark-all requests.

### Scenario 7: Concurrent Operations

Handle cases such as:

- Individual read while Mark All Read is pending.
- Multiple notices being opened quickly.
- A failed request arriving after another successful action.
- Refresh occurring while a read request is pending.

Use safe state reconciliation or request coordination.

Never let an old rollback overwrite newer successful changes.

### Scenario 8: Pull to Refresh

- Fetch latest notices.
- Preserve local read states.
- Show refresh feedback.
- Handle refresh errors without unnecessarily destroying existing content.

---

# PART 16 — BONUS FEATURES

Implement after all mandatory requirements are complete:

1. Category filter chips.
2. Swipe to mark read/unread with Undo.
3. Attachment chip when a notice contains a link.

The supplied PDF does not define an attachment JSON field.

If implementing this bonus, define and document a compatible mock-only data extension without changing the required existing fields.

---

# PART 17 — ERROR HANDLING

Implement centralized error handling.

Handle:

- No internet connection.
- Request timeout.
- Server errors.
- Invalid response.
- Failed notice loading.
- Failed individual read.
- Failed mark-all operation.

Use AppSnackbar for consistent user feedback.

Never expose raw DioException messages.

Development logs may contain technical details, but user-facing messages must remain friendly and understandable.

---

# PART 18 — TESTING AND VALIDATION

Test the complete application.

### Required Functional Tests

- Fetch all notices.
- Fetch unread notices.
- Empty list.
- Loading skeleton.
- Network failure.
- Retry.
- Open notice.
- Mark individual read.
- Individual read rollback.
- Mark all read.
- Mark-all rollback.
- Unread count.
- Filter changes.
- Pull-to-refresh.
- App restart persistence.
- Double-tap protection.
- Concurrent action handling.

### Code Quality

Run:

flutter pub get

dart format .

flutter analyze

Run relevant unit tests, repository tests, and widget tests.

Fix errors and warnings.

Do not claim a test passed unless it was actually executed.

---

# PART 19 — FINAL DELIVERABLES

The completed project must contain:

1. Complete Flutter source code.
2. Feature-based folder structure.
3. Centralized Dio Service.
4. Four working mock API endpoints.
5. NoticeModel.
6. NoticeRepository.
7. GetX controllers and bindings.
8. Singleton dependency registration.
9. Local persistence.
10. Optimistic update and rollback.
11. All PDF-required UI screens and states.
12. Reusable shared widgets.
13. Light and Dark themes.
14. English and Bangla support.
15. Complete docs/ documentation.
16. Updated implementation progress.
17. Clean Flutter analysis.
18. Meaningful Git commits when repository access is available.
19. UI screenshots.
20. A 30-second screen recording.

---

# PART 20 — STRICT DEVELOPMENT EXECUTION ORDER

Follow this exact order:

**PHASE 01 — Analysis**
- Read the complete PDF.
- Read all documentation.
- Inspect UI reference images.
- Extract every requirement.
- Identify missing information.

**PHASE 02 — Documentation**
- Create docs/.
- Document project architecture.
- Document folder structure.
- Document UI.
- Document API.
- Document models.
- Document state management.
- Document implementation plan.

**PHASE 03 — Project Setup**
- Inspect existing project.
- Configure dependencies.
- Configure GetX.
- Create feature-based folders.
- Configure themes.
- Create shared widgets.

**PHASE 04 — UI DEVELOPMENT**
- Build the Notice Screen.
- Build Notice Cards.
- Build filters.
- Build loading state.
- Build empty state.
- Build error state.
- Build expanded state.
- Build Snackbar and rollback UI.
- Verify reference matching.

**PHASE 05 — NETWORK DEVELOPMENT**
- Create Dio Service.
- Create interceptors.
- Configure mock transport.
- Create API endpoints.
- Implement error handling.

**PHASE 06 — DATA AND API INTEGRATION**
- Create NoticeModel.
- Create NoticeRepository.
- Implement all four endpoints.
- Configure GetX dependency injection.
- Connect the controller.
- Integrate local storage.

**PHASE 07 — BUSINESS LOGIC**
- Optimistic read.
- Rollback.
- Mark all read.
- Filters.
- Retry.
- Concurrency protection.
- Persistence.

**PHASE 08 — TESTING**
- UI tests.
- Repository tests.
- Network tests.
- Error tests.
- Persistence tests.
- Final visual validation.

**PHASE 09 — FINALIZATION**
- Fix all issues.
- Run flutter analyze.
- Format code.
- Update documentation.
- Update implementation progress.
- Prepare deliverables.

---

# FINAL EXECUTION RULES

1. Work inside the existing Flutter project.
2. Read existing files before modifying them.
3. Do not delete working functionality without approval.
4. Follow the PDF exactly for application requirements.
5. Follow the supplied UI image for design direction.
6. Follow the developer's GetX and Dio architecture instructions.
7. Never use setState().
8. Never bypass the repository for network operations.
9. Never create duplicate Dio instances.
10. Register repositories using GetX singleton dependency injection.
11. Keep UI, business logic, and data access separated.
12. Document every major architectural decision.
13. Do not skip any mandatory API endpoint.
14. Do not skip any required UI state.
15. Do not claim completion without testing.
16. Do not silently invent missing API specifications.
17. Keep the implementation simple, reusable, and maintainable.

**START NOW.**

First inspect the entire project and all supplied documents.

Then prepare the complete requirements checklist, project architecture, folder structure, and documentation.

Report your analysis and implementation plan before beginning coding.

After that, implement the complete UI first and integrate all four documented APIs through Dio and the Repository Pattern.

The final goal is a fully functional, professionally structured Notice 101 Flutter application that satisfies every requirement in the supplied Assessment Brief PDF.