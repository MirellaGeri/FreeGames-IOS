//
//  ViewController.swift
//  FreeGames
//
//  Created by Turno Mananas on 23/11/2026.
//

import UIKit

class ListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate,UICollectionViewDelegateFlowLayout, UISearchControllerDelegate,UISearchBarDelegate   {
    // MARK: - Outlets
    @IBOutlet weak var genreCollectionView: UICollectionView!
    @IBOutlet weak var tableView: UITableView!
    // MARK: - VARIABLES
    var gameList: [Game] = []
    var filteredGames: [Game] = []
    var genres: [String] = []
    var selectedGenre: String? = "All"
    var searchText :String = ""
    
    // MARK: - Genre Icons VARIABLE
    let genreIcons: [String: String] = [
        "MMORPG": "shield.fill",
        "Shooter": "scope",
        "Strategy": "brain.head.profile",
        "MOBA": "person.3.fill",
        "Racing": "car.fill",
        "Sports": "trophy.fill",
        "Fighting": "figure.boxing",
        "Social": "person.2.fill",
        "Survival": "flame.fill",
        "Sandbox": "cube.fill",
        "Open-World": "globe.americas.fill"
    ]
    // MARK: - cyclelife
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        self.navigationItem.title = "FreeGames"
        genreCollectionView.delegate = self
        genreCollectionView.dataSource = self
        tableView.delegate = self
        tableView.dataSource = self
        
        let searchController = UISearchController()
        searchController.searchBar.delegate = self
        self.navigationItem.searchController = searchController
        
        let alturaCollection: CGFloat = 44
        tableView.contentInset = UIEdgeInsets(top: alturaCollection, left: 0, bottom: 0, right: 0)
        // 2. Ajusta también la barrita lateral de scroll para que no choque arriba
        tableView.verticalScrollIndicatorInsets = tableView.contentInset
        
        Task{
            //Llamada al hilo secundario o tarea asycrona
            let apiList = await FreeToGameApi.getGameList()
            gameList = apiList
            genres = Array(Set(apiList.map{$0.genre})).sorted()
            filteredGames = apiList
            DispatchQueue.main.async {
                //Ya puedo tocar la vista
                self.tableView.reloadData()
                self.genreCollectionView.reloadData()
            }
        }
    }
    // MARK: - TABLE VIEW
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredGames.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Game Cell", for: indexPath) as! GameViewCell
        let game = filteredGames[indexPath.row]
        cell.configure(with: game)
        return cell
    }
    
    // MARK: - COLLECTION VIEW
    func collectionView(_ collectionView: UICollectionView,cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "GenreCollectionViewCell", for: indexPath) as! GenreCollectionViewCell
        let genre: String
        let icon: String
        if indexPath.item == 0 {
            genre = "All"
            icon = "gamecontroller.fill"
        } else {
            genre = genres[indexPath.item - 1]
            icon = genreIcons[genre] ?? "gamecontroller.fill"
        }
        let isSelected = selectedGenre == genre
        
        cell.configure(title: genre, icon: icon, selected: isSelected)
        return cell
    }
    func collectionView(_ collectionView: UICollectionView,numberOfItemsInSection section: Int) -> Int {
        return genres.count + 1
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.item == 0 {
            selectedGenre = "All"
        }else{
            selectedGenre = genres[indexPath.item - 1]
        }
        filterGames()
        genreCollectionView.reloadData()
    }
    func filterGames(){
        filteredGames = gameList.filter{ game in
            let matchesGenre = (selectedGenre == "All") || (game.genre == selectedGenre)
            let matchesSearch = searchText.isEmpty || game.title.localizedCaseInsensitiveContains(searchText)
            return matchesGenre && matchesSearch
        }
        tableView.reloadData()
    }
    // MARK: - SEARCH BAR
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        self.searchText = searchText
        filterGames()
    }
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        self.selectedGenre = "All"
        self.searchText = ""
        filterGames()
    }
    // MARK: - NAVIGATION
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        let detailViewController = segue.destination as! DetailViewController
        let indexPath = tableView.indexPathForSelectedRow!
        print("IndexPath:", indexPath.row)
        print("FilteredGames:", filteredGames.count)
        print("GameList:", gameList.count)
        let game = filteredGames[indexPath.row]
        detailViewController.game = game
        tableView.deselectRow(at: indexPath, animated: false)
    }
}

