import SwiftUI

struct MoodFaceView: View {
    let mood: Mood

    var body: some View {
        Image(mood.imageName)
            .resizable()
            .interpolation(.high)
            .scaledToFit()
            .frame(width: 120, height: 90)
            .shadow(radius: 8, y: 4)
            .animation(.spring(response: 0.25, dampingFraction: 0.75), value: mood)
    }
}

