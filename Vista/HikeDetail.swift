import SwiftUI

struct HikeDetail: View {
    let hike: Hike
    @State var selectedIndex = 0

    let buttons = [
        ("Elevation", \Hike.Observation.elevation),
        ("Heart Rate", \Hike.Observation.heartRate),
        ("Pace", \Hike.Observation.pace)
    ] as [(String, KeyPath<Hike.Observation, Range<Double>>)]

    var body: some View {
        VStack {
            HikeGraph(hike: hike, path: buttons[selectedIndex].1)
                .frame(height: 200)

            HStack(spacing: 25) {
                ForEach(Array(buttons.enumerated()), id: \.offset) { i, value in
                    Button {
                        selectedIndex = i
                    } label: {
                        Text(value.0)
                            .font(.system(size: 15))
                            .foregroundStyle(
                                i == selectedIndex ? Color.blue : Color.gray
                            )
                    }
                }
            }
        }
    }
}

#Preview {
    HikeDetail(hike: ModelData().hikes[0])
}
