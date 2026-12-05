import SwiftUI

struct ResultView: View {
    let viewModel: ResultViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text(viewModel.scoreText).font(.largeTitle)
            Text(viewModel.categoryTitle)
            Button("Restart") { viewModel.restart() }
        }
        .padding()
    }
}
