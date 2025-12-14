# Mozzart

This application fetches and displays sports and their matches. It shows a list of sports along with live matches and pre-match offers for each sport, allowing users to quickly see ongoing and upcoming events.

This application demonstrates the use of:

- SwiftUI – Declarative UI for building responsive and modern interfaces.
- SwiftData – Persistent storage for caching data locally.
- Swift Concurrency – Asynchronous data fetching is handled efficiently using async/await.
- Clean Architecture – A modular structure with clearly separated layers
- SOLID Principles

Total time spent on implementation: approximately 10 hours.

> **Note:** Unit tests were not written to save time, but the code is 100% testable.

# Screenshots

| Loading Data | Loaded Data |
|--------------|-------------|
| <img width="300" src="https://github.com/user-attachments/assets/ac695282-3bb7-4bf6-9303-d0ec632b0abe"/> | <img width="300" src="https://github.com/user-attachments/assets/6865ea77-953a-484e-8615-49add68d3d79"/> |

# Technical Considerations

### 1. SVG Image Handling

Since the backend returns images in SVG format and Swift does not have a good native solution for downloading and rendering SVGs, a third-party library (SwiftDraw) was used to fetch and convert images into Data.

One idea was to create a custom API that would convert SVG images to PNG. The app would send each SVG URL to this API, which would return the image in PNG format. However, implementing such a service would have significantly increased the complexity of the project. For this take-home task, it was decided to use a third-party library (SwiftDraw) instead.

In a production scenario, the ideal approach would be to coordinate with the backend team to provide images in a suitable format (e.g., PNG) to simplify client-side implementation and reduce dependencies.

### 2. SwiftData modeling

One of the requirements was that the application should display whatever data exists in the cache, even if some parent entities are missing. For example, it is possible that sports are not available, but competitions and matches still need to be shown.

To satisfy this requirement and simplify caching, SwiftData models were designed without relationships. Each model (Sport, Competition, Match) stores only its IDs and lives independently, unaware of other models.

This prevents potential issues such as trying to cache competitions without sports or matches without competitions/sports. An alternative could have been to create placeholder entries for missing parent entities, but that would have added significant complexity to maintaining cached data.

Instead, the ViewModel is responsible for filtering and joining data by sportId, competitionId, and matchId when presenting it in the UI.
