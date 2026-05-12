import Foundation

class RecordStorage {
    static let shared = RecordStorage()
    private let fileName = "records.csv"
    
    private var records: [Record] = []
    
    private init() {
        loadRecords()
    }
    
    private func getFilePath() -> URL {
        let documentsDir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDir.appendingPathComponent(fileName)
    }
    
    private func loadRecords() {
        let path = getFilePath()
        guard let data = try? Data(contentsOf: path),
              let content = String(data: data, encoding: .utf8) else {
            return
        }
        let lines = content.components(separatedBy: .newlines).filter { !$0.isEmpty }
        for line in lines.dropFirst() {
            let parts = line.components(separatedBy: ",")
            if parts.count >= 14 {
                let id = parts[0]
                let date = Date(timeIntervalSince1970: Double(parts[1]) ?? 0)
                let category = Category(rawValue: parts[2]) ?? .默认
                let totalAmount = parts[3].isEmpty ? nil : Double(parts[3])
                let details = parts[4]
                let largeExpense = parts[5].isEmpty ? nil : Double(parts[5])
                let foodImages = parts[6].isEmpty ? nil : parts[6].components(separatedBy: "|")
                let drinkImages = parts[7].isEmpty ? nil : parts[7].components(separatedBy: "|")
                let weather = parts[8].isEmpty ? nil : WeatherType(rawValue: parts[8])
                let location = parts[9]
                let textContent = parts[10]
                let imageContent = parts[11].isEmpty ? nil : parts[11].components(separatedBy: "|")
                let createdAt = Date(timeIntervalSince1970: Double(parts[12]) ?? 0)
                let updatedAt = Date(timeIntervalSince1970: Double(parts[13]) ?? 0)
                records.append(Record(id: id, date: date, category: category, totalAmount: totalAmount, details: details.isEmpty ? nil : details, largeExpense: largeExpense, foodImages: foodImages, drinkImages: drinkImages, weather: weather, location: location.isEmpty ? nil : location, textContent: textContent.isEmpty ? nil : textContent, imageContent: imageContent, createdAt: createdAt, updatedAt: updatedAt))
            }
        }
    }
    
    private func saveRecords() {
        let path = getFilePath()
        var content = "id,date,category,totalAmount,details,largeExpense,foodImages,drinkImages,weather,location,textContent,imageContent,createdAt,updatedAt\n"
        for record in records {
            let foodImages = record.foodImages?.joined(separator: "|") ?? ""
            let drinkImages = record.drinkImages?.joined(separator: "|") ?? ""
            let imageContent = record.imageContent?.joined(separator: "|") ?? ""
            content += "\(record.id),\(record.date.timeIntervalSince1970),\(record.category.rawValue),\(record.totalAmount ?? 0),\(record.details ?? ""),\(record.largeExpense ?? 0),\(foodImages),\(drinkImages),\(record.weather?.rawValue ?? ""),\(record.location ?? ""),\(record.textContent ?? ""),\(imageContent),\(record.createdAt.timeIntervalSince1970),\(record.updatedAt.timeIntervalSince1970)\n"
        }
        try? content.write(to: path, atomically: true, encoding: .utf8)
    }
    
    func addRecord(_ record: Record) {
        records.append(record)
        saveRecords()
    }
    
    func updateRecord(_ record: Record) {
        if let index = records.firstIndex(where: { $0.id == record.id }) {
            records[index] = record
            saveRecords()
        }
    }
    
    func deleteRecord(id: String) {
        records.removeAll { $0.id == id }
        saveRecords()
    }
    
    func getAllRecords() -> [Record] {
        return records.sorted { $0.date > $1.date }
    }
    
    func getRecordsByCategory(_ category: Category) -> [Record] {
        return records.filter { $0.category == category }.sorted { $0.date > $1.date }
    }
    
    func getRecordsByDate(_ date: Date) -> [Record] {
        let calendar = Calendar.current
        return records.filter { calendar.isDate($0.date, inSameDayAs: date) }.sorted { $0.date > $1.date }
    }
    
    func getRecordsWithKeyword(_ keyword: String) -> [Record] {
        return records.filter {
            ($0.textContent?.contains(keyword) ?? false) ||
            ($0.details?.contains(keyword) ?? false) ||
            ($0.location?.contains(keyword) ?? false)
        }.sorted { $0.date > $1.date }
    }
    
    func getDatesWithRecords() -> [Date] {
        let calendar = Calendar.current
        let dates = Set(records.map { calendar.startOfDay(for: $0.date) })
        return Array(dates)
    }
    
    func exportToCSV() -> URL? {
        let path = getFilePath()
        if FileManager.default.fileExists(atPath: path.path) {
            return path
        }
        return nil
    }
    
    func importFromCSV(at path: URL) -> Bool {
        guard let data = try? Data(contentsOf: path),
              let content = String(data: data, encoding: .utf8) else {
            return false
        }
        let lines = content.components(separatedBy: .newlines).filter { !$0.isEmpty }
        for line in lines.dropFirst() {
            let parts = line.components(separatedBy: ",")
            if parts.count >= 14 {
                let id = parts[0]
                if records.contains(where: { $0.id == id }) {
                    continue
                }
                let date = Date(timeIntervalSince1970: Double(parts[1]) ?? 0)
                let category = Category(rawValue: parts[2]) ?? .默认
                let totalAmount = parts[3].isEmpty ? nil : Double(parts[3])
                let details = parts[4]
                let largeExpense = parts[5].isEmpty ? nil : Double(parts[5])
                let foodImages = parts[6].isEmpty ? nil : parts[6].components(separatedBy: "|")
                let drinkImages = parts[7].isEmpty ? nil : parts[7].components(separatedBy: "|")
                let weather = parts[8].isEmpty ? nil : WeatherType(rawValue: parts[8])
                let location = parts[9]
                let textContent = parts[10]
                let imageContent = parts[11].isEmpty ? nil : parts[11].components(separatedBy: "|")
                let createdAt = Date(timeIntervalSince1970: Double(parts[12]) ?? 0)
                let updatedAt = Date(timeIntervalSince1970: Double(parts[13]) ?? 0)
                records.append(Record(id: id, date: date, category: category, totalAmount: totalAmount, details: details.isEmpty ? nil : details, largeExpense: largeExpense, foodImages: foodImages, drinkImages: drinkImages, weather: weather, location: location.isEmpty ? nil : location, textContent: textContent.isEmpty ? nil : textContent, imageContent: imageContent, createdAt: createdAt, updatedAt: updatedAt))
            }
        }
        saveRecords()
        return true
    }
}
