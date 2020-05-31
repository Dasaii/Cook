//
//  Settings.swift
//  Converter
//
//  Created by David Stribling on 23/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI
import UIKit
import MessageUI

struct Settings: View {
    
    @EnvironmentObject var state: ConverterModelView
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    private let productURL = URL(string: "https://itunes.apple.com/app/id1512961565")!

    @State private var showShareSheet = false
    
    @State var result: Result<MFMailComposeResult, Error>? = nil
    @State var isShowingMailView = false
    
    var body: some View {
        
        return NavigationView {
            ZStack {
                ScrollView {
                    VStack {
                        
                        VStack {
                            
                            Image("converticon")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 80)
                                .clipShape(RoundedRectangle(cornerRadius: 17, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 17, style: .continuous)
                                        .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 2))
                            )
                                .padding(.bottom, 10)
                            .padding(.top, 90)
                            
                            Text("Cooking Units Converter").bold()
                                .font(.system(.title, design: .rounded))
                                .padding(.bottom, 5)
                            
                            Text("Version \(UIApplication.appVersion!)")
                                .font(.system(.body, design: .rounded))
                                .foregroundColor(Color(.systemGray))
                                .padding(.bottom, 20)
                            
                        }
                        
                        List {
                            
                            Section(header: Text("GENERAL").padding(.top, 20)) {
                                NavigationLink(destination: ManageUnits()) {
                                    Text("Manage Units")
                                }
                                NavigationLink(destination: AddUnit()) {
                                    Text("Add Unit")
                                }
                            }
                            
                            Section(header: Text("THEME")) {
                                
                                NavigationLink(destination: ThemeList()) {
                                    Text("Change theme")
                                }
                                
                                NavigationLink(destination: ColourSetList()) {
                                    if (state.regionCode == "UK" || state.regionCode == "AU") {
                                        Text("Change colours")
                                    } else {
                                        Text("Change colors")
                                    }
                                }
                                
                                NavigationLink(destination: CookPro()) {
                                    Text("Upgrade to Cook Pro")
                                }
                                
//                                NavigationLink(destination: DarkModeList()) {
//                                    HStack {
//                                        Text("Dark mode")
//                                        Spacer()
//                                        Text("\(self.state.darkmode)")
//                                            .foregroundColor(Color(.systemGray))
//                                        
//                                    }
//                                }
                            }
                            
                            
                            Section(header: Text("SUPPORT US")) {
                                
                                Button(action: {
                                    self.showShareSheet = true  
                                }) {
                                    HStack {
                                        Text("Share 💕")
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(.systemGray2))
                                    }
                                    .sheet(isPresented: $showShareSheet) {
                                        ShareSheet(activityItems: [self.productURL])
                                    }
                                }
                                
                                
                                Button(action: {
                                    self.WriteReview()
                                }) {
                                    HStack {
                                        Text("Rate us ✨")
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(.systemGray2))
                                    }
                                }
                                
                                Button(action: {
                                    UIApplication.shared.open(URL(string: "https://forms.gle/uFYqPRuzBs3esTpn6")!)
                                }) {
                                    HStack {
                                        Text("Send feedback 💬")
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(.systemGray2))
                                    }
                                }
                                
//                                Button(action: {
//                                    self.isShowingMailView.toggle()
//                                }) {
//                                    HStack {
//                                        Text("Give feedback")
//                                        Spacer()
//                                        Image(systemName: "chevron.right")
//                                            .font(.system(size: 14, weight: .medium))
//                                        .foregroundColor(Color(.systemGray2))
//                                    }
//                                    .disabled(!MFMailComposeViewController.canSendMail())
//                                    .sheet(isPresented: $isShowingMailView) {
//                                        MailView(result: self.$result)
//                                    }
//                                }
                                
                            }
                            
                            Section(header: Text("ABOUT")) {
                                HStack {
                                    Text("Created by")
                                    Spacer()
                                    Text("David Stribling")
                                        .foregroundColor(Color(.systemGray))
                                }
                                Button(action: {
                                    UIApplication.shared.open(URL(string: "https://twitter.com/dasaii")!)
                                }) {
                                    HStack {
                                        Text("Follow me on Twitter")
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(.systemGray2))
                                    }
                                }
                                Button(action: {
                                    UIApplication.shared.open(URL(string: "https://davidstribling.com")!)
                                }) {
                                    HStack {
                                        Text("Visit my website ✌️")
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(.systemGray2))
                                    }
                                }
                                
                                
                                   
                                        
                                }
                            
                            Section(header: Text("LEGAL STUFF")) {
                                
                                Button(action: {
                                    UIApplication.shared.open(URL(string: "https://docs.google.com/document/d/1CWO_BfHQbIZNO638qqg_wbRrxOW6ans8jQV3iLxDwuw/edit?usp=sharing")!)
                                }) {
                                    HStack {
                                        Text("Privacy policy")
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(.systemGray2))
                                    }
                                }
                                
                            }
                            
                        }.listStyle(GroupedListStyle())
                        .environment(\.horizontalSizeClass, .regular)
                            .font(.system(.body, design: .rounded))
                        .frame(height: 900)
                        .accentColor(Color(.label))
                    }
                }.navigationBarHidden(true)
                .navigationBarTitle(Text("Settings"))
                    .edgesIgnoringSafeArea([.bottom])
            
                VStack {
                    HStack {
                        Spacer()
                        
                        Button(action: {
                            self.presentationMode.wrappedValue.dismiss()
                        }) {
                            ZStack {
                                Circle()
                                    .frame(width: 40, height: 40)
                                    .foregroundColor(Color(.systemGray5))
                                    //.background(Blur())
                                Image(systemName: "xmark")
                                 .font(.system(size: 18, weight: .heavy))
                                    .foregroundColor(Color(.label))
                                
                            }
                            .padding(.trailing, 20)
                            .padding(.top, 20)
                        }
                    }
                    Spacer()
                }

            
            }
            
            
            
        }
        .accentColor(self.state.colourSets[self.state.currentColourSet].colours[self.state.activeIndex % self.state.colourSets[self.state.currentColourSet].colours.count])
        
    }
    
    
    func WriteReview() {
        
        var components = URLComponents(url: productURL, resolvingAgainstBaseURL: false)
        
        components?.queryItems = [
            URLQueryItem(name: "action", value: "write-review")
        ]
        
        guard let writeReviewURL = components?.url else {
            return
        }
        
        UIApplication.shared.open(writeReviewURL)
        
        
    }
    
}

struct ShareSheet: UIViewControllerRepresentable {
    typealias Callback = (_ activityType: UIActivity.ActivityType?, _ completed: Bool, _ returnedItems: [Any]?, _ error: Error?) -> Void
      
    let activityItems: [Any]
    let applicationActivities: [UIActivity]? = nil
    let excludedActivityTypes: [UIActivity.ActivityType]? = nil
    let callback: Callback? = nil
      
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(
            activityItems: activityItems,
            applicationActivities: applicationActivities)
        controller.excludedActivityTypes = excludedActivityTypes
        controller.completionWithItemsHandler = callback
        return controller
    }
      
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {
        // nothing to do here
    }
}

struct MailView: UIViewControllerRepresentable {

    @Environment(\.presentationMode) var presentation
    @Binding var result: Result<MFMailComposeResult, Error>?

    class Coordinator: NSObject, MFMailComposeViewControllerDelegate {

        @Binding var presentation: PresentationMode
        @Binding var result: Result<MFMailComposeResult, Error>?

        init(presentation: Binding<PresentationMode>,
             result: Binding<Result<MFMailComposeResult, Error>?>) {
            _presentation = presentation
            _result = result
        }

        func mailComposeController(_ controller: MFMailComposeViewController,
                                   didFinishWith result: MFMailComposeResult,
                                   error: Error?) {
            defer {
                $presentation.wrappedValue.dismiss()
            }
            guard error == nil else {
                self.result = .failure(error!)
                return
            }
            self.result = .success(result)
        }
    }

    func makeCoordinator() -> Coordinator {
        return Coordinator(presentation: presentation,
                           result: $result)
    }

    func makeUIViewController(context: UIViewControllerRepresentableContext<MailView>) -> MFMailComposeViewController {
        let vc = MFMailComposeViewController()
        vc.setToRecipients(["d@saii.co.uk"])
        vc.setSubject("Cooking Units Converter Feedback 🤔")
        //vc.setMessageBody("<p>You're so awesome!</p>", isHTML: true)
        vc.mailComposeDelegate = context.coordinator
        return vc
    }

    func updateUIViewController(_ uiViewController: MFMailComposeViewController,
                                context: UIViewControllerRepresentableContext<MailView>) {

    }
}


struct Settings_Previews: PreviewProvider {
    static var previews: some View {
        Settings().environmentObject(ConverterModelView())
    }
}

extension UIApplication {
    static var appVersion: String? {
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
    }
}
