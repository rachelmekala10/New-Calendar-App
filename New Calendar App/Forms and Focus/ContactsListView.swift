//
//  Untitled.swift
//  New Calendar App
//
//  Created by Adewunmi Banjoko on 5/4/26.
//
import SwiftUI

struct ContactsListView: View {
    @EnvironmentObject var store: Store
    @State private var formType: FormType?
    var body: some View {
        NavigationView {
            List {
                ForEach(store.contacts) { contact in
                    HStack(alignment: .center) {
                        Image(systemName: "person.fill")
                            .font(.largeTitle)
                            .foregroundColor(.accentColor)
                        VStack(alignment: .leading) {
                            Text("\(contact.firstName) \(contact.lastName)")
                                .font(.title)
                            Text("\(contact.email)")
                        }
                        Spacer()
                        Button {
                            formType = .update(contact)
                        } label: {
                            Text("Edit")
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .onDelete(perform: store.delete)
            }
            .navigationTitle("Contacts")
            .listStyle(.plain)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        formType = .new
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                    }
                }
            }
            .sheet(item: $formType) { $0 }
        }
        .navigationViewStyle(.stack)
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ContactsListView()
            .environmentObject(Store(preview: true))
    }
}
