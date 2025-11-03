//

//  ViewController.swift
//  LoadAlbumData
//
//  Created by Mishra, Aviral on 06/10/25.
//

import UIKit
import SDWebImage

class ViewController: UIViewController {
    
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var searchBar: UISearchBar!
    
    var allPhotos: [Photo] = []
    var filteredPhotos: [Photo] = []
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Photo Albums"
        tableView.dataSource = self
        searchBar.delegate = self
        
        let nib = UINib(nibName: "PhotoTableViewCell", bundle: nil)
        
        tableView.register(nib, forCellReuseIdentifier: "PhotoCell")
        
        tableView.estimatedRowHeight = 100
        tableView.rowHeight = UITableView.automaticDimension
        
        if let cachedPhotos = CacheManager.shared.load(){
            self.allPhotos = cachedPhotos
            self.filteredPhotos = cachedPhotos
            self.tableView.reloadData()
        }
        
        fetchData()
    }
    
    func fetchData() {
        APIService.shared.fetchPhotos{ [weak self] result in
            DispatchQueue.main.async {
                switch result{
                case .success(let photos): self?.allPhotos = photos
                    self?.filteredPhotos = photos
                    self?.tableView.reloadData()
                    CacheManager.shared.save(photos: photos)
                case .failure(let error):
                    print("Error fetching data: \(error.localizedDescription)")
                }
            }
        }
        
        
    }
    
}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredPhotos.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PhotoCell", for: indexPath) as! PhotoTableViewCell
        
        let photo = filteredPhotos[indexPath.row]
        cell.titleLabel.text = photo.title
        
        if let url = URL(string: photo.thumbnailUrl){
            
            cell.thumbnailImageView.sd_setImage(with: url, placeholderImage: UIImage(systemName: "photo.circle.fill"))
        }
        return cell
    }
}

extension ViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
            filteredPhotos = allPhotos
        }else{
            filteredPhotos = allPhotos.filter{ $0.title.lowercased().contains(searchText.lowercased())}
        }
        tableView.reloadData()
    }
}

