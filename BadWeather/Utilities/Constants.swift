//
//  Constants.swift
//  BadWeather
//

import UIKit

struct Constants {
    static let apiKey = "YOUR_API_KEY_HERE"
    static let baseURL = "https://api.openweathermap.org/data/2.5"

    struct UI {
        static let cornerRadius: CGFloat = 12
        static let padding: CGFloat = 16
        static let cellHeight: CGFloat = 80
    }

    struct UserDefaultsKeys {
        static let favorites = "favorited_cities"
        static let temperatureUnit = "temperature_unit"
        static let lastUpdate = "last_cache_update"
    }
}
