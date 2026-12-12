//
//  ReservaStore.swift
//  MuseoApp
//
//  Created by Manuel on 11/12/26.
//

import Foundation

final class ReservaStore {
    static let shared = ReservaStore()

    private(set) var reservas: [Reserva] = []

    private init() {}

    func agregar(_ reserva: Reserva) {
        reservas.append(reserva)
    }
}
