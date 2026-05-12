import SwiftUI

struct CalendarView: View {
    @Binding var isPresented: Bool
    @State private var selectedDate = Date()
    @State private var selectedYear = Calendar.current.component(.year, from: Date())
    @State private var selectedMonth = Calendar.current.component(.month, from: Date())
    
    private let weekDays = ["日", "一", "二", "三", "四", "五", "六"]
    
    var body: some View {
        ZStack {
            Color.white.opacity(0.95)
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                HStack {
                    Button(action: {
                        selectedYear -= 1
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(hex: "#FF69B4"))
                    }
                    
                    Picker(selection: $selectedMonth, label: Text("")) {
                        ForEach(1...12, id: \.self) { month in
                            Text("\(month)月")
                                .foregroundColor(Color(hex: "#FF69B4"))
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Text("\(selectedYear)")
                        .font(.title)
                        .foregroundColor(Color(hex: "#FF69B4"))
                    
                    Button(action: {
                        selectedYear += 1
                    }) {
                        Image(systemName: "chevron.right")
                            .foregroundColor(Color(hex: "#FF69B4"))
                    }
                }
                .padding()
                
                HStack(spacing: 0) {
                    ForEach(weekDays, id: \.self) { day in
                        Text(day)
                            .frame(maxWidth: .infinity)
                            .foregroundColor(Color(hex: "#FF69B4"))
                            .font(.caption)
                    }
                }
                
                let days = getDaysInMonth(year: selectedYear, month: selectedMonth)
                let firstWeekday = getFirstWeekday(year: selectedYear, month: selectedMonth)
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
                    ForEach(0..<firstWeekday, id: \.self) { _ in
                        Text("")
                    }
                    
                    ForEach(days, id: \.self) { day in
                        Button(action: {
                            selectedDate = Calendar.current.date(from: DateComponents(year: selectedYear, month: selectedMonth, day: day)) ?? Date()
                            showDayRecords(date: selectedDate)
                        }) {
                            VStack {
                                Text("\(day)")
                                    .foregroundColor(isToday(year: selectedYear, month: selectedMonth, day: day) ? Color(hex: "#FF69B4") : .black)
                                    .font(.headline)
                                
                                if hasRecords(year: selectedYear, month: selectedMonth, day: day) {
                                    Circle()
                                        .fill(getDotColor(year: selectedYear, month: selectedMonth, day: day))
                                        .frame(width: 6, height: 6)
                                }
                            }
                        }
                        .frame(height: 40)
                    }
                }
                
                Spacer()
                
                Button(action: {
                    isPresented = false
                }) {
                    Text("关闭")
                        .foregroundColor(Color(hex: "#FF69B4"))
                        .padding()
                }
            }
        }
    }
    
    private func getDaysInMonth(year: Int, month: Int) -> [Int] {
        let range = Calendar.current.range(of: .day, in: .month, for: DateComponents(year: year, month: month).date!)!
        return Array(range)
    }
    
    private func getFirstWeekday(year: Int, month: Int) -> Int {
        let date = DateComponents(year: year, month: month, day: 1).date!
        return Calendar.current.component(.weekday, from: date) - 1
    }
    
    private func isToday(year: Int, month: Int, day: Int) -> Bool {
        let today = Date()
        let todayYear = Calendar.current.component(.year, from: today)
        let todayMonth = Calendar.current.component(.month, from: today)
        let todayDay = Calendar.current.component(.day, from: today)
        return year == todayYear && month == todayMonth && day == todayDay
    }
    
    private func hasRecords(year: Int, month: Int, day: Int) -> Bool {
        let date = DateComponents(year: year, month: month, day: day).date!
        return !RecordStorage.shared.getRecordsByDate(date).isEmpty
    }
    
    private func getDotColor(year: Int, month: Int, day: Int) -> Color {
        let date = DateComponents(year: year, month: month, day: day).date!
        let records = RecordStorage.shared.getRecordsByDate(date)
        if let firstRecord = records.first {
            return Color(hex: firstRecord.category.dotColor())
        }
        return Color.gray
    }
    
    private func showDayRecords(date: Date) {
        let records = RecordStorage.shared.getRecordsByDate(date)
        if !records.isEmpty {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            let dateString = formatter.string(from: date)
            
            var message = "\(dateString)\n\n"
            for record in records {
                if let text = record.textContent {
                    message += "\(record.category.rawValue): \(text.prefix(50))...\n\n"
                } else {
                    message += "\(record.category.rawValue)\n\n"
                }
            }
            
            let alert = UIAlertController(title: "当日记录", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "确定", style: .default))
            UIApplication.shared.windows.first?.rootViewController?.present(alert, animated: true)
        }
    }
}
