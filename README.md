# Craft Stores (CraftStore iOS)

An iOS application for finding nearby craft stores (such as Michaels, Jo-Ann, and local craft stores) on an interactive map or list view.

## Features

- **Map & List Search**: Browse nearby craft stores on a `MapKit` map (standard or satellite view) or toggle to a list view.
- **Location & Address Search**: Search using your current GPS location or by entering a city name or ZIP code, with recent search history stored locally.
- **Store Details & Directions**: View store address, phone number (with tap-to-call), and hours, and open turn-by-turn directions in Apple Maps.
- **List My Store & Feedback**: Submit new craft store listings or app feedback via Mail, share the app via the iOS share sheet, and view Help/About/Privacy/Terms pages.

## Requirements

- Xcode with **iOS 27.2 SDK**
- **iOS 27.2+** deployment target (`arm64`)

## Dependencies

Managed via **Swift Package Manager**:

- [Alamofire](https://github.com/Alamofire/Alamofire) (`5.11.1`)
- [Toast-Swift](https://github.com/scalessec/Toast-Swift) (`5.1.1`)

## Getting Started

1. Clone the repository.
2. Open `CraftStore/CraftStore.xcodeproj` in Xcode.
3. Wait for Swift Package Manager to resolve package dependencies.
4. Select the **CraftStore** scheme and an iOS 27.2 Simulator or physical device.
5. Press **Cmd + R** to build and run.

## Running Tests

Select the **CraftStore** scheme in Xcode and press **Cmd + U** to run the `CraftStoreTests` unit test suite (`CraftStoreTests` and `SearchViewControllerTests`).

## Project Structure

- `CraftStore/CraftStore.xcodeproj` — Xcode project configuration
- `CraftStore/CraftStore/` — Application source code and resources
  - `AppDelegate.swift` / `SceneDelegate.swift` — App entry point (`@main`) and `UIScene` lifecycle management
  - `SearchViewController.swift` / `VCMapView.swift` — Map/list search, geocoding, networking, and sharing
  - `Store.swift` — Store model and `MKAnnotation` / `MKMapItem` mapping
  - `ListMyStoreViewController.swift` — Store listing request flow
  - `MoreViewController.swift` / `AckViewController.swift` / `WebViewController.swift` — More menu, feedback, and web views
  - `RecentSearchViewController.swift` / `DataStore.swift` — Recent search persistence (`UserDefaults`)
  - `ScreenSize.swift` / `Constants.swift` — Window-scene screen bounds helper and API/UI constants
  - `Main.storyboard` / `LaunchScreen.storyboard` / `Assets.xcassets` / `Info.plist` — UI layouts, assets, and app configuration
- `CraftStore/CraftStoreTests/` — Unit tests

## Permissions

Configured in `CraftStore/CraftStore/Info.plist`:

- **Location When In Use (`NSLocationWhenInUseUsageDescription`)**: Used to locate nearby craft stores.
- **Camera (`NSCameraUsageDescription`)**: Used for scanning documents.

## iOS 27.2 SDK Upgrade Notes

- Updated deployment target to **iOS 27.2** for `CraftStore` and `CraftStoreTests`.
- Adopted the required **UIScene** lifecycle (`SceneDelegate` + `UIApplicationSceneManifest`).
- Migrated geocoding and map items to `MKGeocodingRequest`, `MKReverseGeocodingRequest`, `MKMapItem(location:address:)`, and `MKAddress`.
- Replaced deprecated APIs (`UIScreen.main`, `UIApplication.canOpenURL(_:)`, `CLLocationManager.authorizationStatus()`, `MKPinAnnotationView`, `SLComposeViewController`, and Alamofire `responseJSON`).
- Removed deprecated `UIRequiresFullScreen` and legacy launch image catalog configuration in favor of `LaunchScreen.storyboard`.
