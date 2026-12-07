# Character Catalog

A small iOS app for browsing characters from the Rick and Morty API. I built it as a coursework project to practice UIKit layout in code, reusable collection view cells, and loading data from a REST API.

## Features

- Browse the first page of living characters in a two-column grid.
- Tap a character to see their image, name, and status.
- Load character images with a placeholder while they download.

## In Xcode

![Character Catalog in the iPhone simulator alongside its UIKit collection view code](Screenshots/xcode.png)

## Tech Stack

| Area | Tools |
|---|---|
| Language | Swift |
| UI | UIKit, `UICollectionView`, Auto Layout on the details screen |
| Navigation | `UINavigationController` |
| Networking | `URLSession`, `URLComponents`, `JSONDecoder` |
| Images | SDWebImage |

## Architecture

The [catalog view controller](CharacterCatalog/Modules/Main/View/ViewController.swift) registers reusable cells and opens the details screen. The [presenter](CharacterCatalog/Modules/Main/Presenter/MainViewPresenter.swift) requests character data and tells the view when it is ready. The [network manager](CharacterCatalog/Infrastructure/NetworkManager.swift) builds the API request and decodes the JSON response.

## Getting Started

1. Open `CharacterCatalog.xcodeproj` in Xcode.
2. Select the `CharacterCatalog` scheme and an available iPhone simulator.
3. Let Xcode resolve the Swift packages, then press Run. An internet connection is needed to fetch character data and images.

## Credits

Character data and images are provided by the [Rick and Morty API](https://rickandmortyapi.com/). This is an independent educational project.
