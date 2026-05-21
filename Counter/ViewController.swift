//
//  ViewController.swift
//  Counter
//
//  Created by Eduard Ptushko on 19.05.2026.
//

import UIKit

final class ViewController: UIViewController {

    @IBOutlet private weak var countLabel: UILabel!
    @IBOutlet private weak var historyTextView: UITextView!
    
    private var counter: Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        
        countLabel.text = "\(counter)"
        historyTextView.text = "История изменений:"
    }

    @IBAction private func resetButtonTapped(_ sender: Any) {
        counter = 0
        countLabel.text = "\(counter)"
        addToHistoryText("значение сброшено")
    }

    @IBAction private func decreaseButtonTapped(_ sender: Any) {
        if counter <= 0 {
            addToHistoryText("попытка уменьшить значение счетчика ниже 0")
        } else {
            counter -= 1
            countLabel.text = "\(counter)"
            addToHistoryText("значение изменено на -1")
        }
    }

    @IBAction private func increaseButtonTapped(_ sender: Any) {
        counter += 1
        countLabel.text = "\(counter)"
        addToHistoryText("значение изменено на +1")
    }

    private func addToHistoryText(_ text: String) {
        let text =
            "\(Date.now.formatted(date: .abbreviated, time: .standard)): \(text)"
        historyTextView.text += "\n\(text)"
        
        historyTextView.scrollRangeToVisible(
            NSRange(
                location: historyTextView.text.count - 1,
                length: 1
            )
        )
    }
}
