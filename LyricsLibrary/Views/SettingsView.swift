//
//  SettingsView.swift
//  LyricsLibrary
//
//  Created on 29/01/2026.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage(AppKeys.fontScale) private var fontScale: Double = 1.0
    @AppStorage(AppKeys.keepAwake) private var keepAwake: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Font Size")
                                .font(.headline)
                            Spacer()
                            Text("\(Int(fontScale * 100))%")
                                .foregroundStyle(.secondary)
                                .monospacedDigit()
                        }
                        
                        Slider(value: $fontScale, in: 0.8...2.0, step: 0.1) {
                            Text("Font Scale")
                        } minimumValueLabel: {
                            Text("A")
                                .font(.caption)
                        } maximumValueLabel: {
                            Text("A")
                                .font(.title2)
                        }
                    }
                    
                    // Preview text
                    Text("The quick brown fox jumps over the lazy dog")
                        .font(.system(size: 16 * fontScale))
                        .lineSpacing(8 * fontScale)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } header: {
                    Text("Text Display")
                } footer: {
                    Text("Adjust the text size for comfortable reading. Changes apply immediately to all lyrics.")
                }
                
                Section {
                    Toggle(isOn: $keepAwake) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Keep Screen Awake")
                                .font(.headline)
                            Text("Prevents screen from dimming while viewing lyrics")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                } header: {
                    Text("Display Settings")
                } footer: {
                    Text("When enabled, your screen will stay on while viewing song lyrics. This setting only applies when a song is open.")
                }
                
                Section {
                    HStack {
                        Text("Total Songs")
                        Spacer()
                        Text("\(SongRepository.shared.loadSongs().count)")
                            .foregroundStyle(.secondary)
                    }
                    
                    Button("Reset to Defaults") {
                        fontScale = 1.0
                        keepAwake = false
                    }
                    .foregroundStyle(.red)
                } header: {
                    Text("About")
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
