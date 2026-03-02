//
//  FulfillmentViewModel.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//


import SwiftUI

@Observable
class FulfillmentViewModel {
    var selectedType: FulfillmentType? = nil
    var deliveryAddress: Address? = nil
    var isAddressConfirmed: Bool = false
    
    var canProceed: Bool {
        switch selectedType {
        case .pickup: return true
        case .delivery: return isAddressConfirmed && deliveryAddress != nil
        case nil: return false
        }
    }
}