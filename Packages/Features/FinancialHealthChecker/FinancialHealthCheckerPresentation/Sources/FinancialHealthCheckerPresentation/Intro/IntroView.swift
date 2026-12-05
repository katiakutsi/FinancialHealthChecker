import SwiftUI

struct IntroView: View {
    let viewModel: IntroViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("Financial Health Check").font(.title)
            if viewModel.problem == .tryAgain {
                Text("Couldn't reach the server. Check your connection and try again.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            if viewModel.notice == .sessionExpired {
                Text("We couldn't find your previous session, so you'll need to start again.")
                    .font(.footnote)
            }
            Button(viewModel.hasSavedSession ? "Resume" : "Start") {
                Task { await viewModel.start() }
            }
            .disabled(viewModel.isLoading)
        }
        .padding()
    }
}
