import SwiftUI
import Combine

struct ContentView: View {
    @State private var state = TimerState()
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 40) {
            
            // Timer Section
            VStack(spacing: 15) {
                timerDisplay(seconds: state.timeElapsed)
                
                Button(action: {
                    state = TimerReducer.reduce(currentState: state, action: .timerToggleButtonTapped)
                }) {
                    Text(state.isTimerRunning ? "PAUSE TIMER" : "START TIMER")
                        .font(.headline)
                        .padding(.horizontal, 30)
                        .padding(.vertical, 12)
                        .background(.regularMaterial)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 3)
                }
            }
            
            Divider().padding(.horizontal, 40)
            
            // Counter Section
            VStack(spacing: 20) {
                counterDisplay(count: state.clickCount)
                
                circleButton {
                    state = TimerReducer.reduce(currentState: state, action: .circleButtonTapped)
                }
            }
        }
        .onReceive(timer) { _ in
            state = TimerReducer.reduce(currentState: state, action: .timerTicked)
        }
    }
    
    // MARK: - View Components
    
    private func timerDisplay(seconds: Int) -> some View {
        Text(TimerReducer.formatTime(seconds: seconds))
            .font(.system(size: 70, weight: .bold, design: .monospaced))
    }
    
    private func counterDisplay(count: Int) -> some View {
        Text("Button clicked: \(count) times")
            .font(.headline)
            .foregroundColor(.secondary)
    }
    
    private func circleButton(action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Color.clear
                .frame(width: 180, height: 180)
        }
        .background(.ultraThinMaterial)
        .overlay(
            Circle()
                .stroke(Color.primary.opacity(0.2), lineWidth: 1.5)
        )
        .clipShape(Circle())
        .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ContentView()
}
