//
//  DetailView.swift
//  Trial1
//
//  Created by Christofer Theodore on 11/03/26.
//

import SwiftUI
import PhotosUI
import SwiftData

struct DetailView: View {
    let initialFood: [FoodModel]
    let food: FoodModel?
    // State property to hold the selected photo picker item
    @State private var selectedPhotoItem: PhotosPickerItem? = nil
    // State property to hold the actual image data once loaded
    @State private var selectedImage: Image? = nil
    @State private var food_name_select = "New Food"
    @State private var food_name_new = ""
    @State private var food_total_order = 1
    @State private var food_price = 0
    @State private var food_notes = ""
    @Environment(\.dismiss) private var dismiss
    init(initialFood: [FoodModel], food: FoodModel?) {
        self.initialFood = initialFood
        self.food = food
        _food_name_select = State(initialValue: food?.name ?? "New Food")
        _food_total_order = State(initialValue: food?.total_order ?? 1)
        _food_price = State(initialValue: food?.price ?? 0)
        _food_notes = State(initialValue: food?.notes ?? "")
    }

    var body: some View {
        Text("Detail View")
        Form {
            Section("Photo") {
                PhotosPicker(
                    selection: $selectedPhotoItem,
                    // Bind to the state item
                    matching: .images,
                    // Filter to only show images
                    photoLibrary: .shared()
                    // Use the shared photo library
                ) {
                    Label("Select a photo", systemImage: "photo")
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()
                .onChange(of: selectedPhotoItem) { newValue in
                    Task {
                        if let data = try? await newValue?.loadTransferable(type: Data.self),
                           let uiImage = UIImage(data: data) {
                            selectedImage = Image(uiImage: uiImage)
                        }
                    }
                }
                selectedImage?.resizable().scaledToFit()
            }
            Section("Detail") {
                HStack {
                    Image(systemName: "fork.knife")
                        .padding(.trailing, 20)
                    
                    Picker("", selection: $food_name_select) {
                        Text("New Food").tag("New Food")
                        ForEach(initialFood) { food in
                            Text("\(food.name)").tag(food.name)
                        }
                    }
                    .scaledToFill()
                }
                HStack {
                    Image(systemName: "plus")
                        .padding(.trailing, 20)
                    Spacer()
                    TextField("New Food", text: $food_name_new)
                        .multilineTextAlignment(.trailing)
                        .disabled(food_name_select != "New Food")
                        .opacity(food_name_select != "New Food" ? 0.5 : 1.0)
                        .foregroundColor(food_name_select != "New Food" ? .gray : .primary)
                        .scaledToFill()
                }
                HStack {
                    Text("# order")
                        .frame(width: 50, alignment:.leading)
                        .padding(.trailing, 20)
                    Spacer()
                    TextField("1", value: $food_total_order, format: .number)
                        .multilineTextAlignment(.trailing)
                        .scaledToFill()
                        .padding(.trailing, 20)
                    
                    Stepper(value: $food_total_order, in: 1...100) {
                        Text("Stepper")
                    }
                    .labelsHidden()
                }
                HStack() {
                    Text("Rp.")
                        .frame(width: 50, alignment:.leading)
                        .padding(.trailing, 20)
                    Spacer()
                    TextField("", value: $food_price, format: .number)
                        .multilineTextAlignment(.trailing)
                        .scaledToFill()
                        .padding(.trailing, 20)
                }
                HStack {
                    Image(systemName: "pencil.and.list.clipboard")
                        .padding(.trailing, 20)
                    Spacer()
                    TextField("Notes", text: $food_notes)
                        .multilineTextAlignment(.trailing)
                        .scaledToFill()
                        .padding(.trailing, 20)
                }
                Button("Submit") {
                    dismiss()
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}
#Preview {
//    let food_temp = {}
    
    @State var initialFood = [
        FoodModel(image_id: 0, name: "New Food", total_order: 10, notes: "Nice taste", price: 10000),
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
    DetailView(initialFood: initialFood, food: nil)
}
