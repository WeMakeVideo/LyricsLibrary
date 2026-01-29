//
//  Song.swift
//  LyricsLibrary
//
//  Created on 29/01/2026.
//

import Foundation

struct Song: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    let lyricsFile: String
    let album: String?
    let artist: String?
    
    init(id: String, title: String, lyricsFile: String, album: String? = nil, artist: String? = nil) {
        self.id = id
        self.title = title
        self.lyricsFile = lyricsFile
        self.album = album
        self.artist = artist
    }
}
