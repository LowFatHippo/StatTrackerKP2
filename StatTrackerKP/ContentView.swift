//
//  ContentView.swift
//  StatTrackerKP
//
//  Created by KRYSTIAN PORAWSKI on 10/27/26.
//

import SwiftUI

struct ContentView: View {
        
    var EventName = ""
    @State var meets: [MeetInfo] = []
    var Comments: [String] = []
    var Placement = 0
    var NumOfTeams = 0
        
        
    
    


    var body: some View {
        NavigationStack {
            VStack {
                Spacer()

                Text("SCIENCE OLYMPIAD MEET TRACKER")
                    .bold()
                    .font(.largeTitle)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer()

                NavigationLink("ADD MEETS/EVENTS") {
                    MeetAdder(meets: $meets)
                }
                .foregroundStyle(.black)

                Spacer()

                NavigationLink("ADD COMMENTS") {
                    //CommentsAdder(comments: $Comments)
                }
                .foregroundStyle(.black)

                Spacer()

                NavigationLink("CHECK HISTORY") {
                    //MeetChecker(Meets: meets)
                }
                .foregroundStyle(.black)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.orange)
        }
    }
}

#Preview {
    ContentView()
}
