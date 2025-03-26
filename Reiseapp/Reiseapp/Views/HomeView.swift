//
//  HomeView.swift
//  Reiseapp
//
//  Created by Dietmar Otto on 24.03.25.
//

import SwiftUI
import SwiftData
struct HomeView: View {
    @Query private var travels: [Travel]
    @State private var showAddTravelSheet: Bool = false
    @EnvironmentObject var travelViewModel: TravelViewModel
    @Environment(\.modelContext) private var context
    @State private var showEditTravelSheet: Bool = false
    var body: some View {
        ZStack {
            GeometryReader { geometry in
                Image("background")
                    .resizable()
                    .scaledToFill()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: geometry.size.width)
                    .edgesIgnoringSafeArea(.all)
                    .opacity(0.7)
            }
            VStack{
                Spacer()
                    .frame(height: 5)
                List(travels, id: \.self) { travel in
                    NavigationLink(destination: TravelDetailView(travel: travel)){
                        HStack{
                            Image("Wolkenfall")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 50, height: 50)
                                .clipShape(Circle())
                                .padding(.trailing, 10)
                            VStack(alignment: .leading){
                                Text(travel.title)
                                    .font(.headline)
                                Text(travel.arrivalDestination)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .swipeActions {
                        Button(role: .destructive){
                            context.delete(travel)
                        } label: {
                            Label("Löschen", systemImage: "")
                        }
                        Button("Bearbeiten", systemImage: ""){
                            showEditTravelSheet.toggle()
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Meine Reisen")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                Button("add", systemImage: "plus") {
                    showAddTravelSheet.toggle()
                }
                .tint(Color.green)
            }
            .sheet(isPresented: $showAddTravelSheet) {
                AddTravelView()
                    .presentationDragIndicator(.visible)
                    .presentationDetents([.large])
            }
            .sheet(isPresented: $showEditTravelSheet) {
                EditTravelDetailView()
                    .presentationDragIndicator(.visible)
                    .presentationDetents([.large])
            }
        }
    }
}

#Preview {
    NavigationStack{
        HomeView()
    }
    .environmentObject(TravelViewModel())
    .modelContainer(for: [Travel.self])
}
