//
//  SettingsViewController.swift
//  BadWeather
//

import UIKit

class SettingsViewController: UIViewController {

    private let tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .insetGrouped)
        table.translatesAutoresizingMaskIntoConstraints = false
        return table
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Settings"
        view.backgroundColor = .systemBackground
        setupUI()
        tableView.delegate = self
        tableView.dataSource = self
    }

    private func setupUI() {
        view.addSubview(tableView)
        tableView.pin(to: view)
    }

    @objc private func toggleTemperatureUnit(_ sender: UISwitch) {
        AppManager.shared.toggleTemperatureUnit()
    }

    @objc private func clearCacheTapped() {
        WeatherManager.shared.clearCache()

        let alert = UIAlertController(title: "Cache Cleared", message: "Weather cache has been cleared", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension SettingsViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return 1
        case 1:
            return 2
        default:
            return 0
        }
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .value1, reuseIdentifier: "cell")

        switch indexPath.section {
        case 0:
            cell.textLabel?.text = "Temperature Unit"
            let toggle = UISwitch()
            toggle.isOn = AppManager.shared.isCelsius
            toggle.addTarget(self, action: #selector(toggleTemperatureUnit), for: .valueChanged)
            cell.accessoryView = toggle
            cell.detailTextLabel?.text = AppManager.shared.isCelsius ? "Celsius" : "Fahrenheit"

        case 1:
            if indexPath.row == 0 {
                cell.textLabel?.text = "Clear Cache"
                cell.textLabel?.textColor = .systemRed
            } else {
                cell.textLabel?.text = "About"
                cell.accessoryType = .disclosureIndicator
            }

        default:
            break
        }

        return cell
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0:
            return "Preferences"
        case 1:
            return "Actions"
        default:
            return nil
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        if indexPath.section == 1 {
            if indexPath.row == 0 {
                clearCacheTapped()
            } else {
                let alert = UIAlertController(
                    title: "BadWeather",
                    message: "Version 1.0\nA deliberately broken weather app for teaching debugging.",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
            }
        }
    }
}
