////
////  ContentView.swift
////  Converter
////
////  Created by David Stribling on 22/04/2020.
////  Copyright © 2020 David Stribling. All rights reserved.
////
//
//import SwiftUI
//import Combine
//
//struct ContentView: View {
//    
//    //@State var show = false;
//    @State var activeIndex = 0
//    @State var show = true
//    @State var changePos = false
//    @State var offsetX: CGFloat = 0
//    @State var offsetY: CGFloat = 90
//    @State var lastIndex = 0
//    @State private var number = "Hello"
//    @State var input = 0.0
//    @State var currentUnit = "grams"
//    
//    @State var units = unitData
//    
//    var body: some View {
//        
//        var unitGrid: [[Int]] = []
//        
//        _ = (0...units.count-1).publisher
//            .collect(2)
//            .collect()
//            .sink(receiveValue: { unitGrid = $0 })
//        
//        //Print("\(unitGrid)")
//        
//        return ZStack {
//            
//            
//            //Color(activeIndex < 0 ? .white : units[activeIndex].color)
//            VStack(alignment: .leading) {
//                HStack {
//                    Color(units[activeIndex].color)
//                        .edgesIgnoringSafeArea(.all)
////                        .frame(width: show ? screen.width : (screen.width / 2) - 40, height: show ? screen.height : 90)
//                        .frame(width: screen.width, height: screen.height)
//                        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
//                        .animation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0))
////                        .offset(x: changePos ? 4 : -offsetX, y: changePos ? 43 : -offsetY).animation(nil)
//                        .offset(x: 4, y: 43)
//                    
//                    
//                    Spacer()
//                }
//                //.opacity(show ? 1 : 0)
//                
//                Spacer()
//            }
//            .edgesIgnoringSafeArea(.all)
//            
//            
//            
//            VStack(spacing:20) {
//                
//                Text("\(input) \(currentUnit)")
//                    .font(.title)
//                    .fontWeight(.bold)
//                
//                HStack(spacing: 20) {
//                    Button(action: {
//                        self.input = 100
//                        self.UpdateValues()
//                    }) {
//                        Text("100")
//                    }
//                    Button(action: {
//                        self.input = 325
//                        self.UpdateValues()
//                    }) {
//                        Text("325")
//                    }
//                    Button(action: {
//                        self.input = 1248
//                        self.UpdateValues()
//                    }) {
//                        Text("1248")
//                    }
//                }
//                
//                ForEach(0..<unitGrid.count, id: \.self) { array in
//                    HStack(spacing: 20) {
//                        ForEach(unitGrid[array], id: \.self) { index in
//                            
//                            GeometryReader { geo in
//                                
//                                UnitView(
//                                    unit: self.units[index],
//                                    show: self.$show,
//                                    changePos: self.$changePos,
//                                    activeIndex: self.$activeIndex,
//                                    currentUnit: self.$currentUnit
//                                )
//                                    .background(self.activeIndex == index ? Color(.white) : Color(.white).opacity(0.2))
////                                    .background(self.activeIndex != index && self.show  ? Color(.white).opacity(0.2) : Color(self.units[index].color))
//                                    .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
//                                    .shadow(color: Color(self.units[index].color).opacity(0.2), radius: 20, x: 0, y: 20)
//                                    .foregroundColor(self.activeIndex == index ? Color(self.units[index].color) :Color(.white))
//                                    .animation(.easeInOut)
//                                    .onTapGesture {
//                                        self.offsetX = -geo.frame(in: .global).minX
//                                        self.offsetY = -geo.frame(in: .global).minY
//                                        self.changePos.toggle()
//                                        
//                                        //self.show.toggle()
//                                        
//                                        if(self.show == true) {
//                                            self.currentUnit = self.units[index].unitText
//                                            self.activeIndex = index
//                                            self.lastIndex = index
//                                        } else {
//                                            self.activeIndex = -1
//                                        }
//                                        
//                                }
//                                self.Print("\(-geo.frame(in: .global).minY)")
//                            }
//                            .frame(width: (screen.width / 2) - 40, height: 90)
//                            
//                        }
//                    }
//                }
//            }
//            
//            
//            
//        }
//        
//    }
//    func UpdateValues() {
//        self.units[0].value = self.convertTo(to: "grams")
//        self.units[1].value = self.convertTo(to: "kilograms")
//        self.units[2].value = self.convertTo(to: "pounds")
//        self.units[3].value = self.convertTo(to: "ounces")
//        
//        //        self.g = self.convertTo(to: "grams")
//        //        self.lb = self.convertTo(to: "pounds")
//        //        self.oz = self.convertTo(to: "ounces")
//        //        self.kg = self.convertTo(to: "kilograms")
//    }
//    
//    func convertTo(to: String) -> Double {
//        
//        var constant = 1.0
//        
//        switch self.currentUnit {
//        case "grams":
//            if to == "kilograms" {
//                constant = 0.001
//            } else if to == "ounces" {
//                constant = 0.035274
//            } else if to == "pounds" {
//                constant = 0.00220462
//            }
//        case "kilograms":
//            if to == "grams" {
//                constant = 1000
//            } else if to == "ounces" {
//                constant = 35.274
//            } else if to == "pounds" {
//                constant = 2.20462
//            }
//        case "ounces":
//            if to == "grams" {
//                constant = 28.3495
//            } else if to == "kilograms" {
//                constant = 0.0283495
//            } else if to == "pounds" {
//                constant = 0.0625
//            }
//        case "pounds":
//            if to == "grams" {
//                constant = 453.592
//            } else if to == "kilograms" {
//                constant = 0.453592
//            } else if to == "ounces" {
//                constant = 16
//            }
//        default:
//            constant = 1.0
//        }
//        
//        return constant * self.input
//    }
//    
//}
//
//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        ContentView()
//    }
//}
//
//let screen = UIScreen.main.bounds
//
//struct UnitView: View {
//    
//    var unit: Unit
//    @Binding var show: Bool
//    @Binding var changePos: Bool
//    @Binding var activeIndex: Int
//    @Binding var currentUnit: String
//    var offsetX: CGFloat = 0
//    var offsetY: CGFloat = 0
//    
//    var body: some View {
//        
//        
//        VStack {
//            if show {
//                Text("\(unit.value, specifier: "%.1f")")
//                    .font(.system(.title, design: .rounded))
//                    .fontWeight(.heavy)
//            } else {
//                Text(unit.title)
//                    .font(.system(.title, design: .rounded))
//                    .fontWeight(.heavy)
//            }
//            
//            Text(unit.unitText)
//                .font(.system(.body, design: .rounded))
//            //.foregroundColor(Color(show ? unit.color : .white))
//        }
//            //.padding()
//            .frame(width: (screen.width / 2) - 40, height: 90)
//            //.background(Color(show ? .white : unit.color))
//            //            .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
//            //            .shadow(color: Color(unit.color).opacity(0.2), radius: 20, x: 0, y: 20)
//            .zIndex(2)
//            .animation(.easeInOut)
//        
//    }
//    
//}
//
//struct Unit: Identifiable {
//    var id = UUID()
//    var title: String
//    var unitText: String
//    var value: Double
//    var color: UIColor
//    var show: Bool
//}
//
//var unitData = [
//    Unit(title: "g", unitText: "grams", value: 0.0, color: #colorLiteral(red: 0.9058823529, green: 0.2980392157, blue: 0.2352941176, alpha: 1), show: false),
//    Unit(title: "kg", unitText: "kilograms", value: 0.0, color: #colorLiteral(red: 0.9019607843, green: 0.4941176471, blue: 0.1333333333, alpha: 1), show: false),
//    Unit(title: "lb", unitText: "pounds", value: 0.0, color: #colorLiteral(red: 0.9450980392, green: 0.768627451, blue: 0.05882352941, alpha: 1), show: false),
//    Unit(title: "oz", unitText: "ounces", value: 0.0, color: #colorLiteral(red: 0.1529411765, green: 0.6823529412, blue: 0.3764705882, alpha: 1), show: false),
//]
//
//extension View {
//    func Print(_ vars: Any...) -> some View {
//        for v in vars { print(v) }
//        return EmptyView()
//    }
//}
