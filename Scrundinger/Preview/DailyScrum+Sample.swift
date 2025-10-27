/*
 See LICENSE folder for this sample’s licensing information.
 */

import Foundation
import ThemeKit

extension DailyScrum {
    static let sampleData: [DailyScrum] =
    [
        DailyScrum(title: "Design",
                   attendees: [Attendee(name: "Cathy"), Attendee(name: "Daisy"), Attendee(name: "Simon"), Attendee(name: "Jonathan")],
                   lengthInMinutes: 10,
                   theme: .yellow, history: []),
        DailyScrum(title: "App Dev",
                   attendees: [Attendee(name: "Katie"), Attendee(name: "Gray"), Attendee(name: "Euna"), Attendee(name: "Luis"), Attendee(name: "Darla")],
                   lengthInMinutes: 5,
                   theme: .orange, history: []),
        DailyScrum(title: "Web Dev",
                   attendees: [Attendee(name: "Chella"), Attendee(name: "Chris"), Attendee(name: "Christina"), Attendee(name: "Eden"), Attendee(name: "Karla"), Attendee(name: "Lindsey"), Attendee(name: "Aga"), Attendee(name: "Chad"), Attendee(name: "Jenn"), Attendee(name: "Sarah")],
                   lengthInMinutes: 5,
                   theme: .poppy, history: [])
    ]
}
