//
//  ListView.swift
//  Trial1
//
//  Created by Christofer Theodore on 11/03/26.
//

import SwiftUI

struct ListView: View {
    @State private var initialFood = [
        FoodModel(image_id: 1, name: "Nasi Babi 1", total_order: 10, notes: "Nice taste", price: 10000),
        FoodModel(image_id: 2, name: "Nasi Goreng 1", total_order: 9, notes: "Nice sambal", price: 30000),
        FoodModel(image_id: 3, name: "Nasi Soto 1", total_order: 8, notes: "Bit pricy", price: 20000),
        FoodModel(image_id: 4, name: "Nasi Babi 2", total_order: 7, notes: "Horrible taste", price: 40000),
        FoodModel(image_id: 5, name: "Nasi Goreng 2", total_order: 6, notes: "Nice taste", price: 13500),
        FoodModel(image_id: 6, name: "Nasi Soto 2", total_order: 5, notes: "Nice taste", price: 17500),
        FoodModel(image_id: 7, name: "Nasi Babi 3", total_order: 4, notes: "Nice taste", price: 20000),
        FoodModel(image_id: 8, name: "Nasi Goreng 3", total_order: 3, notes: "Nice taste", price: 70000),
        FoodModel(image_id: 9, name: "Nasi Soto 3", total_order: 2, notes: "Nice taste", price: 100000),
        
    ]
    
    var total_expense: Int {
        var total: Int = 0
        
        for food in initialFood {
            total += food.price * food.total_order
        }
        
        return total
    }
    @State private var isShowDetail = false
    var body: some View {
        NavigationStack{
            Text("Food Tracker").fontWeight(.bold).padding()
            HStack(alignment: .center){
                Image(systemName: "chevron.left")
                    .foregroundStyle(.blue)
                    .fontWeight(.bold)
                Spacer()
                Text("March 2026")
                    .fontWeight(.bold)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.blue)
                    .fontWeight(.bold)
            }
            .padding()
            HStack {
                Text("Expenses")
                    .fontWeight(.bold)
                    .font(Font.largeTitle.bold())
                Spacer()
                Text("Rp. \(total_expense)")
                    .foregroundStyle(.blue)
            }
            .padding()
            Spacer()
            ZStack(alignment: .bottomTrailing) {
                // Background
                ScrollView {
                    VStack(spacing: 3) {
                        ForEach(initialFood, id: \.id) { food in
                            NavigationLink {
                                DetailView(initialFood: initialFood, food: food)
                            } label: {
                                FoodRow(food: food)
                            }
                        }
                    }
                    .tint(.primary)
                    .padding()
                }
                Spacer()
                NavigationLink {
                    DetailView(initialFood: initialFood, food: nil)
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Circle().fill(Color.blue)) // Blur effect
                        .shadow(radius: 5)
                }
                .padding(16)
            }
        }
        
        
        Spacer()
    }
}
struct FoodRow: View {
    let food: FoodModel
    
    var body: some View {
        HStack {
            Image("\(food.image_id)")
                .resizable()
                .scaledToFit()
                .frame(width: 80)
            VStack(alignment: .leading) {
                Text(" \(food.name)")
                    .font(.headline)
                Text("Total order: \(food.total_order)")
                    .foregroundStyle(.secondary)
                    .font(.callout)
                Text(" \(food.notes)")
                    .foregroundStyle(.secondary)
                    .font(.callout)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)
        }
        .padding()
        .background(.gray.opacity(0.1))
        .cornerRadius(12)
    }
}
#Preview {
    ListView()
}
