//
//  ActividadCell.swift
//  MuseoApp
//
//  Created by Manuel on 11/12/26.
//

import UIKit

class ActividadCell: UICollectionViewCell {

    @IBOutlet weak var vistaIcono: UIView!
    @IBOutlet weak var imgIcono: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblTarifa: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()

        contentView.layer.cornerRadius = 14
        contentView.layer.masksToBounds = true
        contentView.backgroundColor = .white

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.08
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.masksToBounds = false

        vistaIcono.layer.cornerRadius = 22
        vistaIcono.layer.masksToBounds = true
    }

    func configurar(con actividad: Actividad) {
        lblNombre.text = actividad.nombre
        lblTarifa.text = String(format: "S/ %.2f", actividad.tarifa)
        imgIcono.image = UIImage(systemName: actividad.icono)
        imgIcono.tintColor = .white
    }
}
