import SwiftUI

struct SettingsView: View {
    @Binding var choiceCount: Int
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.08, green: 0.08, blue: 0.12)
                    .ignoresSafeArea()

                VStack(spacing: 32) {
                    // Choice count setting
                    VStack(alignment: .leading, spacing: 12) {
                        Text("カード枚数")
                            .font(.headline)
                            .foregroundStyle(.white)

                        HStack(spacing: 16) {
                            choiceButton(count: 2, label: "2択")
                            choiceButton(count: 3, label: "3択")
                        }
                    }
                    .padding(.horizontal)

                    // Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("ルール説明")
                            .font(.headline)
                            .foregroundStyle(.white)

                        VStack(alignment: .leading, spacing: 6) {
                            ruleRow("1", "先攻がジョーカーを隠す")
                            ruleRow("2", "スマホを後攻に渡す")
                            ruleRow("3", "後攻がカードを選ぶ")
                            ruleRow("4", "ジョーカーを引いたら先攻の勝ち")
                            ruleRow("5", "表裏で1回戦、PK戦形式で勝敗決定")
                        }
                        .padding()
                        .background(.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.horizontal)

                    Spacer()
                }
                .padding(.top, 20)
            }
            .navigationTitle("設定")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("閉じる") {
                        dismiss()
                    }
                    .foregroundStyle(.orange)
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        }
    }

    private func choiceButton(count: Int, label: String) -> some View {
        Button {
            choiceCount = count
        } label: {
            VStack(spacing: 6) {
                HStack(spacing: 4) {
                    ForEach(0 ..< count, id: \.self) { _ in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(choiceCount == count ? Color.orange : Color.white.opacity(0.2))
                            .frame(width: 24, height: 34)
                    }
                }
                Text(label)
                    .font(.callout)
                    .fontWeight(.semibold)
            }
            .foregroundStyle(choiceCount == count ? .orange : .white.opacity(0.5))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(choiceCount == count ? Color.orange.opacity(0.15) : Color.white.opacity(0.05))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(choiceCount == count ? Color.orange : Color.clear, lineWidth: 2)
            )
        }
    }

    private func ruleRow(_ number: String, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Text(number)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundStyle(.orange)
                .frame(width: 20, height: 20)
                .background(.orange.opacity(0.2), in: Circle())
            Text(text)
                .font(.callout)
                .foregroundStyle(.white.opacity(0.8))
        }
    }
}
