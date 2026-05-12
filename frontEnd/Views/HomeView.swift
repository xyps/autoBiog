import SwiftUI

struct HomeView: View {
    @State private var showCalendar = false
    @State private var searchText = ""
    @State private var selectedCategory: Category? = nil
    @State private var showSearch = false
    @State private var records = RecordStorage.shared.getAllRecords()
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color(hex: "#FFF8E1"), Color(hex: "#E8F5E9")]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                HStack {
                    Button(action: {
                        showCalendar = true
                    }) {
                        Image(systemName: "calendar")
                            .foregroundColor(Color(hex: "#FF69B4"))
                            .font(.title)
                    }
                    
                    Spacer()
                    
                    Text("autoBiog")
                        .font(.title)
                        .foregroundColor(Color(hex: "#FF69B4"))
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    Button(action: {
                        showSearch = true
                    }) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(Color(hex: "#FF69B4"))
                            .font(.title)
                    }
                }
                .padding()
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        Button(action: {
                            selectedCategory = nil
                            refreshRecords()
                        }) {
                            Text("全部")
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(selectedCategory == nil ? Color(hex: "#FF69B4") : Color.white.opacity(0.8))
                                .foregroundColor(selectedCategory == nil ? .white : Color(hex: "#FF69B4"))
                                .cornerRadius(20)
                        }
                        
                        ForEach(Category.allCases, id: \.self) { category in
                            Button(action: {
                                selectedCategory = category
                                refreshRecords()
                            }) {
                                Text(category.rawValue)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedCategory == category ? Color(hex: "#FF69B4") : Color.white.opacity(0.8))
                                    .foregroundColor(selectedCategory == category ? .white : Color(hex: "#FF69B4"))
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                List {
                    ForEach(displayRecords, id: \.id) { record in
                        RecordCardView(record: record)
                            .background(Color(hex: record.category.color()))
                            .cornerRadius(16)
                            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                            .listRowSeparator(.hidden)
                    }
                }
                .listStyle(.plain)
                
                Spacer()
            }
            
            Button(action: {
                AppManager.shared.navigateTo(page: .record)
            }) {
                Image(systemName: "plus")
                    .foregroundColor(.white)
                    .font(.title)
                    .padding()
                    .background(Color(hex: "#FF69B4"))
                    .cornerRadius(50)
                    .shadow(color: Color(hex: "#FF69B4").opacity(0.5), radius: 10, x: 0, y: 5)
            }
            .position(x: UIScreen.main.bounds.width - 40, y: UIScreen.main.bounds.height - 100)
        }
        .sheet(isPresented: $showCalendar) {
            CalendarView(isPresented: $showCalendar)
        }
        .sheet(isPresented: $showSearch) {
            SearchView(searchText: $searchText, records: $records)
        }
    }
    
    private var displayRecords: [Record] {
        if let category = selectedCategory {
            return RecordStorage.shared.getRecordsByCategory(category)
        }
        if !searchText.isEmpty {
            return RecordStorage.shared.getRecordsWithKeyword(searchText)
        }
        return records
    }
    
    private func refreshRecords() {
        records = RecordStorage.shared.getAllRecords()
    }
}

struct RecordCardView: View {
    let record: Record
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(record.category.rawValue)
                    .font(.caption)
                    .foregroundColor(Color(hex: record.category.dotColor()))
                
                Spacer()
                
                Text(formatDate(record.date))
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            if let text = record.textContent {
                Text(text.prefix(100) + (text.count > 100 ? "..." : ""))
                    .foregroundColor(.black)
            }
            
            if let amount = record.totalAmount {
                Text("金额: \(amount)元")
                    .font(.caption)
                    .foregroundColor(Color(hex: "#FF69B4"))
            }
            
            if let weather = record.weather {
                Text("\(weather.icon()) \(weather.rawValue)")
                    .font(.caption)
                    .foregroundColor(Color(hex: "#4DD0E1"))
            }
            
            if let location = record.location {
                Text("📍 \(location)")
                    .font(.caption)
                    .foregroundColor(Color(hex: "#81C784"))
            }
        }
        .padding(12)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM-dd HH:mm"
        return formatter.string(from: date)
    }
}

struct SearchView: View {
    @Binding var searchText: String
    @Binding var records: [Record]
    
    var body: some View {
        VStack {
            HStack {
                TextField("搜索关键词", text: $searchText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                Button(action: {
                    searchText = ""
                }) {
                    Text("取消")
                        .foregroundColor(Color(hex: "#FF69B4"))
                        .padding()
                }
            }
            
            List {
                ForEach(RecordStorage.shared.getRecordsWithKeyword(searchText), id: \.id) { record in
                    RecordCardView(record: record)
                        .background(Color(hex: record.category.color()))
                        .cornerRadius(16)
                }
            }
        }
        .background(Color.white)
    }
}
