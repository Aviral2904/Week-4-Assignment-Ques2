//
//  Photo.swift
//  LoadAlbumData
//
//  Created by Mishra, Aviral on 09/10/25.
//


import Foundation

struct Photo: Codable {
    let albumId: Int
    let id: Int
    let title: String
    let url: String
    let thumbnailUrl: String
}
