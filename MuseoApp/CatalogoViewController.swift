//
//  CatalogoViewController.swift
//  MuseoApp
//
//  Created by Manuel on 11/12/26.
//

import UIKit

class CatalogoViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Catálogo"
        let label = UILabel()
        label.text = "Catálogo"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        
    }
    

    

}
