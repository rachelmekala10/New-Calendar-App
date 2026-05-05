//
//  FormViewModel.swift
//  New Calendar App
//
//  Created by Adewunmi Banjoko on 5/5/26.
//

import Foundation
import Combine

class FormViewModel: ObservableObject {
    
    @Published var firstName = ""
    @Published var lastName = ""
    @Published var email = ""
    
    var id: String?
    var updating: Bool { id != nil }

    init() {}

    init(_ contact: Contact) {
        firstName = contact.firstName
        lastName = contact.lastName
        email = contact.email
        id = contact.id
    }

    var incomplete: Bool {
        firstName.isEmpty || lastName.isEmpty || email.isEmpty
    }
}
    
