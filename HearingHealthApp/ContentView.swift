//
//  ContentView.swift
//  HearingHealthApp
//
//  Created by Neil Thakkar on 22/01/2025.
//

import SwiftUI
import HealthKit

struct ContentView: View {
    private var healthStore = HKHealthStore()
    @AppStorage ("logstatus") var logstatus: Bool = false 
    var body: some View {
        Group{
            if logstatus{
                MainView()
            }else{
                SignIn()
            }
        }
    }
}
