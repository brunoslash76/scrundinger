import SwiftUI
import SwiftData

@main
struct ScrundingerApp: App {
    @State private var scrums = DailyScrum.sampleData
    
    var body: some Scene {
        WindowGroup {
            ScrumsView()
        }
				.modelContainer(for: DailyScrum.self)
				
    }
}
