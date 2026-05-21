//
//  ViewController.swift
//  Counter
//
//  Created by Eduard Ptushko on 19.05.2026.
//

import UIKit

class ViewController: UIViewController {
    private var counter: Int = 0

    @IBOutlet private weak var countLabel: UILabel!
    @IBOutlet private weak var historyTextView: UITextView!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction private func resetCounter(_ sender: Any) {
        counter = 0
        countLabel.text = "\(counter)"
        addToHistoryText(text: "значение сброшено")
    }

    @IBAction private func decreaseCounter(_ sender: Any) {
        if counter <= 0 {
            addToHistoryText(text: "попытка уменьшить значение счетчика ниже 0")
        } else {
            counter -= 1
            countLabel.text = "\(counter)"
            addToHistoryText(text: "значение изменено на -1")
        }
    }

    @IBAction private func increaseCounter(_ sender: Any) {
        counter += 1
        countLabel.text = "\(counter)"
        addToHistoryText(text: "значение изменено на +1")
    }

    private func addToHistoryText(text: String) {
        let text =
            "\(Date.now.formatted(date: .abbreviated, time: .standard)): \(text)"
        historyTextView.text += "\n\(text)"
    }
}
