//
//  ReservasViewController.swift
//  MuseoApp
//
//  Created by Manuel on 11/12/26.
//

import UIKit

class ReservasViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Reservas"
        let label = UILabel()
        label.text = "Reservas"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        
    }
    

    

}
