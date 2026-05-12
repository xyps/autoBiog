import SwiftUI

struct RecordView: View {
    @State private var category: Category = .默认
    @State private var totalAmount = ""
    @State private var details = ""
    @State private var largeExpense = ""
    @State private var selectedWeather: WeatherType?
    @State private var location = ""
    @State private var textContent = ""
    @State private var foodImages: [String] = []
    @State private var drinkImages: [String] = []
    @State private var imageContent: [String] = []
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color(hex: "#EDE7F6"), Color(hex: "#E8F5E9")]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
            
            ScrollView {
                VStack(spacing: 20) {
                    Section(header: Text("类型选择").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(Category.allCases, id: \.self) { cat in
                                    Button(action: {
                                        category = cat
                                    }) {
                                        Text(cat.rawValue)
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 8)
                                            .background(category == cat ? Color(hex: "#FF69B4") : Color.white.opacity(0.8))
                                            .foregroundColor(category == cat ? .white : Color(hex: "#FF69B4"))
                                            .cornerRadius(20)
                                    }
                                }
                            }
                        }
                    }
                    
                    Section(header: Text("记账").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        TextField("总额", text: $totalAmount)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(12)
                        
                        TextField("明细", text: $details)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(12)
                        
                        TextField("大额支出", text: $largeExpense)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(12)
                    }
                    
                    Section(header: Text("美食").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        HStack {
                            Button(action: {
                                foodImages.append(UUID().uuidString)
                            }) {
                                Image(systemName: "camera")
                                    .foregroundColor(Color(hex: "#FF69B4"))
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(12)
                            }
                            
                            ForEach(foodImages, id: \.self) { _ in
                                Image(systemName: "photo")
                                    .foregroundColor(Color(hex: "#FF69B4"))
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(12)
                            }
                        }
                    }
                    
                    Section(header: Text("饮品").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        HStack {
                            Button(action: {
                                drinkImages.append(UUID().uuidString)
                            }) {
                                Image(systemName: "camera")
                                    .foregroundColor(Color(hex: "#FF69B4"))
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(12)
                            }
                            
                            ForEach(drinkImages, id: \.self) { _ in
                                Image(systemName: "cup.fill")
                                    .foregroundColor(Color(hex: "#FF69B4"))
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(12)
                            }
                        }
                    }
                    
                    Section(header: Text("天气").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        HStack(spacing: 16) {
                            ForEach(WeatherType.allCases, id: \.self) { weather in
                                Button(action: {
                                    selectedWeather = selectedWeather == weather ? nil : weather
                                }) {
                                    VStack {
                                        Text(weather.icon())
                                            .font(.title)
                                        Text(weather.rawValue)
                                            .font(.caption)
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(selectedWeather == weather ? Color(hex: "#FF69B4").opacity(0.2) : Color.white.opacity(0.8))
                                    .cornerRadius(12)
                                }
                            }
                        }
                    }
                    
                    Section(header: Text("定位").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        TextField("位置", text: $location)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(12)
                    }
                    
                    Section(header: Text("文字记录").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        TextEditor(text: $textContent)
                            .frame(height: 150)
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(12)
                    }
                    
                    Section(header: Text("图片记录").foregroundColor(Color(hex: "#FF69B4")).font(.headline)) {
                        HStack {
                            Button(action: {
                                imageContent.append(UUID().uuidString)
                            }) {
                                Image(systemName: "camera")
                                    .foregroundColor(Color(hex: "#FF69B4"))
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(12)
                            }
                            
                            ForEach(imageContent, id: \.self) { _ in
                                Image(systemName: "photo")
                                    .foregroundColor(Color(hex: "#FF69B4"))
                                    .padding()
                                    .background(Color.white.opacity(0.8))
                                    .cornerRadius(12)
                            }
                        }
                    }
                    
                    Button(action: {
                        saveRecord()
                        clearForm()
                    }) {
                        Text("保存记录")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color(hex: "#FF69B4"))
                            .cornerRadius(12)
                            .padding(.horizontal, 20)
                    }
                }
                .padding()
            }
        }
        .onAppear {
            startAutoSave()
        }
    }
    
    private func saveRecord() {
        let record = Record(
            id: UUID().uuidString,
            date: Date(),
            category: category,
            totalAmount: totalAmount.isEmpty ? nil : Double(totalAmount),
            details: details.isEmpty ? nil : details,
            largeExpense: largeExpense.isEmpty ? nil : Double(largeExpense),
            foodImages: foodImages.isEmpty ? nil : foodImages,
            drinkImages: drinkImages.isEmpty ? nil : drinkImages,
            weather: selectedWeather,
            location: location.isEmpty ? nil : location,
            textContent: textContent.isEmpty ? nil : textContent,
            imageContent: imageContent.isEmpty ? nil : imageContent,
            createdAt: Date(),
            updatedAt: Date()
        )
        RecordStorage.shared.addRecord(record)
    }
    
    private func clearForm() {
        category = .默认
        totalAmount = ""
        details = ""
        largeExpense = ""
        selectedWeather = nil
        location = ""
        textContent = ""
        foodImages = []
        drinkImages = []
        imageContent = []
    }
    
    private func startAutoSave() {
        Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { _ in
            if !textContent.isEmpty || !totalAmount.isEmpty || !details.isEmpty {
                let record = Record(
                    id: UUID().uuidString,
                    date: Date(),
                    category: category,
                    totalAmount: totalAmount.isEmpty ? nil : Double(totalAmount),
                    details: details.isEmpty ? nil : details,
                    largeExpense: largeExpense.isEmpty ? nil : Double(largeExpense),
                    foodImages: foodImages.isEmpty ? nil : foodImages,
                    drinkImages: drinkImages.isEmpty ? nil : drinkImages,
                    weather: selectedWeather,
                    location: location.isEmpty ? nil : location,
                    textContent: textContent.isEmpty ? nil : textContent,
                    imageContent: imageContent.isEmpty ? nil : imageContent,
                    createdAt: Date(),
                    updatedAt: Date()
                )
                RecordStorage.shared.addRecord(record)
            }
        }
    }
}
