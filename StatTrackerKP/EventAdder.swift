//
//  EventAdder.swift
//  StatTrackerKP
//
//  Created by KRYSTIAN PORAWSKI on 10/29/26.
//

import SwiftUI

struct EventAdder: View {
    var Info: MeetInfo
    @Binding var meets: [MeetInfo]
    @Environment(\.dismiss) var dismiss
    
    @State var EventName = ""
    @State var EventRanking = ""
    
    var body: some View {
        VStack{
            Spacer()
            
            Text("Scioly")
                .font(.largeTitle)
            
            Text("Event Rankings:")
                .font(.largeTitle)
        
            
            Spacer()
            
            TextField("Add Event Name", text: $EventName)
                .multilineTextAlignment(.center)
                .padding(16)
            
            TextField("Event Ranking", text: $EventRanking)
                .keyboardType(.numberPad)
                .multilineTextAlignment(.center)
                .padding(16)
            
            Spacer()
            
            Button("Add Event"){
                if !EventName.isEmpty && !EventRanking.isEmpty{
                    Info.Events.append("\(EventName) - Ranking: \(EventRanking)")
                    
                    EventName = ""
                    EventRanking = ""
                }
                              
                          
                       }
            Text("Events Added:")
            
            ForEach(Info.Events, id: \.self) { event in
            Text(event)
            }
            
            
        
            Spacer()
            
            
            Button("Finish Meet"){
                meets.append(Info)
                dismiss()
                
            }
            
            
        }//end of VStack
        .background(.orange)
        }
    }


#Preview {
    NavigationStack{
        EventAdder(
            Info: MeetInfo(MeetName: "", NumOfTeams: 0, Placement: 0),
            meets: .constant([])
                           
        )
    }
}
