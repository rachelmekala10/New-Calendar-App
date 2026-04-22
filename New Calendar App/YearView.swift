//
//  YearView.swift
//  New Calendar App
//
//  Created by Rachel Mekala on 4/21/26.
//

import SwiftUI

struct YearView: View {
    let year: Int
    let currentMonth: Int
    let onSelectMonth: (Int) -> Void

    @Environment(\.dismiss) private var dismiss   // SAFE in Xcode 26

    private var fourMonthWindow: [Int] {
        switch currentMonth {
        case 1...4:
            return [1, 2, 3, 4]          // Jan–Apr
        case 5...8:
            return [5, 6, 7, 8]          // May–Aug
        default:
            return [9, 10, 11, 12]       // Sep–Dec
        }
    }


    var body: some View {
        VStack(spacing: 20) {
            Text("\(year)")
                .font(.largeTitle)
                .bold()

            ForEach(fourMonthWindow, id: \.self) { month in
                Button {
                    onSelectMonth(month)   // update CalendarView
                    dismiss()              // immediately return
                } label: {
                    Text(Date.monthName(from: month))
                        .font(.title2)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(10)
                }
            }

            Spacer()
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        YearView(year: 2024, currentMonth: 4) { _ in }
    }
}
