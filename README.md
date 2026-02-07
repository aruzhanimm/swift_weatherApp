# WeatherApp - Assignment 7 & 8

**Native Mobile Development (NMR 2215)**  
**Platform:** iOS (Swift + SwiftUI)  

##  Assignment 7 - Data & Networking
### ✅ Core Functionality 
- Search cities with autocomplete (debounced 500ms)
- Current weather: temperature, condition, humidity, wind, feels-like
- Last update time display
- Modern UI with dynamic gradients
### ✅ Forecast Feature 
- 7-day daily forecast with min/max temperatures
- 24-hour hourly forecast (horizontal scroll)
- Visual temperature bars
### ✅ Networking & JSON Parsing 
- URLSession with async/await
- Codable with proper CodingKeys
- Error handling: no internet, 404, 429, 500+, timeout
### ✅ Local Caching / Offline Mode 
- UserDefaults persistence
- Automatic cache on success
- Offline detection with banner
- Cache validity check (1 hour)
### ✅ Architecture & Code Quality 
- MVVM + Repository Pattern
- Protocol-oriented design
- Dependency injection
- Actor-based concurrency
### ✅ UI/UX & Accessibility 
- Dynamic weather-based gradients
- SF Symbols with animations
- Loading & error states
- Pull-to-refresh
- High contrast text

## 🔥 Assignment 8 - Firebase & App Integration 

### ✅ Firebase Setup & Configuration 
- Firebase project created
- iOS app registered with correct Bundle ID
- GoogleService-Info.plist added (not committed to Git)
- Firebase SDK via Swift Package Manager

### ✅ Authentication 
- Anonymous Authentication implemented
- User UID generated automatically
- Auth state observed

### ✅ Data Model Design 
- `FavoriteCity` model with all required fields:
  - id, cityId, name, country, admin1
  - latitude, longitude, note
  - createdAt, createdBy (uid)
- Proper Codable implementation

### ✅ CRUD Operations 
- **Create:** Add city to favorites with optional note
- **Read:** Real-time observation of favorites list
- **Update:** Edit note for favorite city
- **Delete:** Remove city from favorites
- All operations with proper error handling

### ✅ Real-time Sync 
- Firebase observers update UI automatically
- No manual refresh needed
- Works across multiple devices
- AsyncStream for SwiftUI integration

### ✅ Security Rules & Explanation 
```json
{
  "rules": {
    "favorites": {
      "$uid": {
        ".read": "auth != null && auth.uid == $uid",
        ".write": "auth != null && auth.uid == $uid"
      }
    }
  }
}


WeatherApp/
├── App/
│   └── WeatherApp.swift          # Firebase configuration
├── Models/
│   ├── WeatherResponse.swift     # API weather data
│   ├── ForecastResponse.swift    # API forecast data
│   ├── CitySearchResponse.swift  # API city search
│   └── FavoriteCity.swift        # Firebase model  NEW
├── Services/
│   ├── WeatherService.swift      # Open-Meteo API
│   ├── CacheService.swift        # UserDefaults
│   ├── LocationService.swift     # CoreLocation
│   └── Firebase/                 #  NEW
│       ├── AuthService.swift     # Firebase Auth
│       └── FirebaseDatabaseService.swift  # Realtime DB
├── ViewModels/
│   ├── WeatherViewModel.swift    # Weather logic
│   └── FavoritesViewModel.swift  # Favorites logic  NEW
└── Views/
    ├── MainWeatherView.swift     # Main screen
    ├── SearchView.swift          # City search
    ├── ForecastView.swift        # Forecast display
    ├── WeatherCardView.swift     # Weather card
    ├── FavoritesView.swift       # Favorites list  NEW
    └── Components/
        ├── LoadingView.swift
        ├── ErrorView.swift
        └── OfflineBanner.swift

APIs & Services
1. Open-Meteo API (Weather Data)
URL: https://open-meteo.com
Cost: FREE (no API key required)
Endpoints:
/v1/search - City geocoding
/v1/forecast - Weather & forecast
2. Firebase (Backend)
Products Used:
Firebase Authentication - Anonymous auth
Realtime Database - Favorites storage & sync


How to Run
Prerequisites
Xcode 16.0+
iOS 17.0+ Simulator or Device
macOS 14.0+
Firebase account (free)

Step 1: Clone Repository
git clone https://github.com/YOUR_USERNAME/WeatherApp.git
cd WeatherApp

Step 2: Install Firebase
Open WeatherApp.xcodeproj in Xcode
Firebase SDK already added via Swift Package Manager
IMPORTANT: Add your own GoogleService-Info.plist:
Create Firebase project at console.firebase.google.com
Register iOS app with Bundle ID: com.yourname.weatherapp
Download GoogleService-Info.plist
Drag into Xcode project root

Step 3: Configure Firebase Rules
In Firebase Console → Realtime Database → Rules:
{
  "rules": {
    "favorites": {
      "$uid": {
        ".read": "auth != null && auth.uid == $uid",
        ".write": "auth != null && auth.uid == $uid"
      }
    }
  }
}

Step 4: Build & Run
Select iPhone 17 Pro simulator
Press Cmd+R
