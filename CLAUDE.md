# CLAUDE.md

# NMax Navigator

A Flutter mobile application that provides navigation using OpenStreetMap and communicates route information to Yamaha NMAX dashboards through Bluetooth Low Energy (BLE).

The application should be lightweight, modular, scalable, maintainable, and production-ready.

---

# AI Development Priority

When generating or modifying code, always follow this priority order:

1. DESIGN.md
2. screen-design/*.png
3. Existing project architecture and reusable components
4. This CLAUDE.md
5. Flutter best practices

If there is any conflict, **DESIGN.md always takes precedence**.

Never redesign the application unless explicitly requested.

---

# UI Design Source of Truth

Always inspect these assets before generating UI:

```
DESIGN.md

assets/logo.png

screen-design/init-screen.png
screen-design/home-screen.png
screen-design/ride-history.png
```

The design assets define the application's visual identity.

Do not reinterpret or modernize the design.

Implement screens as faithfully as possible while preserving responsive behavior.

---

# UI Consistency Rules

Always preserve:

* Color palette
* Typography hierarchy
* Border radius
* Elevation
* Spacing system
* Icon style
* Card style
* Button style
* Navigation style
* Animation style

Do not introduce new colors or components unless they already exist inside DESIGN.md.

---

# Screen Reference Rules

The images inside `screen-design/` define:

* Layout hierarchy
* Widget positioning
* Padding
* Margins
* Alignment
* Component sizing
* Overall appearance

Match the references as closely as possible.

Maintain responsiveness without changing the intended visual hierarchy.

---

# Logo Usage

Application logo:

```
assets/logo.png
```

Always use this logo for:

* Splash Screen
* Initialization Screen
* Drawer Header
* About Page
* Branding
* Empty States (when appropriate)

Never replace, recreate, or generate placeholder logos.

---

# Design Tokens

All visual values should originate from DESIGN.md.

Never hardcode colors, spacing, typography, radius, or elevation.

Centralize theme definitions under:

```
lib/core/theme/

AppColors
AppTypography
AppSpacing
AppRadius
AppElevation
AppTheme
```

Widgets should consume theme tokens instead of inline values.

---

# Component Reuse

If a UI component appears more than once, extract it into a reusable widget.

Location:

```
shared/widgets/
```

Examples:

```
PrimaryButton
NavigationCard
SearchBar
AppTopBar
RideHistoryCard
LoadingIndicator
BottomNavigationBar
```

Avoid duplicated UI code.

---

# Responsive Design

Support:

* Small phones
* Large phones
* Tablets

Prefer:

* Expanded
* Flexible
* LayoutBuilder
* MediaQuery
* FractionallySizedBox

Avoid fixed pixel dimensions.

Maintain proportions from the provided designs.

---

# Animation

Animations should be subtle and consistent.

Prefer:

* AnimatedContainer
* AnimatedOpacity
* AnimatedSwitcher
* Hero
* PageTransition

Duration:

```
200ms–300ms
```

Avoid excessive animations.

---

# Theme

Support:

* Light Mode
* Dark Mode

Dark mode must reuse the same design language defined in DESIGN.md.

Never create a different visual identity.

---

# Core Principles

Always prefer:

* Clean Architecture
* Feature-first folder structure
* SOLID principles
* Composition over inheritance
* Immutable models
* Riverpod state management
* Repository Pattern
* Offline-first architecture
* Testable components
* Dependency Injection

Avoid:

* Massive widgets
* Business logic inside UI
* Global mutable state
* Singleton abuse
* Tight coupling

---

# Tech Stack

## Framework

* Flutter 3.x
* Dart 3.x

---

## State Management

Riverpod

Reasons:

* Compile-safe
* No BuildContext dependency
* Better testing
* Better async handling

---

## Navigation

go_router

Support:

* Deep links
* Nested routes
* Shell routes

---

## Dependency Injection

get_it

Use injectable if project complexity increases.

---

## Local Database

Drift (SQLite)

Store:

* Favorite locations
* Search history
* Cached routes
* BLE devices
* Settings

---

## Maps

flutter_map

Provider:

OpenStreetMap

Plugins:

* flutter_map_marker_cluster
* flutter_map_tile_caching
* flutter_map_compass

Avoid Google Maps SDK unless absolutely necessary.

---

## Routing Engine

OSRM API

Future support:

* GraphHopper
* Valhalla
* Self-hosted routing

Repository abstraction:

```dart
abstract class RoutingRepository {
  Future<RouteResult> getRoute(...);
}
```

---

## Search API

Use:

* Photon

or

* Nominatim

Always abstract behind repositories.

---

## BLE

flutter_reactive_ble

Features:

* Scan
* Connect
* MTU negotiation
* Read
* Write
* Notify
* Reconnect
* Background connection

Repository abstraction:

```dart
abstract class BleRepository {
  Future connect();
  Future disconnect();
  Stream status();
  Future sendNavigation();
}
```

Never expose BLE packages directly to UI.

---

## Background Tasks

workmanager

Use for:

* BLE reconnect
* Cache cleanup
* Settings synchronization

---

## Location

geolocator

Use fused provider.

Features:

* Foreground tracking
* Background tracking
* Heading
* Speed
* Accuracy

---

## Permissions

permission_handler

Never request permissions directly from widgets.

Create a dedicated PermissionService.

---

## HTTP

dio

Use:

* Interceptors
* Retry
* Timeout
* Logging

---

## Serialization

freezed

json_serializable

Generate immutable models.

Avoid manual JSON parsing unless necessary.

---

## Logging

logger

Disable verbose logs in release builds.

---

## Environment

flutter_dotenv

Separate:

* Development
* Staging
* Production

---

## Secure Storage

flutter_secure_storage

Store:

* Tokens
* BLE keys
* Secrets

Never use SharedPreferences for sensitive data.

---

## Preferences

shared_preferences

Store:

* Theme
* Units
* Last map position

---

## Connectivity

connectivity_plus

Display offline status.

---

## Image Cache

cached_network_image

Only when remote profile/avatar images are required.

---

# Project Structure

```
lib/

  core/
    constants/
    error/
    network/
    service/
    theme/
    utils/

  features/

    navigation/
      data/
      domain/
      presentation/

    ble/
      data/
      domain/
      presentation/

    location/
    search/
    favorites/
    settings/

  shared/
    widgets/
    models/
    providers/
    extensions/
```

---

# Layer Architecture

```
Presentation

↓

Use Case

↓

Repository

↓

Datasource

↓

API / BLE / Database
```

Presentation must never communicate directly with API, BLE, or Database implementations.

---

# BLE Flow

```
Scan

↓

Find NMAX

↓

Connect

↓

Discover Services

↓

Subscribe Notify

↓

Write Navigation Packet

↓

Receive ACK

↓

Automatic Reconnect
```

BLE connection state should always be exposed as a Stream.

---

# Navigation Flow

```
Search Destination

↓

Request Route

↓

Decode Polyline

↓

Display Route

↓

Start Navigation

↓

Update Current Position

↓

Send Turn Instructions via BLE

↓

Finish Navigation
```

---

# Folder Convention

Every feature should contain:

```
data/

domain/

presentation/
```

Never mix business logic and UI.

---

# Naming Convention

Repository

```
NavigationRepository
```

Interface

```
INavigationRepository
```

Provider

```
navigationProvider
```

State

```
NavigationState
```

Widget

```
NavigationMap
```

Page

```
NavigationPage
```

Service

```
BleService
```

---

# Error Handling

Repositories should convert exceptions into Failure objects.

Never throw exceptions directly to Presentation.

Use:

```
Success<T>

Failure
```

Result types instead of exception-driven flows.

---

# Async Guidelines

Prefer:

```
AsyncValue
```

Avoid nested FutureBuilder or StreamBuilder when Riverpod providers are available.

---

# Testing

Required:

* Unit Test
* Repository Test
* UseCase Test

Optional:

* Widget Test
* Integration Test

Mock repositories instead of external APIs.

---

# Performance

Prefer:

* const widgets
* RepaintBoundary
* Lazy loading
* Isolates for heavy parsing
* Tile caching

Avoid unnecessary rebuilds.

---

# Code Style

Prefer:

* Small widgets
* Small functions
* Pure functions
* Immutable state
* Composition over inheritance

Limits:

* Function ≤ 50 lines
* Widget build() ≤ 100 lines
* Class ≤ 300 lines

Extract reusable logic aggressively.

---

# AI UI Generation Rules

When generating UI:

* Inspect DESIGN.md first.
* Use screen-design images as references.
* Reproduce layouts faithfully.
* Reuse existing widgets whenever possible.
* Prefer composition over monolithic widgets.
* Use centralized theme tokens.
* Avoid inventing new UI patterns.
* Keep pixel consistency with design assets.

---

# AI Coding Guidelines

When generating code:

* Follow Clean Architecture.
* Follow Feature-first structure.
* Follow SOLID principles.
* Prefer Riverpod best practices.
* Keep widgets stateless whenever possible.
* Never put business logic inside widgets.
* Use immutable models.
* Abstract external dependencies behind repositories.
* Generate production-quality null-safe code.
* Minimize dependencies.
* Avoid duplicated logic.
* Prefer readability over cleverness.
* Include documentation comments for public APIs.
* Follow DESIGN.md before making any UI decision.

---

# Future Features

* Offline routing
* GPX import/export
* Voice guidance
* Speed limit warning
* Traffic layer
* BLE dashboard synchronization
* Ride history
* Trip analytics
* OTA dashboard integration
* Android Auto support
* Apple CarPlay support