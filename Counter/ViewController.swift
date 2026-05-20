//
//  ViewController.swift
//  Counter
//
//  Created by Eduard Ptushko on 19.05.2026.
//

import UIKit

class ViewController: UIViewController {
    private var counter: Int = 0

    @IBOutlet weak var countLabel: UILabel!
    @IBOutlet weak var historyTextView: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func resetButton(_ sender: Any) {
        counter = 0
        countLabel.text = "\(counter)"
        let text = "\(Date.now.formatted(date: .abbreviated, time: .standard)): значение сброшено"
        historyTextView.text += "\n\(text)"
    }
    
    @IBAction func decreaseButton(_ sender: Any) {
        if counter <= 0 {
            let text = "\(Date.now.formatted(date: .abbreviated, time: .standard)): попытка уменьшить значение счетчика ниже 0"
            historyTextView.text += "\n\(text)"
        } else {
            counter -= 1
            countLabel.text = "\(counter)"
            let text = "\(Date.now.formatted(date: .abbreviated, time: .standard)): значение изменено на -1"
            historyTextView.text += "\n\(text)"
        }
    }
    
    @IBAction func increaseButton(_ sender: Any) {
        counter += 1
        countLabel.text = "\(counter)"
        let text = "\(Date.now.formatted(date: .abbreviated, time: .standard)): значение изменено на +1"
        historyTextView.text += "\n\(text)"
    }
}

