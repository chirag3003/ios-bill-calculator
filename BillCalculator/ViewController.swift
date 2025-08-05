//
//  ViewController.swift
//  BillCalculator
//
//  Created by SDC-USER on 05/08/25.
//

import UIKit

class ViewController: UIViewController {

    
    
    @IBOutlet weak var splitAmountLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    @IBOutlet weak var calculatedText: UILabel!
    @IBOutlet weak var peopleLabel: UILabel!
    @IBOutlet weak var peopleInput: UIStepper!
    @IBOutlet weak var amountInput: UITextField!
    @IBOutlet weak var tipInput: UISlider!
    @IBOutlet weak var tipLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func onInputChange(_ sender: Any) {
        let amount = Double(amountInput.text ?? "0") ?? 0
        let tip = Int(tipInput.value)
        let tipAmt = amount * Double(tip) / 100.0
        let totalAmt = amount + tipAmt
        let nOfPeople = Int(peopleInput.value)
        var splitAmt = totalAmt / Double(nOfPeople)
        splitAmt = round(100 * splitAmt) / 100
        
        tipLabel.text = "\(tip)%"
        peopleLabel.text = "Number of people: \(nOfPeople)"
        calculatedText.text = "Rs. \(String(tipAmt))"
        amountLabel.text = "Rs. \(totalAmt)"
        splitAmountLabel.text = "Rs. \(splitAmt) per person"
        
    }
    
}

