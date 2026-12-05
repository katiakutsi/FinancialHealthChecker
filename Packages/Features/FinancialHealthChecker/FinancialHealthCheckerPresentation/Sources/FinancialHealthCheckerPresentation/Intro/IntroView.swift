import SwiftUI

struct IntroView: View {
    let viewModel: IntroViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("Financial Health Check").font(.title)
            if let error = viewModel.error {
                Text("Something went wrong: \(String(describing: error))")
            }
            Button(viewModel.hasSavedSession ? "Resume" : "Start") {
                Task { await viewModel.start() }
            }
            .disabled(viewModel.isLoading)
        }
        .padding()
    }
}
