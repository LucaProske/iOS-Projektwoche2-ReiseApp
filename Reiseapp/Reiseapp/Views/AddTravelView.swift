//
//  AddTravelView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI
import PhotosUI
import SwiftData

struct AddTravelView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    @StateObject var viewModel = AddTravelViewModel()
    @State private var showingImagePicker = false
    @State private var newTravelerFirstName = ""
    @State private var newTravelerLastName = ""
    @State private var newTravelerAge: Int?
    @State private var selectedAsset: PhotosPickerItem?
    @State private var selectedImage: Image?
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Reiseinformationen") {
                    TextField("Titel", text: $viewModel.title)
                    DatePicker("Startdatum", selection: $viewModel.travelStart, displayedComponents: .date)
                    DatePicker("Enddatum", selection: $viewModel.travelEnd, displayedComponents: .date)
                    TextField("Abreiseziel", text: $viewModel.departureDestination)
                    TextField("Ankunftsziel", text: $viewModel.arrivalDestination)
                    TextField("Ticketpreis", text: $viewModel.ticketPriceString)
                        .keyboardType(.decimalPad)
                    PhotosPicker(
                                            selection: $selectedAsset,
                                            matching: .images,
                                            preferredItemEncoding: .automatic
                                        ) {
                                            Text("Foto auswählen")
                                        }
                                        .onChange(of: selectedAsset) { _, newValue in
                                            Task {
                                                if let data = try? await newValue?.loadTransferable(type: Data.self) {
                                                    viewModel.newImageData = data
                                                    if let uiImage = UIImage(data: data) {
                                                        selectedImage = Image(uiImage: uiImage)
                                                        viewModel.selectedImage = uiImage
                                                    }
                                                }
                                            }
                                        }

                                        if let image = selectedImage {
                                            image
                                                .resizable()
                                                .scaledToFit()
                                                .frame(maxWidth: .infinity)
                                        }
                }
                
                
                Section("Reisende") {
                    if viewModel.localTravelers.isEmpty {
                        Text("Noch keine Reisende hinzugefügt.")
                            .foregroundColor(.secondary)
                    } else {
                        List {
                            ForEach(viewModel.localTravelers) { traveler in
                                HStack {
                                    Text("\(traveler.firstName) \(traveler.lastName), Alter: \(traveler.age)")
                                    Spacer()
                                    Button(role: .destructive) {
                                        viewModel.removeLocalTraveler(traveler: traveler)
                                    } label: {
                                        Image(systemName: "xmark.circle.fill")
                                    }
                                }
                            }
                        }
                    }
                    
                    HStack {
                        TextField("Vorname", text: $newTravelerFirstName)
                        TextField("Nachname", text: $newTravelerLastName)
                        TextField("Alter", value: $newTravelerAge, format: .number)
                            .keyboardType(.numberPad)
                        Button {
                            if !newTravelerFirstName.isEmpty && !newTravelerLastName.isEmpty && newTravelerAge != nil {
                                let newTraveler = Traveler(firstName: newTravelerFirstName, lastName: newTravelerLastName, age: newTravelerAge!)
                                viewModel.addLocalTraveler(traveler: newTraveler)
                                newTravelerFirstName = ""
                                newTravelerLastName = ""
                                newTravelerAge = nil
                            }
                        } label: {
                            Image(systemName: "plus.circle.fill")
                        }
                        .disabled(newTravelerFirstName.isEmpty || newTravelerLastName.isEmpty || newTravelerAge == nil)
                    }
                }
                
                Section("Gesamtpreis") {
                    Text("Gesamtpreis: \(viewModel.totalPrice, specifier: "%.2f") €")
                }
            }
            .navigationTitle("Neue Reise hinzufügen")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Abbrechen") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Speichern") {
                        viewModel.saveTravel(modelContext: modelContext)
                        dismiss()
                    }
                    .disabled(viewModel.isSaveButtonDisabled)
                }
            }
        }
    }
}

#Preview {
    AddTravelView()
}
