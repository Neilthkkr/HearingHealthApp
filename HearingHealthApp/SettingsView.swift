//
//  SettingsView.swift
//  HearingHealthApp
//
//  Created by Neil Thakkar on 27/01/2025.
//

import SwiftUI
import Firebase
import FirebaseAuth

struct SettingsView: View {
    @AppStorage("logstatus") var logstatus: Bool = true
    var body: some View {
        ZStack{
            LinearGradient(
                gradient: Gradient(colors: [Color("My_Blue"), Color("My_Yellow")]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            HStack(alignment: .top){
                VStack(alignment: .leading){
                    Text("Settings")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .font(.system(size: 50))
                    Text("Profile Settings")
                        .font(.title)
                        .fontWeight(.bold)
                        .frame(alignment: .topLeading)
                        .foregroundColor(Color("My_Yellow"))
                    Divider()
                        .frame(height: 7)
                        .frame(maxWidth: 350)
                        .background(Color("My_Pink"))
                        .foregroundColor(Color("My_Pink"))
                        .cornerRadius(5)
                    Button(action: {
                        logstatus = false
                    }){
                        Text("Logout")
                            .font(.system(size: 30))
                            .padding()
                            .fontWeight(.bold)
                        
                    }
                    .frame(width: 300, height: 75, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 5)
                            .fill(Color("My_Blue"))
                    )
                    .padding()
                    .foregroundColor(.white)
                    Button(action: {
                        logstatus = false
                    }){
                        Text("Delete Account")
                            .font(.system(size: 30))
                            .padding()
                            .fontWeight(.bold)
                        
                    }
                    .frame(width: 300, height: 75, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 5)
                            .fill(Color("My_Blue"))
                    )
                    .padding()
                    .foregroundColor(.white)
                    
                    
                    
                }
            }
        }
    }
    
    func DeleteAccount(){
        guard let user = Auth.auth().currentUser else {return}
            user.delete{ error in
                if let error = error{
                    print(error)
                }else{
                    logstatus = false
                }
            }
        }
        
    }


#Preview {
    SettingsView()
}
