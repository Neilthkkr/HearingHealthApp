//
//  LogIn.swift
//  HearingHealthApp
//
//  Created by Neil Thakkar on 27/01/2025.
//

import SwiftUI
import Firebase
import FirebaseAuth
import FirebaseFirestore
import HealthKit

struct LogIn: View {
    @State var email: String = ""
    @State var Password: String = ""
    @AppStorage("logstatus") var logstatus: Bool = false
    @AppStorage("FirstName") var FirstName: String = ""
    @AppStorage("UserUID") var userUID: String = ""
    @State var errorMessage: String = ""
    @State var isloading: Bool = false

    let healthStore = HKHealthStore()

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color("My_Blue"), Color("My_Yellow")]),
                startPoint: .leading,
                endPoint: .trailing
            )
            .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                HStack {
                    Text("Log in.")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.leading, 20)
                    Spacer()
                }
                .padding(.top, 40)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Email")
                        .fontWeight(.bold)
                        .font(.system(size: 24))
                        .foregroundColor(.white)
                    
                    TextField("Email", text: $email)
                        .padding()
                        .foregroundColor(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color("My_Blue"))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.white, lineWidth: 1)
                                )
                        )
                    
                    Text("Password")
                        .fontWeight(.bold)
                        .font(.system(size: 24))
                        .foregroundColor(.white)
                    
                    SecureField("Password", text: $Password)
                        .padding()
                        .foregroundColor(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color("My_Blue"))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.white, lineWidth: 1)
                                )
                        )
                    
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.system(size: 16))
                        .padding(.top, 10)
                    
                    NavigationLink(
                        destination: SignIn(), // This links to the SignIn view
                        label: {
                            Text("New here? Create an account")
                                .font(.system(size: 20))
                                .foregroundColor(.blue)
                                .padding()
                                .font(.caption)
                                .foregroundColor(.white)
                                .underline()
                        }
                    )
                    .padding(.top, 10)
                    
                    // Sign-In Button
                    Button("Log in") {
                        LogInUser()
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color("My_Pink"))
                    )
                    .font(.system(size: 20))
                    .foregroundColor(.white)
                    .padding(.top, 20)
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                
                Spacer()
            }
        }
        .overlay {
            LoadingView(show: $isloading)
        }
    }

    struct LoadingView: View {
        @Binding var show: Bool
        var body: some View {
            ZStack {
                if show {
                    Group {
                        Rectangle()
                            .fill(.black.opacity(0.25))
                            .ignoresSafeArea()
                        ProgressView()
                            .padding(15)
                            .background(.white, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                    }
                }
            }
            .animation(.easeInOut(duration: 0.25), value: show)
        }
    }

    func fetchUser() async throws {
        guard let userUID = Auth.auth().currentUser?.uid else { return }
        
        let userDoc = try await Firestore.firestore().collection("Users").document(userUID).getDocument()
        
        guard let userData = userDoc.data() else {
            throw NSError(domain: "User not found", code: 404, userInfo: nil)
        }
        
        let user = try Firestore.Decoder().decode(User.self, from: userData)
        
        await MainActor.run {
            self.userUID = userUID
            self.FirstName = user.FirstName
            self.logstatus = true
        }
    }

    func LogInUser() {
        isloading = true
        Task {
            do {
                try await Auth.auth().signIn(withEmail: email, password: Password)
                logstatus = true
                requestHealthKitPermission() 
                print("User found")
                try await fetchUser()
                isloading = false
            } catch {
                errorMessage = ("Error logging in")
                isloading = false
            }
        }
    }

    func requestHealthKitPermission() {

        guard HKHealthStore.isHealthDataAvailable() else {
            print("Health data is not available on this device.")
            return
        }


        let readTypes: Set<HKObjectType> = [
            HKObjectType.quantityType(forIdentifier: .headphoneAudioExposure)!
        ]
        
        let writeTypes: Set<HKSampleType> = [
            HKObjectType.quantityType(forIdentifier: .headphoneAudioExposure)!
        ]

        healthStore.requestAuthorization(toShare: writeTypes, read: readTypes) { success, error in
            if success {
                print("HealthKit permission granted.")
            } else {
                print("HealthKit permission denied. Error: \(String(describing: error?.localizedDescription))")
            }
        }
    }
}


