//
//  FormularioViewController.swift
//  MuseoApp
//
//  Created by Manuel on 12/12/26.
//

import UIKit

class FormularioViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {

    var actividad: Actividad?

    @IBOutlet weak var lblActividad: UILabel!
    @IBOutlet weak var lblTarifa: UILabel!
    @IBOutlet weak var txtNombre: UITextField!
    @IBOutlet weak var txtCantidad: UITextField!
    @IBOutlet weak var pvTurno: UIPickerView!
    @IBOutlet weak var scModalidad: UISegmentedControl!

    private let turnos = ["Mañana", "Tarde"]

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Formulario"
        configurarVista()

        pvTurno.dataSource = self
        pvTurno.delegate = self
        pvTurno.selectRow(0, inComponent: 0, animated: false)

        scModalidad.selectedSegmentIndex = 0
        txtCantidad.keyboardType = .numberPad

        let tap = UITapGestureRecognizer(target: self, action: #selector(ocultarTeclado))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    private func configurarVista() {
        guard let actividad else { return }

        lblActividad.text = actividad.nombre
        lblTarifa.text = String(format: "Tarifa por entrada: S/ %.2f", actividad.tarifa)
    }

    @objc private func ocultarTeclado() {
        view.endEditing(true)
    }

    // MARK: - UIPickerViewDataSource

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return turnos.count
    }

    // MARK: - UIPickerViewDelegate

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return turnos[row]
    }

    private func turnoSeleccionado() -> String {
        return turnos[pvTurno.selectedRow(inComponent: 0)]
    }

    private func modalidadSeleccionada() -> String {
        return scModalidad.selectedSegmentIndex == 0 ? "Libre" : "Guiada"
    }

    @IBAction func btnGuardarTarea(_ sender: UIButton) {
        let nombre = txtNombre.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let cantidadTexto = txtCantidad.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        guard let actividad else { return }

        if nombre.isEmpty {
            mostrarAlerta(mensaje: "Ingrese el nombre del visitante.")
            return
        }

        guard let cantidad = Int(cantidadTexto), cantidad > 0 else {
            mostrarAlerta(mensaje: "Ingrese una cantidad entera mayor que cero.")
            return
        }

        let importe = actividad.tarifa * Double(cantidad)

        let reserva = Reserva(
            actividad: actividad.nombre,
            visitante: nombre,
            turno: turnoSeleccionado(),
            modalidad: modalidadSeleccionada(),
            cantidad: cantidad,
            importe: importe
        )

        ReservaStore.shared.agregar(reserva)
        navigationController?.popViewController(animated: true)
    }

    private func mostrarAlerta(mensaje: String) {
        let alerta = UIAlertController(
            title: "Datos inválidos",
            message: mensaje,
            preferredStyle: .alert
        )
        alerta.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(alerta, animated: true)
    }
}
