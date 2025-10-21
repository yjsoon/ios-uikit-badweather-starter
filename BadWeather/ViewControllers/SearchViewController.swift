//
//  SearchViewController.swift
//  BadWeather
//

import UIKit

class SearchViewController: UIViewController {

    private var weatherResponse: WeatherResponse?

    private let searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "Search city..."
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        return searchBar
    }()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let addToFavoritesButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Add to Favorites", for: .normal)
        button.isHidden = true
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Search"
        view.backgroundColor = .systemBackground
        setupUI()
        searchBar.delegate = self
        addToFavoritesButton.addTarget(self, action: #selector(addToFavoritesTapped), for: .touchUpInside)
    }

    private func setupUI() {
        view.addSubviews(searchBar, resultLabel, addToFavoritesButton)

        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            resultLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            resultLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            resultLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            addToFavoritesButton.topAnchor.constraint(equalTo: resultLabel.bottomAnchor, constant: 20),
            addToFavoritesButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private func searchWeather(for city: String) {
        WeatherManager.shared.fetchWeather(for: city) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.weatherResponse = response
                    self.displayWeather(response)
                case .failure(let error):
                    self.resultLabel.text = "Error: \(error.localizedDescription)"
                    self.addToFavoritesButton.isHidden = true
                }
            }
        }
    }

    private func displayWeather(_ response: WeatherResponse) {
        let temp = AppManager.shared.isCelsius ? response.main.temp.toCelsius() : response.main.temp.toFahrenheit()
        let unit = AppManager.shared.isCelsius ? "°C" : "°F"
        resultLabel.text = """
        \(response.name)
        \(temp.formatted())\(unit)
        \(response.weather.first?.description.capitalizingFirstLetter() ?? "")
        """
        addToFavoritesButton.isHidden = false
    }

    @objc private func addToFavoritesTapped() {
        guard let response = weatherResponse else { return }
        AppManager.shared.addFavorite(response.name)

        let alert = UIAlertController(title: "Added!", message: "\(response.name) added to favorites", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension SearchViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        guard let text = searchBar.text, !text.isEmpty else { return }
        searchWeather(for: text)
    }
}
