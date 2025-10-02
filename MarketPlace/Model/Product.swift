//
//  marketItem.swift
//  MarketPlace
//
//  Created by Samuel Cho on 22/8/2025.
//

import UIKit
import Firebase
import FirebaseAuth
import FirebaseFirestore

enum ProductCondition: String, Codable {
    case new = "new"
    case secondHand = "second-hand"
}

struct Product: Codable {
    let productName: String
    let productDetail: String
    let price: Double
    let productCondition: ProductCondition
    let sellerID: String  // 🔑 Firebase UID of the seller
    let timestamp : Date
        
}



extension Product {
    var dictionary: [String: Any] {
        return [
            "productName": productName,
            "productDetail": productDetail,
            "price": price,
            "productCondition": productCondition.rawValue,
            "sellerID": sellerID,
            "timestamp": Timestamp(date: timestamp)
        ]
    }
}


