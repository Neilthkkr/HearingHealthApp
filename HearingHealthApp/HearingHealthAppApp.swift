//
//  HearingHealthAppApp.swift
//  HearingHealthApp
//
//  Created by Neil Thakkar on 22/01/2025.
//
import SwiftUI
import FirebaseCore
import UIKit

@main
struct HearingHealthAppApp: App {
    @AppStorage ("logstatus") var logstatus: Bool = false
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        FirebaseApp.configure()
        return true
    }
}
