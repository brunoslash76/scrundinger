import SwiftUI
import ThemeKit
import SwiftData

struct DetailEditView: View {
	let scrum: DailyScrum
	@State private var attendeeName = ""
	@State private var title: String
	@State private var lengthInMinutesAsDouble: Double
	@State private var theme: Theme
	@State private var attendees: [Attendee]
	@State private var errorWrapper: ErrorWrapper?
	
	@Environment(\.dismiss) private var dismiss
	@Environment(\.modelContext) private var context
	
	private let isCreatingScrum: Bool
	
	init(scrum: DailyScrum?) {
		var scrumToEdit: DailyScrum
		
		if let scrum {
				scrumToEdit = scrum
				isCreatingScrum = false
		} else {
				scrumToEdit = DailyScrum(
						title: "",
						attendees: [],
						lengthInMinutes: 5,
						theme: .sky,
						history: []
				)
				
				isCreatingScrum = true
		}
		
		self.scrum = scrumToEdit
		self.title = scrumToEdit.title
		self.lengthInMinutesAsDouble = scrumToEdit.lengthInMinutesAsDouble
		self.attendees = scrumToEdit.attendees
		self.theme = scrumToEdit.theme
	}
	
	private func saveEdits() throws {
		scrum.title = title
		scrum.lengthInMinutesAsDouble = lengthInMinutesAsDouble
		scrum.theme = theme
		scrum.attendees = attendees
		
		if isCreatingScrum {
				context.insert(scrum)
		}
		
		try? context.save()
	}
	
	var body: some View {
		Form {
			Section(header: Text("Meeting Info")) {
				TextField("Title", text: $title)
					HStack {
						Slider(
							value: $lengthInMinutesAsDouble,
							in: 5...30,
							step: 1
						) {
							Text("Length")
						}
						.accessibilityValue("\(String(format: "%.0f", lengthInMinutesAsDouble)) minutes")
						Spacer()
						Text("\(String(format: "%.0f", lengthInMinutesAsDouble)) minutes")
							.accessibilityHidden(true)
						}
						ThemePicker(selection: $theme)
					}// SECTION
			Section(header: Text("Attendees")) {
				ForEach(attendees) { attendee in
					Text(attendee.name)
				}
				.onDelete { indices in
					attendees.remove(atOffsets: indices)
				}
			HStack {
				TextField("New Attendee", text: $attendeeName)
					Button(action: {
						withAnimation {
							let attendee = Attendee(name: attendeeName)
							attendees.append(attendee)
								attendeeName = ""
							}
						}) {
							Image(systemName: "plus.circle.fill")
								.accessibilityLabel("Add attendee")
					}.disabled(attendeeName.isEmpty)
				}
			}// SECTION
		}// FORM
		.toolbar {
			ToolbarItem(placement: .cancellationAction) {
				Button("Cancel") {
					dismiss()
				}
			}
			ToolbarItem(placement: .confirmationAction) {
				Button("Done") {
					do {
						try saveEdits()
						dismiss()
					} catch {
						errorWrapper = ErrorWrapper(
							error: error,
							guidance: "Daily scrum was not recorded. Try again later."
						)
					}
				}
			}
		}
		.sheet(item: $errorWrapper) {
			dismiss()
		} content: { wrapper in
			ErrorView(errorWrapper: wrapper)
		}
	}
}

#Preview(traits: .dailyScrumSampleData) {
    @Previewable @Query(sort: \DailyScrum.title) var scrums: [DailyScrum]
    DetailEditView(scrum: scrums[0])
}
