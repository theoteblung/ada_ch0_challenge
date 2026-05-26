//
//  StockModel.swift
//  Trial1
//
//  Created by Christofer Theodore on 17/04/26.
//

import Foundation

enum StockCategory: String, CaseIterable {
    case commodity
    case stock
    
}
struct StockModel: Identifiable {
    var id = UUID()
    var ticker: String
    var category: StockCategory
    var name: String
    var speciality: [String]
    var profit_ratio: Double
    var eps: Double
    var market_cap: Double
    var dividen: Double
    var debt_equity: Double
    var stockHistory: [StockHistoryModel]
    var stockQuantity: [StockInventoryModel]
}
struct StockHistoryModel: Identifiable {
    var id = UUID()
    var date: Date
    var price: Double
}
struct StockInventoryModel: Identifiable {
    var id = UUID()
    var date: Date
    var price: Double
    var qty: Int
}
struct StockNewsModel: Identifiable {
    var id = UUID()
    var date: Date
    var content: String
    
    // negative mean the effect can reduce the stock price
    // positive mean ..
    var commodityEffect: Double
    var stockEffect: Double
    
    //the problem is the effect vary depends on stock category. all us equities maybe -20% but all commodities + 20%
    
//    what do you think about news data structure?
//        1 news has effect like all stock -20% or all commodities type +20%
}
