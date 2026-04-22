//
//  ContentView.swift
//  New Calendar App
//
//  Created by Rachel Mekala on 4/20/26.
//

import SwiftUI

struct CalendarView: View {

    @State private var monthNum: String = Date().monthInt.description
    @State private var color: Color = .blue
    @State private var basic: Color = .red
    @State private var date = Date.now
    @State private var showMenu = false
    let daysOfWeek = Date.capitalizedFirstLettersOfWeekdays
    let columns = Array(repeating: GridItem(.flexible()), count: 7)
    let monthList = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
    
    @State private var days: [Date] = []
    
    var body: some View {
      
        ZStack {
           
            
        
            //first calendar tab
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"rectangle.fill")
                    .foregroundColor(Color(red: 0.212, green: 0.405, blue: 0.516))
                   
                    .scaleEffect(4.5)
                
            }
            .position(x:63, y:280)
            
            
            //second calendar tab
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"rectangle.fill")
                    .foregroundColor(Color(red: 0.444, green: 0.625, blue: 0.728))
                   
                    .scaleEffect(4.5)
                
            }
            .position(x:140, y:280)
         
            
            //third calendar tab
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"rectangle.fill.badge.plus")
                    .foregroundColor(Color(red: 0.15, green: 0.278, blue: 0.356))
                   
                    .scaleEffect(4.5)
                    .rotationEffect(.init(degrees: 180))
                
            }
            .position(x:190, y:280)
            
            
            //background rectangle of calendar
            RoundedRectangle(cornerRadius: 10).fill(Color.white) .frame(maxWidth: 1500, maxHeight: 299)
                .position(x:186, y:430)
            
          
            VStack {
              
                //LabeledContent("Calendar Color") {
                  //  ColorPicker("", selection: $color, supportsOpacity: false)
              //  }
              //LabeledContent("Date/Time") {
                //   DatePicker("", selection: $date)
               // }
                //these are for the color changer and date picker
                
                HStack {
                    // i want to include lines underneath each week for people who may have trouble distinguishing it from other weeks
                    ForEach(daysOfWeek.indices, id: \.self) { index in
                        Text(daysOfWeek[index])
                            .fontWeight(.black)
                            .foregroundStyle(color)
                            .frame(maxWidth: .infinity)
                    }
                    
                }
                LazyVGrid(columns: columns) {
                    ForEach(days, id: \.self) { day in
                        if day.monthInt != date.monthInt {
                            Text("")
                        } else {
                            Text(day.formatted(.dateTime.day()))
                                .fontWeight(.bold)
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, minHeight: 40)
                                .background(
                                    Circle()
                                        .foregroundStyle(
                                            Date.now.startOfDay == day.startOfDay
                                            ? .red.opacity(0.3)
                                            :  color.opacity(0.3)
                                        )
                                )
                        }
                       
                    }
                 
                }
                
                
            }
            Text(monthList[Calendar.current.component(.month, from: date) - 1])
                .font(.largeTitle)
                .position(x:180, y:180)
            .fontWeight(.bold)
            .foregroundColor(Color(hue: 0.56, saturation: 0.0, brightness: 1.0, opacity: 0.968))
            
            
            //year button
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"arrowshape.left.fill")
                    .foregroundColor(.black)
                   
                    .scaleEffect(2.5)
                
            }
            .position(x:35, y:120)
            
            //plus sign
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"plus")
                    .foregroundColor(.black)
                   
                    .scaleEffect(2.5)
                
            }
            .position(x:299, y:53)
            
            //search
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"magnifyingglass")
                    .foregroundColor(.black)
                   
                    .scaleEffect(2.5)
                
            }
            .position(x:355, y:53)
            
            // menu
            Button(action: {
                withAnimation(.easeInOut){
                    showMenu.toggle()
                }
            }) {
                Image(systemName: "line.3.horizontal")
                    .foregroundColor(.black)
                   
                    .scaleEffect(2.5)
                
            }
            .position(x:35, y:53)
            
            
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"rectangle.fill")
                    .foregroundColor(Color(red: 0.212, green: 0.405, blue: 0.516))
                   
                    .scaleEffect(7.5)
                
            }
            .position(x:87, y:800)
            
            
       
            
            Button(action: {
                print("")
            }) {
                Label("", systemImage:"rectangle.fill")
                    .foregroundColor(Color(red: 0.175, green: 0.329, blue: 0.425))
                   
                    .scaleEffect(7.5)
                
            }
            .position(x:230, y:800)
            
            
          
          
            
            
            
            Button(action: {
                print("")
            }) {
                Label("", systemImage: "rectangle.fill")
                    .foregroundColor(Color(red: 0.15, green: 0.278, blue: 0.352))
                      
                    .scaleEffect(7.5)
                      
               }
            .position(x:360, y:800)
            
            HStack {
                Button(action: {
                    date = Calendar.current.date(byAdding: .month, value: -1, to: date)!
                }) {
                    Label("", systemImage:"arrowshape.left.fill")
                        .foregroundColor(.black)
                       
                        .scaleEffect(2.5)
                    
                }
                .frame(width: 250.0)
                Spacer()
                Button(action: {
                   
                    date = Calendar.current.date(byAdding: .month, value: +1, to: date)!
                }) {
                
                    Label("", systemImage:"arrowshape.right.fill")
                        .foregroundColor(.black)
                       
                        .scaleEffect(2.5)
                    
                }
                
                
                
                
                
                
            }
            .position(x:140, y:650)
            
            if showMenu{
                HStack(spacing: 0){
                    SideMenu()
                        .transition(.move(edge:.leading))
                    Spacer()
                }
                .zIndex(1)
                
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture{
                        withAnimation(.easeInOut(duration: 0.25)){
                            showMenu = false
                        }
                    }
            }
            
            
            
            
        }
       
       
        .padding()
        .onAppear
         {
            days = date.calendarDisplayDays
        }
        .onChange(of: date) {
            days = date.calendarDisplayDays
        }
        .background(Color.red).ignoresSafeArea(.all)
    }
        
}


#Preview {
    CalendarView()
}
