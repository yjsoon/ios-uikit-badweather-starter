//
//  WeatherManager.swift
//  BadWeather
//

import Foundation
import CoreLocation

class WeatherManager {
    static let shared = WeatherManager()

    private var apiKey: String!
    private var cache: [String: WeatherResponse] = [:]

    private init() {}

    func configure(apiKey: String) {
        self.apiKey = apiKey
    }

    func fetchWeather(for city: String, completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        if let cached = cache[city] {
            completion(.success(cached))
            return
        }

        let urlString = "\(Constants.baseURL)/weather?q=\(city)&appid=\(apiKey!)"
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: -1, userInfo: nil)))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -1, userInfo: nil)))
                return
            }

            do {
                let weatherResponse = try JSONDecoder().decode(WeatherResponse.self, from: data)
                self.cache[city] = weatherResponse
                completion(.success(weatherResponse))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    func fetchWeather(for coordinate: CLLocationCoordinate2D, completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        let urlString = "\(Constants.baseURL)/weather?lat=\(coordinate.latitude)&lon=\(coordinate.longitude)&appid=\(apiKey!)"
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: -1, userInfo: nil)))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -1, userInfo: nil)))
                return
            }

            do {
                let weatherResponse = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(.success(weatherResponse))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    func fetchForecast(for city: String, completion: @escaping (Result<ForecastResponse, Error>) -> Void) {
        let urlString = "\(Constants.baseURL)/forecast?q=\(city)&appid=\(apiKey!)"
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: -1, userInfo: nil)))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -1, userInfo: nil)))
                return
            }

            do {
                let forecastResponse = try JSONDecoder().decode(ForecastResponse.self, from: data)
                completion(.success(forecastResponse))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    func clearCache() {
        cache.removeAll()
        UserDefaults.standard.set(Date(), forKey: Constants.UserDefaultsKeys.lastUpdate)
        
        
    }
}


