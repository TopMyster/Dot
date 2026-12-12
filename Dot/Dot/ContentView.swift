//
//  ContentView.swift
//  Dot
//
//  Created by Toope Oladunjoye on 6/3/26.
//

import SwiftUI
import SwiftData
import AppKit


struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Note.date) private var notes: [Note]
    @State private var listNotes: Bool = true
    @State private var title: String = "Untitled Note"
    @State private var content: String = ""
    @State private var copied: Bool = false
    
    var body: some View {
        VStack {
            
            if listNotes {
                
                Button("New Note", systemImage: "text.pad.header.badge.plus") {
                    withAnimation(.bouncy) {
                        listNotes.toggle()
                    }
                }
                .buttonStyle(.glass)
                .keyboardShortcut("n", modifiers: .command)
                
                if !notes.isEmpty {
                    List {
                        ForEach(notes) {note in
                            VStack(alignment: .leading) {
                                Text(note.date)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .padding(.bottom, 2)
                                HStack {
                                    Text(note.title)
                                        .font(.title)
                                    Spacer()
                                    Button {
                                        let pasteboard = NSPasteboard.general
                                        pasteboard.clearContents()
                                        pasteboard.setString(note.content, forType: .string)
                                        copied.toggle()
                                    } label: {
                                        Image(systemName: "document.on.document")
                                    }
                                    .help("Copy Text")
                                    .keyboardShortcut("c", modifiers: .command)
                                }
                                Divider()
                                Text(note.content)
                            }
                            .padding()
                        }
                        .onDelete {indexSet in
                            withAnimation {
                                for index in indexSet {
                                    context.delete(notes[index])
                                }
                                try? context.save()
                            }
                        }
                    }
                    .textSelection(.enabled)
                } else {
                    Text("No notes yet...")
                        .foregroundStyle(.secondary)
                        .padding()
                }
                
            } else {
                HStack {
                    Text(Date().formatted(date: .abbreviated, time: .shortened))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Button {
                        withAnimation {
                            listNotes.toggle()
                        }
                    } label: {
                        Image(systemName: "house")
                    }
                    .buttonStyle(.borderless)
                    Button("Save", systemImage: "bookmark") {
                        let newNote = Note(title: title, content: content)
                        context.insert(newNote)
                        try? context.save()
                        title = "Untitled Note"
                        content = ""
                        withAnimation {
                            listNotes.toggle()
                        }
                    }
                    .buttonStyle(.glass)
                    .keyboardShortcut("s", modifiers: .command)
                    .disabled(title.isEmpty || content.isEmpty ? true : false)
                }
                .padding(.horizontal, 15)
                
                VStack {
                    TextField("Title", text: $title)
                        .font(.title)
                        .textFieldStyle(.plain)
                    Divider()
                    ScrollView {
                        TextEditor(text: $content)
                            .font(.custom("default", size: 15))
                            .scrollContentBackground(.hidden) 
                    }
                }.padding()
            }
        }
        .padding()
        .frame(width: 450, height: 250)
        .sensoryFeedback(.alignment, trigger: copied)
    }
}

#Preview {
    ContentView()
}
