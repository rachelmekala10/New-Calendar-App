import Foundation

extension FileManager {
    /// URL of the app's Documents directory
    static var documentsDirectory: URL {
        return FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    }
    
    /// Reads the contents of a document as Data.
    /// - Parameter docName: The name of the document to read.
    /// - Throws: An error if the file cannot be read.
    /// - Returns: The Data contents of the document.
    func readDocument(docName: String) throws -> Data {
        let fileURL = FileManager.documentsDirectory.appendingPathComponent(docName)
        return try Data(contentsOf: fileURL)
    }
    
    /// Saves a String to a document file atomically, creating parent directories if needed.
    /// - Parameters:
    ///   - contents: The String contents to save.
    ///   - docName: The name of the document file.
    /// - Throws: An error if the file cannot be written.
    func saveDocument(contents: String, docName: String) throws {
        let fileURL = FileManager.documentsDirectory.appendingPathComponent(docName)
        let directoryURL = fileURL.deletingLastPathComponent()
        
        if !fileExists(atPath: directoryURL.path) {
            try createDirectory(at: directoryURL, withIntermediateDirectories: true, attributes: nil)
        }
        
        let data = Data(contents.utf8)
        try data.write(to: fileURL, options: .atomic)
    }
}
