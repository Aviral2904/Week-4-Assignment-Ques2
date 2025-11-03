//
//  CacheManager.swift
//  LoadAlbumData
//
//  Created by Mishra, Aviral on 09/10/25.
//

import Foundation

class CacheManager {
    static let shared = CacheManager()
    private let fileManager = FileManager.default
    private let cacheFileName = "photos.json"
    
    private var cacheURL: URL {
        let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDirectory.appendingPathComponent(cacheFileName)
    }
    
    func save(photos: [Photo]){
        do{
            let data = try JSONEncoder().encode(photos)
            try data.write(to: cacheURL)
        }catch{
            print("Failed to save photos to cache: \(error)")
        }
        
    }
    
    func load() -> [Photo]? {
        
        guard fileManager.fileExists(atPath: cacheURL.path) else{return nil}
        do{
            let data = try Data(contentsOf: cacheURL)
            let photos = try JSONDecoder().decode([Photo].self, from: data)
            return photos
        } catch {
            print("Failed to load photos from cache: \(error)")
            return nil
        }
    }
    
    
    
}
