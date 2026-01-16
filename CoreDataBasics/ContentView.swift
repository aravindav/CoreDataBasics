//
//  ContentView.swift
//  CoreDataBasics
//
//  Created by Aravind on 15/01/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Note.createdAt, ascending: true)],
        animation: .default)
    
    private var notes: FetchedResults<Note>
    
    @State private var sortAscending = false
    
    @State private var newTitle = ""
    @State private var newContent = ""
    
    @State private var  noteToEdit:Note?
    @State private var editTitle = ""
    @State private var editContent = ""
    
   

    var body: some View {
        NavigationView {

            VStack{
                
                Text("welcome")

                List{
                    ForEach(notes) { note in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(note.title ?? "Untitled")
                                    .font(.headline)
                                Text(note.content ?? "")
                                    .font(.subheadline)
                                    .foregroundStyle(.gray)
                                Text(note.createdAt ?? Date(), style: .date)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Spacer()
                            
                            Button (action: {
                                startEditingNote(note)
                             
                            }){
                                Image(systemName: "pencil")
                                    .foregroundStyle(.blue)
                            }
                            .buttonStyle(.borderless)
                            
                            
                        }
                        .padding(.vertical , 4)
                        
                    }
                    .onDelete(perform: deleteNotes)
                }
                
                VStack {
                  
                    TextField("Title", text: $newTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    TextField("Content", text: $newContent)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    
                    Button(action: addNote) {
                        Text("Add Note")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundStyle(.white)
                            .cornerRadius(8)
                    }
                    .padding(.top, 5)
                }
                .padding()
                
            }
            
        }
        .navigationTitle("Note List")
        .sheet(item: $noteToEdit) { note in
    

                VStack{
                    Text("Edit Note")
                        .font(.title)
                        .padding(.top)
                    
                    TextField("Title", text: $editTitle)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    TextField("Content", text: $editContent)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    HStack {
                        Button("Cancel") {
                            noteToEdit = nil
                        }
                        .foregroundStyle(.red)
                        .padding()
                        
                        Spacer()
                        
                        Button("Save") {
                            saveEdit(note)
                            noteToEdit = nil
                        }
                        .padding()
                    }
                }
                .padding()
                
        }
    }
    
    
   
    private func addNote() {
        let newNote = Note(context: viewContext)
        newNote.title = newTitle
        newNote.content = newContent
        newNote.createdAt = Date()
        
        do {
            try viewContext.save()
            newTitle = ""
            newContent = ""
        }
        catch {
            print("Error occured")
        }
    }
    
    private func saveEdit(_ note: Note) {
        note.title = editTitle
        note.content = editContent
        
        do {
            try viewContext.save()
        }
        catch {
            print("Error saving the edit : \(error)")
        }
    }
    
    private func deleteNotes(offsets: IndexSet) {
        withAnimation {
            offsets.forEach { index in
                viewContext.delete(notes[index])
            }
            
            do {
                try viewContext.save()
            } catch {
                print("Failed to delete note: \(error)")
            }
            
        }
    }
    
    private func startEditingNote (_ note : Note){
        noteToEdit = note
        editTitle = note.title ?? ""
        editContent = note.content ?? ""
    }


}


#Preview {
    ContentView()
}


