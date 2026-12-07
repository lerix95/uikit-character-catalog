# Character Catalog

A UIKit portfolio project that browses characters from the Rick and Morty API. It started as a coursework exercise and demonstrates a programmatic collection view, navigation, and a REST API integration.

## Run locally

1. Open `CharacterCatalog.xcodeproj` in Xcode.
2. Select the `CharacterCatalog` scheme and an iPhone simulator running iOS 26.2 or later.
3. Let Xcode resolve the Swift packages, then press Run. An internet connection is needed to fetch character data and images.

## How it works

- The catalog uses a programmatic `UICollectionView` with reusable image cells.
- Selecting a character opens a details screen with their image, name, and status.
- The presenter receives decoded models from a service that uses `URLSession` and `JSONDecoder`. The current catalog requests the first page of living characters.
- SDWebImage loads remote images.

Character data and images are provided by the [Rick and Morty API](https://rickandmortyapi.com/). This is an independent educational project.
