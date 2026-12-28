//
//  ViewController.swift
//  OMSAlertControllerDemo
//
//  Created by Mattia Confalonieri on 28/12/2026.
//

import UIKit
import OMSAlertController

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        let alert = OMSAlertController(
            title: "OMSAlertController",
            description: "Swift Package Manager integration test.",
            image: nil,
            style: .alert
        )

        let action = OMSAlertAction(
            title: "OK",
            style: .default
        )

        alert.addAction(action)

        present(alert, animated: true, completion: nil)
    }


}

