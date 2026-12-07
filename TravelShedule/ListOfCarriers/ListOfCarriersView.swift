import SwiftUI

struct RouteOptionsView: View {
    @State var viewModel = CitySelectionViewModel()
    private let routeTitle = "Москва (Ярославский вокзал) → Санкт Петербург (Балтийский вокзал)"
    var body: some View {
        ZStack(alignment: .bottom) {
            Color.white
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    Text(routeTitle)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.black)
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)

                    VStack(spacing: 14) {
                        ForEach(viewModel.routes) { route in
                            RouteCardView(route: route)
                                .onTapGesture {
                                    
                                }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 104)
            }
            Button {
            } label: {
                Text("Уточнить время")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.whiteUniversal)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(.blueUniversal)
                    )
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
            
        }
    }
}




#Preview {
    RouteOptionsView()
}
