//
//  LibraryView.swift
//  LyricsLibrary
//
//  Created on 29/01/2026.
//

import SwiftUI

struct LibraryView: View {
    @State private var songs: [Song] = []
    @State private var searchText = ""
    
    var filteredSongs: [Song] {
        if searchText.isEmpty {
            return songs
        } else {
            return songs.filter { song in
                song.title.localizedCaseInsensitiveContains(searchText) ||
                song.artist?.localizedCaseInsensitiveContains(searchText) == true ||
                song.album?.localizedCaseInsensitiveContains(searchText) == true
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            List(filteredSongs) { song in
                NavigationLink(destination: SongDetailView(song: song)) {
                    SongRowView(song: song)
                }
            }
            .navigationTitle("Lyrics Library")
            .searchable(text: $searchText, prompt: "Search songs")
            .onAppear {
                if songs.isEmpty {
                    songs = SongRepository.shared.loadSongs()
                }
            }
            .overlay {
                if songs.isEmpty {
                    ContentUnavailableView(
                        "No Songs Available",
                        systemImage: "music.note.list",
                        description: Text("Add songs.json to your project")
                    )
                } else if filteredSongs.isEmpty {
                    ContentUnavailableView.search
                }
            }
        }
    }
}

struct SongRowView: View {
    let song: Song
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(song.title)
                .font(.headline)
            
            if let artist = song.artist {
                Text(artist)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            if let album = song.album {
                Text(album)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    LibraryView()
}
