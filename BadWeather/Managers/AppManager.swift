//
//  AppManager.swift
//  BadWeather
//

import Foundation

class AppManager {
    static let shared = AppManager()

    var favoriteCities: [String] = []
    var isCelsius: Bool = true

    private init() {
        loadFavorites()
        loadSettings()
    }

    func addFavorite(_ city: String) {
        if !favoriteCities.contains(city) {
            favoriteCities.append(city)
            saveFavorites()
        }
    }

    func removeFavorite(_ city: String) {
        if let index = favoriteCities.firstIndex(of: city) {
            favoriteCities.remove(at: index)
            saveFavorites()
        }
    }

    func toggleTemperatureUnit() {
        isCelsius.toggle()
        UserDefaults.standard.set(isCelsius, forKey: Constants.UserDefaultsKeys.temperatureUnit)
    }

    private func loadFavorites() {
        if let favorites = UserDefaults.standard.array(forKey: Constants.UserDefaultsKeys.favorites) as? [String] {
            favoriteCities = favorites
        }
    }

    private func saveFavorites() {
        UserDefaults.standard.set(favoriteCities, forKey: Constants.UserDefaultsKeys.favorites)
    }

    private func loadSettings() {
        isCelsius = UserDefaults.standard.bool(forKey: Constants.UserDefaultsKeys.temperatureUnit)
    }
}
