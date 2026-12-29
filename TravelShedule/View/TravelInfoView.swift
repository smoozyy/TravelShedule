import SwiftUI

struct TravelInfoView: View {
    @Binding var path: NavigationPath

    var body: some View {
        ZStack {
            Color.whiteDay
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                Image(.RZDINFO)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 104)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .padding(.top, 16)

                Text("ОАО «РЖД»")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.blackDay)
                    .padding(.top, 16)

                VStack(alignment: .leading, spacing: 2) {
                    Text("E-mail")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundStyle(.blackDay)

                    if let url = URL(string: "mailto:i.lozgkina@yandex.ru") {
                        Link("i.lozgkina@yandex.ru", destination: url)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.blueUniversal)
                    }
                }
                .padding(.top, 16)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Телефон")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundStyle(.blackDay)

                    if let url = URL(string: "tel:+79043292771") {
                        Link("+7 (904) 329-27-71", destination: url)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.blueUniversal)
                    }
                }
                .padding(.top, 16)

                Spacer()
            }
            .padding(.horizontal, 16)
        }
        .navigationTitle("Информация о перевозчике")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        TravelInfoView(path: .constant(NavigationPath()))
    }
}
