//
//  ContentView.swift
//  Converter
//
//  Created by David Stribling on 22/04/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI
import Combine

struct ContentView: View {
    
    //@ObservedObject var state = ConverterModelView()
    @EnvironmentObject var state: ConverterModelView
    
    @State var viewState = CGSize.zero
    
    @State var showIngredients = false
    @State var showSettings = false
    @State var showAddUnits = false
    
    var keyboard = keyboardData
    @State var ingredients = ingredientData
    let converter = ConverterClass()
    
    @State var keyboardGrid: [[Int]] = []
    
    @State var cursorOpacity: Double = 0.0
    
    @State var dragPosition: CGSize = .zero
    
    var body: some View {
        
        return ZStack {
            
            state.themes[state.currentTheme].background[state.activeIndex % state.themes[state.currentTheme].background.count]
                .edgesIgnoringSafeArea(.all)
                .animation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0))
            //.frame(width: screen.width, height: screen.height)
            //.clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
            //.offset(x: 0, y: -5)
            
            
            VStack() {
                
                ZStack {
                    
                    Rectangle()
                    .frame(height: 60)
                    .padding(.top, 20)
                    .foregroundColor(state.themes[state.currentTheme].background[state.activeIndex % state.themes[state.currentTheme].background.count])
                    //.shadow(color: Color(.black), radius: 10)
                    .shadow(color: state.themes[state.currentTheme].background[state.activeIndex % state.themes[state.currentTheme].background.count], radius: 7, x: 0, y: 20)
                    //.zIndex(1)
                    .animation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0))
                    
                    HStack {
                        
                        Button(action: {
                            self.showIngredients.toggle()
                        }) {
                            Text(ingredients[state.currentIngredient].emoji)
                                .font(.system(.largeTitle, design: .rounded))
                                //.padding(5)
                                .frame(width: 50, height: 50)
                                .background(state.themes[state.currentTheme].ingredientBG)
                                .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                            
                        }
                        .buttonStyle(BounceButtonStyle())
                        .sheet(isPresented: $showIngredients, onDismiss: { self.state.UpdateValues() }) {
                            IngredientsList().environmentObject(self.state)
                        }
                        
                        
                        
                        Text(self.state.input)
                            .font(.system(.largeTitle, design: .rounded))
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .lineLimit(1)
                            .animation(nil)
                        
                        Rectangle()
                            .frame(width: 4, height: 50)
                            .cornerRadius(5)
                            .foregroundColor(state.themes[state.currentTheme].cursor)
                            .offset(x: -2)
                            .opacity(cursorOpacity)
                            .onAppear {
                                let baseAnimation = Animation.easeInOut(duration: 0.5)
                                let repeated = baseAnimation.repeatForever(autoreverses: true)

                                return withAnimation(repeated) {
                                    self.cursorOpacity = 1.0
                                }
                            }
                        
                        
                        Text(state.units[state.activeIndex].title)//.fontWeight(.bold)
                            .font(.system(.largeTitle, design: .rounded))
                            .frame(width: 50)
                            .opacity(0.6)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                            .animation(nil)
                        
                    }
                    .frame(height: 60)
                    .foregroundColor(state.themes[state.currentTheme].inputText[state.activeIndex % state.themes[state.currentTheme].inputText.count])
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    //.zIndex(2)
                    
                    
                    
                }
                .zIndex(2)
                .onTapGesture {
                    self.state.keyboardShow.toggle()
                }

                
                Spacer()
                
                ZStack {
                    VStack {
                        
                        ScrollView(showsIndicators: false) {
                            VStack(alignment: .leading, spacing: 15) {
                                
                                ForEach(0..<state.unitGrid.count, id: \.self) { array in
                                    HStack(spacing: 15) {
                                        ForEach(self.state.unitGrid[array], id: \.self) { index in
                                            
                                            UnitView(
                                                unit: self.state.units[index],
                                                index: index
                                            )
                                            
                                            //.animation(.linear)
                                            
                                        }
                                    }
                                }
                                
                                Rectangle()
                                    .frame(width: 30, height: 20)
                                    .foregroundColor(Color(.white).opacity(0.001))
                                
                                HStack(spacing: 15) {
                                    Button(action: {self.showAddUnits.toggle()}) {
                                        HStack {
                                            Image(systemName: "plus")
                                                .font(.system(size: 20, weight: .heavy))
                                                .foregroundColor(state.themes[state.currentTheme].unitText.opacity(0.4))
                                            Text("Add unit").fontWeight(.bold)
                                        }
                                        .font(.system(.body, design: .rounded))
                                        .frame(width: (screen.width / 2) - 27.5, height: 60)
                                        .foregroundColor(state.themes[state.currentTheme].unitText)
                                            //.background(Color(.white).opacity(0.2))
                                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                                    .strokeBorder(state.themes[state.currentTheme].unitBG, lineWidth: 4)
                                        )
                                    }
                                    .buttonStyle(BounceButtonStyle())
                                    .sheet(isPresented: $showAddUnits, onDismiss: {
                                    }) {
                                        AddUnitDirect().environmentObject(self.state)
                                    }
                                    
                                    Button(action: {self.showSettings.toggle()}) {
                                        HStack {
                                            Image(systemName: "gear")
                                                .font(.system(size: 17, weight: .heavy))
                                                .foregroundColor(state.themes[state.currentTheme].unitText.opacity(0.4))
                                            Text("Settings").fontWeight(.bold)
                                        }
                                        .font(.system(.body, design: .rounded))
                                        .frame(width: (screen.width / 2) - 27.5, height: 60)
                                        .foregroundColor(state.themes[state.currentTheme].unitText)
                                            //.background(Color(.white).opacity(0.2))
                                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                                    .strokeBorder(state.themes[state.currentTheme].unitBG, lineWidth: 4)
                                        )
                                    }
                                    .buttonStyle(BounceButtonStyle())
                                    .sheet(isPresented: $showSettings, onDismiss: {
                                        self.state.RefreshUnits()
                                        self.state.UpdateValues()
                                    }) {
                                        Settings().environmentObject(self.state)
                                    }
                                }
                                
                                
                            }
                            .padding(.top, 30)
                            .padding(.bottom, 100)
                        }
                        .frame(maxHeight: .infinity)
                        .frame(height: state.keyboardShow ? screen.height - 90 - 300 : nil)
                            //.frame(height: keyboardShow ? screen.height - 90 - 300 : screen.height - 140)
                            .offset(y: -8)
                            .animation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0))
                            .gesture(
                                DragGesture().onChanged { value in
                                    self.dragPosition = value.translation
                                }
                                .onEnded { value in
                                    if self.dragPosition.height > 50 {
                                        self.state.keyboardShow = false
                                    }
                                    
                                    self.dragPosition = .zero
                                }
                        )
                        
                        
                        
                        Spacer()
                    }
                    .edgesIgnoringSafeArea(.bottom)
                    
                    
                    VStack {
                        Spacer()
                        VStack(spacing:15) {
                            
                            ForEach(0..<keyboardGrid.count, id: \.self) { array in
                                
                                //let keyWidth =(screen.width / 5 - 21.25)
                                
                                HStack(spacing: 15) {
                                    ForEach(self.keyboardGrid[array], id: \.self) { index in
                                        Button(action: {
                                            self.state.keyboardAction(self.keyboard[index].action, self.keyboard[index].text)
                                        }) {
                                            ZStack {
                                                Text(self.keyboard[index].showIcon ? "" : self.keyboard[index].text)
                                                    .fontWeight(.bold)
                                                if(self.keyboard[index].showIcon) {
                                                    if(self.keyboard[index].hasImage) {
                                                        Image(self.keyboard[index].iconText)
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 25)
                                                    } else {
                                                        Image(systemName: self.keyboard[index].iconText)
                                                            .font(.system(size: 22, weight: .heavy))
                                                        
                                                    }
                                                    
                                                    
                                                    
                                                }
                                            }
                                            .frame(width: self.keyboard[index].wide ? (screen.width / 5 - 13.25) * 2 : screen.width / 5 - 21.25, height: screen.width / 5 - 21.25)
                                            .background(self.state.operand == self.keyboard[index].text && self.state.mathsInProgress && !self.state.isTypingNumber ? self.state.themes[self.state.currentTheme].selectedUnitBG[self.state.activeIndex % self.state.themes[self.state.currentTheme].selectedUnitBG.count] : self.state.themes[self.state.currentTheme].unitBG)
                                            .animation(.linear(duration: 0.2))
                                            .foregroundColor(self.state.operand == self.keyboard[index].text && self.state.mathsInProgress && !self.state.isTypingNumber ? self.state.themes[self.state.currentTheme].selectedUnitText[self.state.activeIndex % self.state.themes[self.state.currentTheme].selectedUnitText.count] : self.state.themes[self.state.currentTheme].unitText)
                                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                        }
                                        .buttonStyle(BounceButtonStyle())
                                        
                                        
                                    }
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 30)
                        .zIndex(2)
                        //.animation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0))
                        .font(.system(.title, design: .rounded))
                        //.foregroundColor(state.themes[state.currentTheme].unitText)
                        .background(state.themes[state.currentTheme].background[state.activeIndex % state.themes[state.currentTheme].background.count].shadow(color: state.themes[state.currentTheme].background[state.activeIndex % state.themes[state.currentTheme].background.count], radius: 5, x: 0, y: -25))
                        .offset(y: self.state.keyboardShow ? viewState.height : 600)
                            .animation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0))

                        
                    }
                    .edgesIgnoringSafeArea(.bottom)
                }
            }
            //.edgesIgnoringSafeArea(nil)
            //.padding(.top, 44)
            
            
            
        }.onAppear {
            
            if (self.state.units2.isEmpty) {
                for unit in self.state.unitsAll {
                    if (unit.show == true) {
                        self.state.units2.append(unit)
                    }
                }
                
            }
            
            self.state.units = self.state.units2
            
            
            _ = (0...self.state.units.count-1).publisher
                .collect(2)
                .collect()
                .sink(receiveValue: { self.state.unitGrid = $0 })
            
            _ = (0...self.keyboard.count-1).publisher
                .collect(5)
                .collect()
                .sink(receiveValue: { self.keyboardGrid = $0 })
            
            //self.state.units = self.state.units2
            
            for unit in self.state.unitsAll {
                if (unit.show == false) {
                    self.state.unitsOff.append(unit)
                }
            }
            
            AppStoreReviewManager.requestReviewIfAppropriate()
            
        }
        
    }
    
    func UpdateUnits() {
        for unit in state.units {
            if (unit.show == true) {
                state.units2.append(unit)
            }
        }
    }
    
    
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView().environmentObject(ConverterModelView())
    }
}

let screen = UIScreen.main.bounds

struct UnitView: View {
    
    var unit: Unit
    let converter = ConverterClass()
    let index: Int
    
    @EnvironmentObject var state: ConverterModelView
    
    var body: some View {
        
        Button(action: {
            if (!self.state.keyboardShow) {
                self.state.keyboardShow = true
            }
            
            if (self.state.activeIndex != self.index) {
                self.state.activeIndex = self.index
                if (self.state.units[self.index].value == "0.0") {
                    self.state.input = "0"
                } else {
                    let formatValue = Double(self.state.units[self.index].value)!
                    var formatString = String(format: "%.2f", formatValue)
                    if(formatString.suffix(2) == "00") {
                        formatString = String(formatString.dropLast(3))
                    } else if (formatString.suffix(1) == "0") {
                        formatString = String(formatString.dropLast())
                    }
                    
                    self.state.input = formatString
                }
                
                self.state.changed = true
                //self.ResetCalc()
            }
            
            
        }) {
            VStack {
                Text(converter.formatValue(Double(unit.value)!)).fontWeight(.bold)
                    .font(.system(.title, design: .rounded))
                    //.minimumScaleFactor(0.5)
                    .lineLimit(1)
                    .allowsTightening(true)
                    .animation(nil)
                
                Text(unit.displayText)
                    .font(.system(.headline, design: .rounded))
                    .allowsTightening(true)
            }
            .frame(width: (screen.width / 2) - 27.5, height: 80)
            .background(self.state.activeIndex == self.index ? state.themes[state.currentTheme].selectedUnitBG[state.activeIndex % state.themes[state.currentTheme].selectedUnitBG.count] : state.themes[state.currentTheme].unitBG)
            .animation(nil)
            .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
            .foregroundColor(self.state.activeIndex == self.index ? state.themes[state.currentTheme].selectedUnitText[state.activeIndex % state.themes[state.currentTheme].selectedUnitText.count] : state.themes[state.currentTheme].unitText)
            //.animation(.easeInOut)
        }
        .buttonStyle(BounceButtonStyle())
        
    }
    
}

struct BounceButtonStyle: ButtonStyle {
    func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.spring(response: 0.2, dampingFraction: 0.3, blendDuration: 0))
    }
}

extension View {
    func Print(_ vars: Any...) -> some View {
        for v in vars { print(v) }
        return EmptyView()
    }
}
