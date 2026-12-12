//
//  ReservasViewController.swift
//  MuseoApp
//
//  Created by Manuel on 11/12/26.
//

import UIKit

class ReservasViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tblReservas: UITableView!
    @IBOutlet weak var lblVacio: UILabel!

    private var reservas: [Reserva] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Reservas"

        tblReservas.dataSource = self
        tblReservas.delegate = self
        tblReservas.rowHeight = UITableView.automaticDimension
        tblReservas.estimatedRowHeight = 110
        tblReservas.backgroundColor = .clear
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        reservas = ReservaStore.shared.reservas
        tblReservas.reloadData()
        lblVacio.isHidden = !reservas.isEmpty
    }

    // MARK: - UITableViewDataSource

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return reservas.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ReservaCell", for: indexPath) as! ReservaCell
        cell.configurar(con: reservas[indexPath.row])
        return cell
    }
}

class ReservaCell: UITableViewCell {

    @IBOutlet weak var lblActividad: UILabel!
    @IBOutlet weak var lblVisitante: UILabel!
    @IBOutlet weak var lblTurnoModalidad: UILabel!
    @IBOutlet weak var lblCantidadImporte: UILabel!

    func configurar(con reserva: Reserva) {
        lblActividad.text = reserva.actividad
        lblVisitante.text = "Visitante: \(reserva.visitante)"
        lblTurnoModalidad.text = "\(reserva.turno) · \(reserva.modalidad)"
        lblCantidadImporte.text = "\(reserva.cantidad) entradas · \(String(format: "S/ %.2f", reserva.importe))"
    }
}
