//
//  Weather.swift
//  BadWeather
//

import Foundation

struct Weather: Codable {
    var temperature: Double
    var humidity: Int
    var cityName: String
    var weatherDescription: String
    var feelsLike: Double
    var tempMin: Double
    var tempMax: Double

    enum CodingKeys: String, CodingKey {
        case temperature = "temp"
        case humidity
        case cityName = "name"
        case weatherDescription = "description"
        case feelsLike = "feels_like"
        case tempMin = "temp_min"
        case tempMax = "temp_max"
    }
}

struct WeatherResponse: Codable {
    let coord: Coordinate?
    let weather: [WeatherInfo]
    let main: MainWeather
    let name: String
}

struct Coordinate: Codable {
    let lon: Double
    let lat: Double
}

struct WeatherInfo: Codable {
    let id: Int
    let main: String
    let description: String
    let icon: String
}

struct MainWeather: Codable {
    let temp: Double
    let feelsLike: Double
    let tempMin: Double
    let tempMax: Double
    let pressure: Int
    let humidity: Int

    enum CodingKeys: String, CodingKey {
        case temp
        case feelsLike = "feels_like"
        case tempMin = "temp_min"
        case tempMax = "temp_max"
        case pressure
        case humidity
    }
}

struct ForecastResponse: Codable {
    let list: [ForecastItem]
    let city: City
}

struct ForecastItem: Codable {
    let dt: Int
    let main: MainWeather
    let weather: [WeatherInfo]
    let dtTxt: String

    enum CodingKeys: String, CodingKey {
        case dt
        case main
        case weather
        case dtTxt = "dt_txt"
    }
}

struct City: Codable {
    let name: String
    let country: String
}
