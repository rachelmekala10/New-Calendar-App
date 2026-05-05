//
//  Untitled.swift
//  New Calendar App
//
//  Created by Adewunmi Banjoko on 5/4/26.
//
import SwiftUI

fileprivate enum ContactFormType: Identifiable, View {
    case new
    case update(Contact)

    var id: String {
        switch self {
        case .new: return "new"
        case .update(let contact): return "update-\(contact.id)"
        }
    }

    var body: some View {
        switch self {
        case .new:
            ContactFormContainer(mode: .new)
        case .update(let contact):
            ContactFormContainer(mode: .edit(contact))
        }
    }
}

fileprivate struct ContactFormContainer: View {
    enum Mode {
        case new
        case edit(Contact)
    }

    let mode: Mode
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 16) {
                switch mode {
                case .new:
                    Text("New Contact")
                        .font(.title)
                case .edit(let contact):
                    Text("Edit Contact")
                        .font(.title)
                    Text("\(contact.firstName) \(contact.lastName)")
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            .padding()
            .navigationTitle("Contact")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { dismiss() }
                }
            }
        }
        .navigationViewStyle(.stack)
    }
}

struct ContactsListView: View {
    @EnvironmentObject var store: Store
    @State private var formType: ContactFormType?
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
            .sheet(item: $formType) { form in
                form
            }
        }
        .navigationViewStyle(.stack)
    }
}

//struct ProfileView_Previews: PreviewProvider {
  //  static var previews: some View {
     //   ContactsListView()
       //     .environmentObject(Store(preview: true))
   // }
//}
