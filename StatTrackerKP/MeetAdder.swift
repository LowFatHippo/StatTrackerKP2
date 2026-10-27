//
//  Adder.swift
//  StatTrackerKP
//
//  Created by KRYSTIAN PORAWSKI on 10/29/26.
//

import SwiftUI

class MeetInfo {
    
    var MeetName: String
    var NumOfTeams: Int
    var Placement: Int
    var Events: [String]

    init(MeetName: String, NumOfTeams: Int, Placement: Int) {
        self.MeetName = MeetName
        self.NumOfTeams = NumOfTeams
        self.Placement = Placement
        self.Events = []
    }
}


struct MeetAdder: View {
    
    @Binding var meets: [MeetInfo]
    @State var Meet = ""
    @State var NumOfTeams = ""
    @State var Ranking = ""
    
    var body: some View {
        
        VStack{
            Spacer()
            
            Text("Scioly")
                .font(.largeTitle)
            
            Text("Rankings:")
                .font(.largeTitle)
            
            Spacer()
            
            TextField("Add Meet Name", text: $Meet)
                .multilineTextAlignment(.center)
                .foregroundStyle(.black)
                .bold()
                .padding(16)
                .cornerRadius(8)
            Spacer()
            
            
            
            TextField("Number Of Teams", text: $NumOfTeams)
                .keyboardType(.numberPad)
                .multilineTextAlignment(.center)
                .foregroundStyle(.black)
                .bold()
                .padding(16)
                .cornerRadius(8)
            Spacer()
            
            
            
            TextField("Ranking", text: $Ranking)
                .keyboardType(.numberPad)
                .multilineTextAlignment(.center)
                .foregroundStyle(.black)
                .bold()
                .padding(16)
                .cornerRadius(8)
            Spacer()
            
            
        
            NavigationLink("->"){
                EventAdder(
                    Info: MeetInfo(
                        MeetName: Meet,
                        NumOfTeams: Int(NumOfTeams) ?? 0,
                        Placement: Int(Ranking) ?? 0
                    ),
                    meets: $meets
                )
            }
            .disabled(Meet.isEmpty || NumOfTeams.isEmpty || Ranking.isEmpty)
                
            Spacer()
                
                
                
            
        }//end of VStack
    }
}

#Preview {
    NavigationStack{
        MeetAdder(meets: .constant([]))
    }
}

