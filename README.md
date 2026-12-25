# London Landmarks

[![CI](https://github.com/halilozel1903/LondonLandmarks/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/LondonLandmarks/actions/workflows/ci.yml)

![A map of London](docs/london.jpg)

Six landmarks of London with a photo, a short history, a map and directions. Written in SwiftUI with MapKit.

| Landmarks | Tower Bridge |
| :---: | :---: |
| <img src="docs/screenshots/landmarks.png" width="220" alt="Landmarks"> | <img src="docs/screenshots/landmark.png" width="220" alt="Tower Bridge"> |

## How it works

- [`Landmarks.plist`](LondonLandmarks/Landmarks.plist) has the landmarks. To add one, add an entry there and its photo to the asset catalog.
- [`Landmark.swift`](LondonLandmarks/Landmark.swift) decodes the list with `PropertyListDecoder`.
- [`LandmarkDetail.swift`](LondonLandmarks/LandmarkDetail.swift) puts the landmark on a map, and the Directions button opens Apple Maps.

There is a version for [Istanbul](https://github.com/halilozel1903/IstanbulLandmarks) too, written with UIKit.

## Build

Open `LondonLandmarks.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.

## Support

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

[MIT](LICENSE)
