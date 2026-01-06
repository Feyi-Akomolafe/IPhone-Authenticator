//
//  Item.swift
//  PhoneAuthAuthenticator
//
//  Created by Feyi Akomolafe on 2026-01-06.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
