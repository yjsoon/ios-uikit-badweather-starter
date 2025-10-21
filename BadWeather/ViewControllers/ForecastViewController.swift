//
//  ForecastViewController.swift
//  BadWeather
//

import UIKit

class ForecastViewController: UIViewController {

    var cityName: String?
    private var forecastItems: [ForecastItem] = []

    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 100, height: 140)
        layout.minimumInteritemSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)

        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .systemBackground
        cv.register(ForecastCollectionViewCell.self, forCellWithReuseIdentifier: ForecastCollectionViewCell.identifier)
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "5-Day Forecast"
        view.backgroundColor = .systemBackground
        setupUI()
        collectionView.delegate = self
        collectionView.dataSource = self
        loadForecast()
    }

    private func setupUI() {
        view.addSubviews(titleLabel, collectionView)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            collectionView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.heightAnchor.constraint(equalToConstant: 140)
        ])
    }

    private func loadForecast() {
        guard let city = cityName else { return }
        titleLabel.text = "\(city) - 5 Day Forecast"

        WeatherManager.shared.fetchForecast(for: city) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.forecastItems = Array(response.list.prefix(5))
                    self.collectionView.reloadData()
                case .failure(let error):
                    print("Forecast error: \(error)")
                }
            }
        }
    }
}

extension ForecastViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return forecastItems.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ForecastCollectionViewCell.identifier, for: indexPath) as? ForecastCollectionViewCell else {
            return UICollectionViewCell()
        }
        cell.configure(with: forecastItems[indexPath.row], isCelsius: AppManager.shared.isCelsius)
        return cell
    }
}
