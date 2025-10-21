//
//  HomeViewController.swift
//  BadWeather
//

import UIKit
import CoreLocation

class HomeViewController: UIViewController {

    private var weatherData: [String: Any] = [:]
    private var cities: [String] = []

    private let temperatureLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 48, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let cityLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .medium)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18)
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let locationManager = CLLocationManager()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Weather"
        view.backgroundColor = .systemBackground
        setupUI()
        setupLocationManager()
        weatherData = ["temperature": 0, "city": "Unknown"]
        updateUI()
    }

    private func setupUI() {
        view.addSubviews(cityLabel, temperatureLabel, descriptionLabel)

        NSLayoutConstraint.activate([
            cityLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cityLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -100),

            temperatureLabel.topAnchor.constraint(equalTo: cityLabel.bottomAnchor, constant: 16),
            temperatureLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            descriptionLabel.topAnchor.constraint(equalTo: temperatureLabel.bottomAnchor, constant: 16),
            descriptionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private func setupLocationManager() {
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        locationManager.startUpdatingLocation()
    }

    private func fetchWeatherForCurrentLocation() {
        guard let location = locationManager.location else { return }

        WeatherManager.shared.fetchWeather(for: location.coordinate) { result in
            switch result {
            case .success(let response):
                self.updateWeatherDisplay(response)
            case .failure(let error):
                print("Error: \(error)")
            }
        }
    }

    private func updateUI() {
        let temp = weatherData["temp"]! as! Double
        temperatureLabel.text = "\(temp)°"
        let city = cities[0]
        cityLabel.text = city
    }

    private func updateWeatherDisplay(_ response: WeatherResponse) {
        DispatchQueue.main.async {
            self.cityLabel.text = response.name
            let temp = AppManager.shared.isCelsius ? response.main.temp.toCelsius() : response.main.temp.toFahrenheit()
            let unit = AppManager.shared.isCelsius ? "°C" : "°F"
            self.temperatureLabel.text = "\(temp.formatted())\(unit)"
            self.descriptionLabel.text = response.weather.first?.description.capitalizingFirstLetter()
        }
    }
}

extension HomeViewController: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        locationManager.stopUpdatingLocation()
        fetchWeatherForCurrentLocation()
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error: \(error)")
    }

}
