//
//  InfoView.swift
//  HearingHealthApp
//
//  Created by Neil Thakkar on 27/01/2025.
//

import SwiftUI

struct InfoView: View {
    var body: some View {
        ZStack{
            Color("My_Yellow")
                .ignoresSafeArea()
            ScrollView{
                VStack(alignment: .leading){
                    Text("Information")
                        .font(.largeTitle)
                        .font(.system(size: 40))
                        .fontWeight(.bold)
                        .foregroundColor(Color("My_Blue"))
                        .padding()
                    Text("Info on hearing health")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(Color("My_Pink"))
                        .padding()
                    Image("HearingHealth")
                        .resizable()
                        .frame(width: 350, height: 200)
                        .cornerRadius(20)
                        .frame(alignment: .center)
                        .padding(.leading, 20)
                       Text("Healthy Hearing Health Levels")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding()
                    
                    

                    Text("Maintaining good hearing health is essential for overall well-being. Prolonged exposure to loud sounds, even at moderate levels, can gradually damage the delicate structures inside the ear, leading to hearing loss. It’s crucial to understand the different sound levels and their impact on hearing health to prevent irreversible damage.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)


                    Spacer()

                    Text("1. Safe Sound Levels")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)
                    
                    Text("Hearing health is generally considered safe when sound levels are kept below 85 decibels (dB). Normal conversation typically occurs around 60-70 dB, which is well within a safe range for extended exposure. Sounds at these levels won’t cause harm to the ear, even if you are exposed for long periods of time.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)

                    Spacer()

                    Text("2. Moderate Exposure (85–90 dB)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)

                    Text("At 85–90 dB, the risk of hearing damage increases if exposed to such sounds for prolonged periods. This includes environments like city traffic, lawnmowers, and heavy machinery. According to the World Health Organization (WHO), continuous exposure to noise levels at or above 85 dB for more than 8 hours per day can lead to hearing impairment.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)


                    Spacer()

                    Text("3. High Risk (90–100 dB)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)

                    Text("Sounds at 90–100 dB, such as those heard in concerts, loud music, and power tools, can begin to cause permanent damage after just 30 minutes of exposure. If you are frequently in environments where the noise level is in this range, it is important to wear hearing protection (like earplugs or earmuffs) to prevent hearing loss.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)


                    Spacer()

                    Text("4. Dangerous Levels (100–120 dB)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)

                    Text("Sounds above 100 dB can be harmful to your hearing in very short exposure times. A chainsaw, jet engine, and rock concert are examples of sounds that fall into this category. Prolonged exposure can lead to permanent damage in less than 15 minutes, so it's important to take precautions when exposed to such loud environments.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)


                    Spacer()

                    Text("5. Severe Risk (>120 dB)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)

                    Text("At noise levels above 120 dB, such as gunshots or fireworks, hearing damage can occur instantly. Even brief exposure to these sounds can cause permanent hearing loss. Always ensure proper hearing protection is used in environments with such high sound levels.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)


                    Spacer()

                    Text("Preventing Hearing Damage")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)

                    Text("Limit exposure: Avoid staying in loud environments for prolonged periods. If you can’t avoid the noise, try to take breaks in quieter areas.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)

                    Text("Use hearing protection: When attending concerts or working with loud equipment, wear earplugs or earmuffs.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)

                    Text("Follow the 60/60 rule: If you use headphones, listen at no more than 60% of the maximum volume for no longer than 60 minutes at a time.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)

                    Text("Get regular hearing check-ups: Regularly visit an audiologist for hearing tests to catch any early signs of hearing damage.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)


                    Spacer()

                    Text("The Importance of Early Detection")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)

                    Text("Hearing loss often develops slowly, and the symptoms might not be immediately noticeable. Early detection is crucial for preventing further damage. If you notice difficulty understanding speech, ringing in the ears (tinnitus), or asking people to repeat themselves frequently, consult a healthcare professional for a hearing test.")
                        .font(.body)
                        .lineSpacing(5)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 20)
                    
                    
                }
            }
            
            
        }
    }
}
#Preview{
    InfoView()
}
