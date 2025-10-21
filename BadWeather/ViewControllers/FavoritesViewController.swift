//
//  FavoritesViewController.swift
//  BadWeather
//

import UIKit

class FavoritesViewController: UIViewController {

    private var weatherResponses: [WeatherResponse] = []

    private let tableView: UITableView = {
        let table = UITableView()
        table.register(WeatherTableViewCell.self, forCellReuseIdentifier: WeatherTableViewCell.identifier)
        table.translatesAutoresizingMaskIntoConstraints = false
        return table
    }()

    private let emptyLabel: UILabel = {
        let label = UILabel()
        label.text = "No favorite cities yet"
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Favorites"
        view.backgroundColor = .systemBackground
        setupUI()
        tableView.delegate = self
        tableView.dataSource = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadFavorites()
    }

    private func setupUI() {
        view.addSubviews(tableView, emptyLabel)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    private func loadFavorites() {
        weatherResponses.removeAll()
        let favorites = AppManager.shared.favoriteCities

        guard !favorites.isEmpty else {
            emptyLabel.isHidden = false
            tableView.isHidden = true
            return
        }

        emptyLabel.isHidden = true
        tableView.isHidden = false

        for city in favorites {
            WeatherManager.shared.fetchWeather(for: city) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let response):
                        self.weatherResponses.append(response)
                        self.tableView.reloadData()
                    case .failure(let error):
                        print("Error loading \(city): \(error)")
                    }
                }
            }
        }
    }
}

extension FavoritesViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return weatherResponses.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: WeatherTableViewCell.identifier, for: indexPath) as? WeatherTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: weatherResponses[indexPath.row], isCelsius: AppManager.shared.isCelsius)
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let city = weatherResponses[indexPath.row].name
            AppManager.shared.removeFavorite(city)
            weatherResponses.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)

            if weatherResponses.isEmpty {
                emptyLabel.isHidden = false
                tableView.isHidden = true
            }
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let forecastVC = ForecastViewController()
        forecastVC.cityName = weatherResponses[indexPath.row].name
        navigationController?.pushViewController(forecastVC, animated: true)
    }
}
