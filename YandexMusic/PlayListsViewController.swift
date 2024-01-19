import UIKit
import SnapKit
import AVFoundation
 
class PlayListsViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setupUI()
        
        tableView.dataSource = self
        tableView.delegate = self
        
        tableViewPlayLists.dataSource = self
        tableViewPlayLists.delegate = self
        
        navigationController?.navigationBar.tintColor = .gray
    }
    static var playListPossition = 0
    
    static var playLists: [PlayList] = [
        PlayList(cover: "cover2", name: "All", songs: [Song(name:  "Mockingbird", albumName: "Curtain Call: The Hits", artistName:                                                 "Eminem", imageName: "cover1", trackName: "Eminem - Mockingbird",  liked: false, id : 0),
                                                       Song(name:  "Lose Yourself", albumName: "Curtain Call: The Hits", artistName: "Eminem", imageName: "cover1", trackName: "Eminem - Lose Yourself", liked: false, id : 1),
                                                       Song(name:  "Beautiful", albumName: "Relapse", artistName: "Eminem", imageName: "cover4", trackName: "Eminem - Beautiful", liked: false, id:2),
                                                       Song(name:  "Superman", albumName: "The Eminem Show", artistName: "Eminem",                                           imageName: "cover2", trackName: "Eminem - Superman", liked: true, id : 3),
                                                       Song(name:  "", albumName: "Live Session", artistName: "Ciggarettes After Shmex", imageName: "cover5", trackName: "Ciggarrets after Shmex", liked: true, id : 4)
                                              ]),
        PlayList(cover: "19", name: "Favourite", songs: [Song(name:  "Superman", albumName: "The Eminem Show", artistName: "Eminem",                                           imageName: "cover2", trackName: "Eminem - Superman", liked: true, id : 3),
                                                         Song(name:  "", albumName: "Live Session", artistName: "Ciggarettes After Shmex", imageName: "cover5", trackName: "Ciggarrets after Shmex", liked: true, id : 4)]),
        ]
    private let tableViewPlayLists: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(PlayListCell.self, forCellReuseIdentifier: PlayListCell.identifier)
        tableView.backgroundColor = .black
        tableView.layer.borderWidth = 0.1
        tableView.separatorColor = .gray
        
        return tableView
    }()
    
    private lazy var tableView: UITableView = {
        let tv = UITableView()
        tv.register(CustomCell.self, forCellReuseIdentifier: CustomCell.identifier)
        
        return tv;
    }()
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100.0
    }
    var titleLabel : UILabel = {
        var l = UILabel()
        l.text = "Play Lists"
        l.font = .systemFont(ofSize: 30, weight: .heavy)
        l.textColor = .white
        return l
    }()    
}

extension PlayListsViewController: UITableViewDelegate, UITableViewDataSource  {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return PlayListsViewController.playLists.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: PlayListCell.identifier, for: indexPath) as? PlayListCell else {fatalError("TableView couldn't dequeue CustomCell in VC")}
        
        var playList = PlayListsViewController.playLists[indexPath.row]
        cell.configure(with: playList.name, and: playList.cover)
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        PlayListsViewController.playListPossition = indexPath.row
        PlayListDetailViewController.possition = 0
        
        let selectedPlayList = PlayListsViewController.playLists[indexPath.row]
        tableView.deselectRow(at: indexPath, animated: true)
        
        PlayListDetailViewController.playList = selectedPlayList
        let detailViewController = PlayListDetailViewController()
        
        navigationController?.pushViewController(detailViewController, animated: true)
    }
   
    func setupUI(){
        setupView()
        setupConstraints()
    }
    func setupView(){
        view.addSubview(tableViewPlayLists)
        view.addSubview(titleLabel)
    }
    func setupConstraints(){
        tableViewPlayLists.snp.makeConstraints { make in
            make.size.equalToSuperview()
             make.center.equalToSuperview()
        }
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().multipliedBy(0.2)
        }
    }
}

struct Song{
    let name: String
    let albumName: String
    let artistName: String
    let imageName: String
    let trackName: String
    var liked : Bool
    var id : Int
}

struct PlayList{
    var cover: String
    var name: String
    var songs: [Song]
}
