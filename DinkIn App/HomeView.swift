//
//  HomeView.swift
//  DinkIn App
//
//  Created by Colby Burke on 4/23/26.
//

import SwiftUI

//struct HomeView: View {
//    var heroTestTitle = Constants.pickleBallImageString
//        
//    var body: some View {
//        GeometryReader { geo in
//            ScrollView{
//                LazyVStack{
//                    AsyncImage(url: URL(Image: heroTestTitle)){
//                        image in
//                        image
//                            .resizable()
//                            .scaledToFit()
//                            .overlay{
//                                LinearGradient(
//                                    stops: [Gradient.Stop(color: .clear, location: 0.8),
//                                            Gradient.Stop(color: .gradient, location: 1)],
//                                    startPoint: .top,
//                                    endPoint: .bottom)
//                            }
//                    }placeholder: {
//                        ProgressView()
//                    }
//                    .frame(width: geo.size.width, height: geo.size.height * 0.85)
//                    HStack {
//                        Button {
//                            
//                        } label:{
//                            Text(Constants.playString)
//                                .ghostButton()
//                        }
//                        Button {
//                            
//                        } label:{
//                            Text(Constants.downloadString)
//                                .ghostButton()
//                        }
//                        
//                        HorizontalListView(header: Constants.trendingMovieString)
//                        HorizontalListView(header: Constants.trendingTVString)
//                        HorizontalListView(header: Constants.trendingMovieString)
//                        HorizontalListView(header: Constants.topRatedTVString)
//                    }
//                }
//            }
//        }
//    }
//}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255

        self.init(red: r, green: g, blue: b)
    }
}

struct HomeView: View {
    @State private var isRotating = false

    var body: some View {
//        Image(Constants.pickleBallImageString)
//            .resizable()
//            .scaledToFit()
//            .frame(width: 200, height: 200)
//            .padding(30)
//            .rotationEffect(.degrees(isRotating ? 360 : 0), anchor: .center)
//            .offset(y: -40)
//            .animation(.linear(duration: 3.5).repeatForever(autoreverses: false), value: isRotating)
//            .onAppear {
//                isRotating = true
//            }
                
        //            Button("Dink in") {
        //            print("Button tapped")
        //            }
        //            .padding(12)
        //            .overlay(
        //                RoundedRectangle(cornerRadius: 10)
        //                    .stroke(Color.blue, lineWidth: 10))
        //            .font(.largeTitle)
        //            .bold()
        //            .textCase(.uppercase).italic()
        //            .background(Color(hex: "008000"))
        //            .foregroundColor(.white)
        //            .cornerRadius(10)
        //            .offset(y: -58)
        //    }
        
        NavigationStack {
            Image(Constants.pickleBallImageString)
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                .padding(30)
                .rotationEffect(.degrees(isRotating ? 360 : 0), anchor: .center)
                .offset(y: -70)
                .animation(.linear(duration: 3.5).repeatForever(autoreverses: false), value: isRotating)
                .onAppear {
                    isRotating = true
                }
            NavigationLink {
                GamesView()
            } label: {
                Button("Dink In!") {
                    print("Button tapped")
                }
                .padding(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(hex: "0000CD"), lineWidth: 10))
                .font(.largeTitle)
                .bold()
                .textCase(.uppercase).italic()
                .background(Color(hex: "008000"))
                .foregroundColor(.white)
                .cornerRadius(10)
                .offset(y: -58)
            }
        }
        
    }
    
}
    

#Preview {
    HomeView()
}
