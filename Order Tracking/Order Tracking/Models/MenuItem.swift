//
//  MenuItem.swift
//  Order Tracking
//
//  Created by ibsol_mac on 02/03/2026.
//
import Foundation

// MenuItem.swift
struct MenuItem: Identifiable, Codable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let category: String
    let imageURL: String
    let isAvailable: Bool
}

// Order.swift
struct Order: Identifiable, Codable {
    let id: String
    let userId: String
    let items: [CartItem]
    let totalAmount: Double
    let fulfillmentType: FulfillmentType
    let deliveryAddress: Address?   // nil if pickup
    let status: OrderStatus
    let createdAt: Date
}

enum FulfillmentType: String, Codable {
    case pickup
    case delivery
}

enum OrderStatus: String, Codable {
    case pending
    case confirmed
    case preparing
    case readyForPickup
    case outForDelivery
    case delivered
    case cancelled
}

// Cart.swift
struct CartItem: Identifiable, Codable {
    let id: String
    let menuItem: MenuItem
    var quantity: Int
}

// Address.swift
struct Address: Codable, Equatable {
    let street: String
    let city: String
    let postalCode: String
}

// User.swift
struct User: Identifiable, Codable, Equatable {
    let id: String
    let name: String
    let email: String
    let phone: String?
    var savedAddresses: [Address]
}
