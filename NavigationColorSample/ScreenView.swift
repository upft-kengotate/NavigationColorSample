import SwiftUI

struct ScreenView: View {
    let destination: ScreenDestination

    var body: some View {
        VStack(spacing: 20) {
            Text(destination.title)
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundStyle(Color(destination.tintColor))

            Text(destination.message)
                .font(.headline)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            RoundedRectangle(cornerRadius: 24)
                .fill(Color(destination.tintColor).opacity(0.15))
                .frame(height: 220)
                .overlay {
                    VStack(spacing: 12) {
                        Image(systemName: "paintpalette.fill")
                            .font(.system(size: 42))
                            .foregroundStyle(Color(destination.tintColor))
                        Text("ここで画面ごとの NavigationBar 設定を試せます")
                            .font(.body)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.primary)
                    }
                    .padding(24)
                }
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(uiColor: .systemBackground))
        .navigationTitle(destination.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ScreenView(destination: .a)
    }
}
