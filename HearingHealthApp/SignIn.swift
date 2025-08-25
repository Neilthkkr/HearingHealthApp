import SwiftUI
import FirebaseAuth
import FirebaseFirestore
import Firebase
import HealthKit

struct SignIn: View {
    @State private var email: String = ""
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var password: String = ""
    @State private var errorMessage: String? = nil // For error handling
    @AppStorage("logstatus") var logstatus: Bool = false // Persistent login status
    @State private var login: Bool = false
    @State var isloading: Bool = false
    @AppStorage("FirstName") var FirstName: String = ""
    
    let healthStore = HKHealthStore()
    @State private var showFullScreenCover = false
    
    var body: some View {
        NavigationView {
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
                        Text("First Name")
                            .fontWeight(.bold)
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                        
                        TextField("First Name", text: $firstName)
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
                        

                        Text("Last Name")
                            .fontWeight(.bold)
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                        
                        TextField("Last Name", text: $lastName)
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
                        
                        SecureField("Password", text: $password)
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
                        
                        if let errorMessage = errorMessage {
                            Text(errorMessage)
                                .foregroundColor(.red)
                                .font(.system(size: 16))
                                .padding(.top, 10)
                        }


                        Button("Already signed in?") {
                            login.toggle()
                        }
                        .font(.system(size: 20))
                        .padding()
                        .font(.caption)
                        .underline()
                        .padding(.top, 10)

                        Button("Log in") {
                            signInUser()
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
                
                NavigationLink("", destination: LogIn(), isActive: $login)
                    .hidden()
            }
            .fullScreenCover(isPresented: $showFullScreenCover) {
                LoadingView(show: $isloading)
            }
            .overlay {
                LoadingView(show: $isloading)
            }
        }
    }
    

    

    func signInUser() {
            if email.isEmpty || password.isEmpty || firstName.isEmpty || lastName.isEmpty {
                errorMessage = "All fields are required"
                return
            }


            if !email.contains("@") || !email.contains(".") {
                errorMessage = "Please enter a valid email address"
                return
            }

            Task {
                do {
                    isloading.toggle()
                    showFullScreenCover = true
                    
                    let authResult = try await Auth.auth().createUser(withEmail: email, password: password)
                    guard let userUID = Auth.auth().currentUser?.uid else { return }

                    let userData: [String: Any] = [
                        "firstName": firstName,
                        "lastName": lastName,
                        "email": email,
                        "userUID": userUID
                    ]
                    FirstName = firstName
                    
                    try await Firestore.firestore()
                        .collection("users")
                        .document(userUID)
                        .setData(userData)
                    
                    
                    requestHealthKitPermission()
                    
                    logstatus = true
                    isloading = false
                    showFullScreenCover = false
                } catch {
                    isloading.toggle()
                    showFullScreenCover = false
                    errorMessage = error.localizedDescription
                    print("Sign-up error: \(error)")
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

           healthStore.requestAuthorization(toShare: writeTypes, read: readTypes) { (success, error) in
               if success {
                   print("HealthKit permission granted.")
               } else {
                   print("HealthKit permission denied. Error: \(String(describing: error?.localizedDescription))")
               }
           }
       }
}

struct LoadingView: View {
    @Binding var show: Bool
    var body: some View {
        ZStack{
            if show{
                Group{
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

#Preview {
    SignIn()
}

