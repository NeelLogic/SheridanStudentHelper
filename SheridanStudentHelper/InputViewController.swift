//
//  InputViewController.swift
//  SheridanStudentHelper
//
//  Created by Neel Paresh Solanki on 2026-06-08.
//

import UIKit

class InputViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var programTextField: UITextField!
    @IBOutlet weak var outputLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        nameTextField.delegate = self
        programTextField.delegate = self
        outputLabel.text = ""
    }

    @IBAction func submitPressed(_ sender: UIButton) {
        let name = nameTextField.text ?? ""
        let program = programTextField.text ?? ""

        if name.isEmpty || program.isEmpty {
            showAlert(title: "Missing Information",
                      message: "Please enter both name and program.")
        } else {
            outputLabel.text = "Name: \(name)\nProgram: \(program)"
            showAlert(title: "Success",
                      message: "Information submitted successfully.")
        }
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return textField.resignFirstResponder()
    }

    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)

        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */


