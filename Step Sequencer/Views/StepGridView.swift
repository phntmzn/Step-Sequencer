

import SwiftUI

struct StepGridView: View {

    @State private var steps: [Step] = Array(repeating: Step(note: 60, velocity: 100, isActive: false), count: 16)

    var body: some View {
        VStack {
            Text("Step Sequencer")
                .font(.largeTitle)
                .bold()
                .padding()

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 16), spacing: 5) {
                ForEach($steps) { $step in
                    Button(action: { step.isActive.toggle() }) {
                        Rectangle()
                            .foregroundColor(step.isActive ? .green : .gray)
                            .frame(height: 40)
                    }
                }
            }
            .padding()
        }
    }
}

struct StepGridView_Previews: PreviewProvider {
    static var previews: some View {
        StepGridView()
    }
}