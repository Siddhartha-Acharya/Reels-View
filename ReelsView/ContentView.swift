//
//  ContentView.swift
//  ReelsView
//
//  Created by Siddhartha Acharya on 10/09/24.
//

import SwiftUI
import AVKit

struct ReelsView: View {
    @State var currentReels = ""
    @State private var appData: AppData?
    
    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            
            TabView {
                if let sessions = appData?.sessions {
                    ForEach(sessions) { session in
                        VideoPlayerView(videoURL: session.video ?? "")
                            .frame(width: size.width)
                            .rotationEffect(.init(degrees: -90))
                            .ignoresSafeArea(.all, edges: .top)
                    }
                }
            }
            .rotationEffect(.init(degrees: 90))
            .frame(width: size.height)
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(width: size.width)
            
            .onAppear {
                loadLocalAppData()
            }
        }
        .ignoresSafeArea(.all, edges: .top)
        .background(Color.black.ignoresSafeArea())
    }
    
    
    func loadLocalAppData() {
       
        let mockJSON = """
        {
            "Sessions": [
                {
                    "Id": "1",
                    "Name": "Sample Video 1",
                    "Video": "https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4"
                },
                {
                    "Id": "2",
                    "Name": "Sample Video 2",
                    "Video": "https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4"
                }
            ],
            "Categories": []
        }
        """
        
        if let data = mockJSON.data(using: .utf8) {
            do {
                let appData = try JSONDecoder().decode(AppData.self, from: data)
                self.appData = appData
            } catch {
                print("Failed to decode local JSON: \(error.localizedDescription)")
            }
        }
    }
}

struct CustomPlayer: UIViewControllerRepresentable {
    var player: AVPlayer
    
    func makeUIViewController(context: Context) -> some UIViewController {
        let controller = AVPlayerViewController()
        controller.player = player
        controller.showsPlaybackControls = false
        controller.videoGravity = .resizeAspectFill
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {}
}

struct VideoPlayerView: View {
    let videoURL: String
    @State private var player: AVPlayer?
    
    var body: some View {
        ZStack {
            if let url = URL(string: videoURL) {
                CustomPlayer(player: AVPlayer(url: url))
            }
        }
    }
}

struct AppData: Codable {
    var sessions: [Session]?
    var categories: [CategoryShortModel]?
    
    enum CodingKeys: String, CodingKey {
        case sessions = "Sessions"
        case categories = "Categories"
    }
}

struct Session: Codable, Identifiable {
    var id: String?
    var name: String?
    var sessionType: String?
    var image: String?
    var duration: Int?
    var video: String?
    var videoScreenMode: String?
    var type: String?
    var isFree: String?
    var isNew: String?
    var description: String?
    var tags: String?
    var category: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "Id"
        case name = "Name"
        case sessionType = "SessionType"
        case image = "Image"
        case duration = "Duration"
        case video = "Video"
        case videoScreenMode = "VideoScreenMode"
        case type = "Type"
        case isFree = "Is_Free"
        case isNew = "Is_New"
        case description = "Description"
        case tags = "Tags"
        case category = "Category"
    }
}

struct CategoryShortModel: Codable {
    let name: String
    let id: String
    let type: String
    let description: String
    
    enum CodingKeys: String, CodingKey {
        case name = "Name"
        case id = "Id"
        case type = "Type"
        case description = "Description"
    }
}
