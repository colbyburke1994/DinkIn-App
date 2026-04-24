//
//  GamesView.swift
//  DinkIn App
//
//  Created by Colby Burke on 4/23/26.
//

import SwiftUI


struct GamesView: View {
    @State private var selectedTab = 0

    var body: some View {
        VStack(spacing: 0) {

            // 🔲 Screen content
            Group {
                if selectedTab == 0 {
                    HomeView()
                } else if selectedTab == 1 {
                    HomeView()
                } else {
                    HomeView()
                }
            }

            // 🔽 Custom tab bar
            HStack {
                tabButton(title:"Ongoing games", icon: "pickleballAndPaddleIcon", index: 0)
                tabButton(title:"Groups", icon: "pickleballPaddlesCrossedIcon", index: 1)
                tabButton(title:"Locations", icon: "pickleballMapIcon", index: 2)
            }
            .frame(height: 70)
            .background(Color.white)
        }
    }

    func tabButton(title: String, icon: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 4){
                Image(icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
                    .padding(12)
                    .background(Color.white.shadow(radius: 5))
                    .animation(.easeInOut, value: selectedTab)
                Text(title)
                    .font(.caption)
            }
        }
        .foregroundColor(selectedTab == index ? .blue : .gray)
        .frame(maxWidth: .infinity)
    }
        //            Tab(Constants.searchString, systemImage: Constants.searchIconString){
        //                Text(Constants.searchString)
        //            }
        //            Tab(Constants.downloadString, systemImage: Constants.downloadIconString){
        //                Text(Constants.downloadString)
        //            }
    
}


#Preview {
    GamesView()
//    Image("pickleballOutlineIcon")
//        .renderingMode(.original)
//        .resizable()
//        .frame(width: 24, height: 24)
//        .padding(.vertical, 10)
        
}
