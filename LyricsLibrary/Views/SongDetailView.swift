//
//  SongDetailView.swift
//  LyricsLibrary
//
//  Created on 29/01/2026.
//

import SwiftUI
import UIKit

struct SongDetailView: View {
    let song: Song
    
    @State private var lyrics: String = ""
    @AppStorage(AppKeys.fontScale) private var fontScale: Double = 1.0
    @AppStorage(AppKeys.keepAwake) private var keepAwake: Bool = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Song header
                VStack(alignment: .leading, spacing: 8) {
                    Text(song.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    if let artist = song.artist {
                        Text(artist)
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }
                    
                    if let album = song.album {
                        Text(album)
                            .font(.subheadline)
                            .foregroundStyle(.tertiary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 10)
                
                Divider()
                
                // Lyrics text
                Text(lyrics)
                    .font(.system(size: 16 * fontScale))
                    .lineSpacing(8 * fontScale)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .textSelection(.enabled)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            lyrics = SongRepository.shared.loadLyrics(for: song)
            applyKeepAwakeSetting()
        }
        .onDisappear {
            // Always disable keep awake when leaving the view
            UIApplication.shared.isIdleTimerDisabled = false
        }
        .onChange(of: keepAwake) { _, newValue in
            applyKeepAwakeSetting()
        }
    }
    
    private func applyKeepAwakeSetting() {
        UIApplication.shared.isIdleTimerDisabled = keepAwake
    }
}

#Preview {
    NavigationStack {
        SongDetailView(song: Song(
            id: "1",
            title: "Amazing Grace",
            lyricsFile: "amazing_grace.txt",
            album: "Hymns Collection",
            artist: "Traditional"
        ))
    }
}
