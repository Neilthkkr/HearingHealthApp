//
//  MainView.swift
//  HearingHealthApp
//
//  Created by Neil Thakkar on 27/01/2025.
import SwiftUI
import HealthKit
import Charts

struct MainView: View {
    @AppStorage("FirstName") var FirstName: String = ""
    @AppStorage("logstatus") var logstatus: Bool = true
    let healthStore = HKHealthStore()
    @State private var weeklyData: [[(range: String, value: Double)]] = []
    @State private var dates: [Date] = []
    @State private var averageUsageTime: Double = 0.0 // Store average usage time

    var body: some View {
        NavigationView {
            ZStack {
                Color("My_Blue").ignoresSafeArea()
                VStack {
                    HStack(alignment: .top) {
                        Text("\(FirstName) Activity")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding()
                        NavigationLink(destination: InfoView()) {
                            Image(systemName: "info.circle.fill")
                                .foregroundColor(Color("My_Yellow"))
                        }
                        Spacer()
                        NavigationLink(destination: SettingsView()) {
                            Image(systemName: "gearshape.fill")
                        }
                        .foregroundColor(Color("My_Yellow"))
                        .padding(.trailing)
                    }
                    .padding(.leading)
                    
                    Text("Overview")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundStyle(Color(.white))
                    VStack {
                        if weeklyData.isEmpty {
                            Text("No data available").foregroundColor(.gray)
                        } else {
                            ZStack {
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.black)
                                    .frame(minWidth: 350, minHeight: 400, maxHeight: 500)
                                
                                VStack{
                                    Text("Decibel Levels from \(formattedDateRange())")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                        .frame(alignment: .top)
                                        .padding()
                                    Text("Average Headphone Usage: \(String(format: "%.2f", averageUsageTime))min")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                        .frame(alignment: .leading)
                                        .padding()
                                    
                                    Chart {
                                        ForEach(dates.indices, id: \ .self) { index in
                                            let date = dates[index]
                                            let segments = weeklyData[index]
                                            
                                            ForEach(segments, id: \ .range) { segment in
                                                BarMark(
                                                    x: .value("Date", date),
                                                    y: .value("Time (Minutes)", segment.value)
                                                )
                                                .foregroundStyle(colorForRange(segment.range))
                                                .cornerRadius(8)
                                            }
                                        }
                                    }
                                    .frame(width: 300, height: 200)
                                    .chartXAxis {
                                        AxisMarks { value in
                                            AxisValueLabel {
                                                if let date = value.as(Date.self) {
                                                    let dayNumber = Calendar.current.component(.day, from: date)
                                                    Text("\(dayNumber)").foregroundColor(.white)
                                                }
                                            }
                                        }
                                    }
                                    .chartYAxis {
                                        AxisMarks(values: .automatic) { value in
                                            AxisValueLabel {
                                                Text("\(Int(value.as(Double.self) ?? 0)) min").foregroundColor(.white).padding()
                                            }
                                        }
                                    }
                                    VStack {
                                        Text("Legend")
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .padding()
                                        
                                        HStack {
                                            legendItem(color: colorForRange("60-70"), text: "60-70 dB")
                                            legendItem(color: colorForRange("40-59"), text: "40-59 dB")
                                            legendItem(color: colorForRange("30-49"), text: "30-49 dB")
                                        }
                                    }
                                    
                                    
                                }
                            }
                        }
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
                .onAppear { fetchPlaceholderData()}
                .refreshable { fetchPlaceholderData() }
            }
        }
    }
    
    // Fetches data for headphone audio exposure for the past week
    func fetchWeeklyDecibelData() {
        let type = HKQuantityType.quantityType(forIdentifier: .headphoneAudioExposure)!
        let startDate = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
        let endDate = Date()
        let predicate = HKQuery.predicateForSamples(withStart: startDate, end: endDate, options: .strictStartDate)
        
        let query = HKStatisticsCollectionQuery(
            quantityType: type,
            quantitySamplePredicate: predicate,
            options: .discreteAverage,
            anchorDate: startDate,
            intervalComponents: DateComponents(day: 1)
        )
        
        query.initialResultsHandler = { _, results, error in
            guard let statsCollection = results else {
                print("Error fetching data: \(String(describing: error))")
                return
            }
            
            var data: [[(range: String, value: Double)]] = []
            var dates: [Date] = []
            var totalUsageTime: Double = 0.0
            
            statsCollection.enumerateStatistics(from: startDate, to: endDate) { stats, _ in
                if let quantity = stats.averageQuantity(),
                   quantity.is(compatibleWith: HKUnit(from: "dBASPL")) {
                    let decibelValue = quantity.doubleValue(for: HKUnit(from: "dBASPL"))
                    let duration = stats.sumQuantity()?.doubleValue(for: HKUnit.minute()) ?? 1 // Ensure minimum value of 1
                    
                    totalUsageTime += duration
                    
                    let segmentedData = segmentDecibelValue(decibelValue, duration: duration)
                    data.append(segmentedData)
                    dates.append(stats.startDate)
                }
            }
            
            // Calculate average usage time for the week
            DispatchQueue.main.async {
                self.weeklyData = data
                self.dates = dates
                self.averageUsageTime = totalUsageTime / Double(dates.count) // Average time in minutes
            }
        }
        
        healthStore.execute(query)
    }
    
    // Adds fake data to the placeholder data
    func fetchPlaceholderData() {
        let sampleDates = (0..<7).map { Calendar.current.date(byAdding: .day, value: -$0, to: Date())! }
        let sampleData: [[(range: String, value: Double)]] = sampleDates.map { _ in
            [("30-49", Double.random(in: 10...30)),
             ("40-59", Double.random(in: 20...40)),
             ("60-70", Double.random(in: 10...20))]
        }
        
        DispatchQueue.main.async {
            self.dates = sampleDates.reversed()
            self.weeklyData = sampleData.reversed()
            
            // Add a fake value to simulate headphone usage
            self.averageUsageTime = Double.random(in: 20...100) // Fake value for average usage time
        }
    }
    
    func segmentDecibelValue(_ value: Double, duration: Double) -> [(range: String, value: Double)] {
        var segments: [(String, Double)] = []
        
        if value > 60 { segments.append(("60-70", duration)) }
        if value > 40 { segments.append(("40-59", duration)) }
        if value > 30 { segments.append(("30-49", duration)) }
        
        return segments
    }
    
    func colorForRange(_ range: String) -> Color {
        switch range {
        case "60-70": return Color("My_Pink")
        case "40-59": return Color("My_Yellow")
        case "30-49": return Color("My_Blue")
        default: return .white
        }
    }
    
    func formattedDateRange() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "d/M"
        if let startDate = dates.first, let endDate = dates.last {
            return "\(dateFormatter.string(from: startDate)) - \(dateFormatter.string(from: endDate))"
        }
        return "No Data"
    }
    
    func legendItem(color: Color, text: String) -> some View {
        HStack {
            Circle()
                .fill(color) // Fill the circle with the specified color
                .frame(width: 20, height: 20)
                .overlay(
                    Circle().stroke(Color.white, lineWidth: 2) // White circular border
                )
            Text(text).foregroundColor(.white)
        }
    }
}

#Preview {
    MainView()
}
