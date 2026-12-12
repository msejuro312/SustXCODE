//
//  CatalogoViewController.swift
//  MuseoApp
//
//  Created by Manuel on 11/12/26.
//

import UIKit

class CatalogoViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var clvActividades: UICollectionView!

    private let actividades: [Actividad] = [
        Actividad(nombre: "Cerámica", tarifa: 15.00, icono: "paintpalette.fill"),
        Actividad(nombre: "Grabado", tarifa: 12.00, icono: "pencil.tip"),
        Actividad(nombre: "Fósiles", tarifa: 8.00, icono: "fossil.shell.fill"),
        Actividad(nombre: "Astronomía", tarifa: 10.00, icono: "moon.stars.fill")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Catálogo"
        clvActividades.dataSource = self
        clvActividades.delegate = self
        clvActividades.backgroundColor = .clear
    }

    // MARK: - UICollectionViewDataSource

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return actividades.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ActividadCell", for: indexPath) as! ActividadCell
        cell.configurar(con: actividades[indexPath.item])
        return cell
    }

    // MARK: - UICollectionViewDelegateFlowLayout

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let ancho = (collectionView.bounds.width - 48) / 2
        return CGSize(width: ancho, height: 150)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 16
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 16
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let actividad = actividades[indexPath.item]
        performSegue(withIdentifier: "mostrarFormulario", sender: actividad)
        collectionView.deselectItem(at: indexPath, animated: true)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "mostrarFormulario",
           let destino = segue.destination as? FormularioViewController,
           let actividad = sender as? Actividad {
            destino.actividad = actividad
        }
    }
}
