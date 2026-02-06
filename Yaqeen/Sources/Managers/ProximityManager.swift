//
//  ProximityManager.swift
//  Yaqeen
//
//  Gestionnaire de détection de proximité pour le suivi des Rakaats
//  Utilise le capteur de proximité iOS pour détecter les Sujuds
//

import Foundation
import UIKit
import Combine

class ProximityManager: ObservableObject {
    @Published var rakaatCount = 0
    private var isNear = false

    init() {
        UIDevice.current.isProximitySensingEnabled = true
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(proximityChanged),
            name: UIDevice.proximityStateDidChangeNotification,
            object: nil
        )
    }

    @objc func proximityChanged() {
        let state = UIDevice.current.proximityState
        if state && !isNear {
            // L'utilisateur est en Sujud (proche du capteur)
            isNear = true
        } else if !state && isNear {
            // L'utilisateur se relève
            isNear = false
            rakaatCount += 1
            triggerHapticFeedback()
        }
    }

    private func triggerHapticFeedback() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        UIDevice.current.isProximitySensingEnabled = false
    }
}
