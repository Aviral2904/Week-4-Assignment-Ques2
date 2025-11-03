//
//  APIService.swift
//  LoadAlbumData
//
//  Created by Mishra, Aviral on 09/10/25.
//

import Foundation

enum NetworkError: Error {
    case badURL
    case requestFailed
    case decodingFailed
    
}


class APIService{
    
    static let shared = APIService()
    private init() {}
    
    let urlString = "https://jsonplaceholder.typicode.com/photos"
    
    func fetchPhotos(completion: @escaping (Result<[Photo], NetworkError>) -> Void){
        
        guard let url = URL(string: urlString) else{
            
            completion(.failure(.badURL))
            return
        }
        
        URLSession.shared.dataTask(with: url){
            data, response, error in
            
            if let error = error{
                print("Detailed network error: \(error.localizedDescription)")
                completion(.failure(.requestFailed))
                return
                
            }
            
            guard let data = data else{
                completion(.failure(.requestFailed))
                return
            }
            do{
                let photos = try JSONDecoder().decode([Photo].self, from: data)
                completion(.success(photos))
            } catch {
                completion(.failure(.decodingFailed))
            }
        } .resume()
    }
}
