//
//  FormType.swift
//  New Calendar App
//
//  Created by Adewunmi Banjoko on 5/4/26.
//


import SwiftUI

enum FormType: Identifiable, View {
    case new
    case update(Contact)
    var id: String {
        switch self {
        case .new:
            return "new"
        case .update:
            return "update"
        }
    }
    
    var body: some View {
        switch self {
        case .new:
            return FormView(viewModel: FormViewModel())
        case .update(let contact):
            return FormView(viewModel: FormViewModel(contact))
        }
    }
}
