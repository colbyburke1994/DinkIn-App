import SwiftUI

struct Game: Identifiable {
    let id = UUID()
    let title: String
    let player1: String
    let player2: String?
    let score: String
}

let sampleGames = [
    Game(title: "Court A", player1: "Alex", player2: "Jordan", score: "11 - 8"),
    Game(title: "Court B", player1: "Sam", player2: nil, score: "5 - 5"),
    Game(title: "Court C", player1: "Chris", player2: "Morgan", score: "2 - 11")
]

struct GamesLobbyView: View {

    var body: some View {
        List(sampleGames) { game in
            VStack(alignment: .leading) {
                Text(game.title).bold()
                Text("\(game.player1) vs \(game.player2 ?? "Waiting...")")
                Text(game.score)
                    .foregroundColor(.gray)
            }
        }
        .navigationTitle("Games Lobby")
    }
}
