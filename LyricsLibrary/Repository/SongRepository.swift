//
//  SongRepository.swift
//  LyricsLibrary
//
//  Created on 29/01/2026.
//

import Foundation

class SongRepository {
    static let shared = SongRepository()
    
    private init() {}
    
    /// Load all songs from the bundled songs.json file
    func loadSongs() -> [Song] {
        guard let url = Bundle.main.url(forResource: "songs", withExtension: "json") else {
            print("❌ Error: songs.json not found in bundle")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let songs = try decoder.decode([Song].self, from: data)
            print("✅ Successfully loaded \(songs.count) songs")
            return songs.sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
        } catch {
            print("❌ Error loading songs: \(error.localizedDescription)")
            return []
        }
    }
    
    /// Load lyrics for a specific song from the bundled Lyrics folder
    func loadLyrics(for song: Song) -> String {
        // Try to find the lyrics file in the Lyrics folder
        guard let url = Bundle.main.url(forResource: song.lyricsFile, withExtension: nil, subdirectory: "Lyrics") else {
            print("❌ Error: Lyrics file '\(song.lyricsFile)' not found in Lyrics folder")
            return "Lyrics not available.\n\nFile: \(song.lyricsFile) could not be found."
        }
        
        do {
            let lyrics = try String(contentsOf: url, encoding: .utf8)
            return lyrics
        } catch {
            print("❌ Error loading lyrics for '\(song.title)': \(error.localizedDescription)")
            return "Error loading lyrics.\n\n\(error.localizedDescription)"
        }
    }
}
