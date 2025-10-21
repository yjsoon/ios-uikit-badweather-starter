//
//  ForecastCollectionViewCell.swift
//  BadWeather
//

import UIKit

class ForecastCollectionViewCell: UICollectionViewCell {
    static let identifier = "ForecastCollectionViewCell"

    private let dayLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let temperatureLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let iconLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 32)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 12

        contentView.addSubviews(dayLabel, iconLabel, temperatureLabel)

        NSLayoutConstraint.activate([
            dayLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            dayLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            dayLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),

            iconLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            temperatureLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            temperatureLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            temperatureLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8)
        ])
    }

    func configure(with forecast: ForecastItem, isCelsius: Bool) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "EEE"
        let date = Date(timeIntervalSince1970: TimeInterval(forecast.dt))
        dayLabel.text = dateFormatter.string(from: date)

        let temp = isCelsius ? forecast.main.temp.toCelsius() : forecast.main.temp.toFahrenheit()
        let unit = isCelsius ? "°C" : "°F"
        temperatureLabel.text = "\(temp.formatted())\(unit)"

        if let weather = forecast.weather.first {
            switch weather.main.lowercased() {
            case "clear":
                iconLabel.text = "☀️"
            case "clouds":
                iconLabel.text = "☁️"
            case "rain":
                iconLabel.text = "🌧️"
            case "snow":
                iconLabel.text = "❄️"
            default:
                iconLabel.text = "🌤️"
            }
        }
    }
}
