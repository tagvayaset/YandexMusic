//
//  PlayListDetailViewController.swift
//  YandexMusic
//
//  Created by Асет Тагвай on 29.11.2023.
//


import UIKit
import SnapKit
import AVFAudio

class PlayListDetailViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .black
    
        tableView.register(CustomCell.self, forCellReuseIdentifier: CustomCell.identifier)
        tableView.dataSource = self
        tableView.delegate = self
        
        setupUI()
    }

    static var playList : PlayList?
    
    var tableView : UITableView = {
       var tv = UITableView()
        tv.backgroundColor = .black
        return tv
    }()
    
    static var player: AVAudioPlayer?
    
    static var possition = 0
    
    var titleLabel : UILabel = {
        var l = UILabel()
        l.text = playList?.name
        l.font = .systemFont(ofSize: 30, weight: .heavy)
        l.textColor = .white
        return l
    }()
    

}
extension PlayListDetailViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: CustomCell.identifier, for: indexPath) as? CustomCell else {fatalError("TableView couldn't dequeue CustomCell in VC")}
        var song = PlayListDetailViewController.playList?.songs[indexPath.row]
        cell.configure(with: song?.imageName ?? "", and: (song?.artistName ?? "") + " - " + (song?.name ?? ""), detail: song?.albumName ?? "")
        tableView.separatorColor = .darkGray
        return cell

    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        PlayListDetailViewController.playList?.songs.count ?? 0
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        PlayListDetailViewController.possition = indexPath.row
        
        PlayListDetailViewController.configure()
    }
    static func configure(){
        let song = PlayListDetailViewController.playList!.songs[PlayListDetailViewController.possition]

        let url = Bundle.main.url(forResource: song.trackName, withExtension: "mp3")!

        do {
            PlayListDetailViewController.player = try AVAudioPlayer(contentsOf: url)

            guard let player = PlayListDetailViewController.player else { return }

            player.prepareToPlay()
            player.play()
            
        } catch let error as NSError {
            print(error.description)
        }
        
        PlayerViewController.albumCover.image = UIImage(named: song.imageName )
        PlayerViewController.name.text = song.artistName + " - " + song.name
        PlayerViewController.detail.text = song.albumName
        
        HomeViewController.name.text = song.artistName + " - " + song.name
        HomeViewController.detail.text = song.albumName
        
        if song.liked  {
            PlayerViewController.likeButton.setImage(UIImage(named: "11"), for: .normal)
            HomeViewController.liked.setImage(UIImage(named: "11"), for: .normal)
        }else{
            HomeViewController.liked.setImage(UIImage(named: "3"), for: .normal)
            PlayerViewController.likeButton.setImage(UIImage(named: "3"), for: .normal)
        }
        
        if player!.isPlaying{
            HomeViewController.pauseResumeButton.setImage(UIImage(named: "7"), for: .normal)
            HomeViewController.flag = true

            PlayerViewController.flag = true
            PlayerViewController.pauseResumeButton.setImage(UIImage(named: "7"), for: .normal)

        }else{
            HomeViewController.pauseResumeButton.setImage(UIImage(named: "9"), for: .normal)
            HomeViewController.flag = false

            PlayerViewController.flag = false
            PlayerViewController.pauseResumeButton.setImage(UIImage(named: "9"), for: .normal)
        }        
    }
   
    func setupUI(){
        setupView()
        setupConstraints()
    }
    func setupView(){
        view.addSubview(tableView)
        view.addSubview(titleLabel)
    }
    func setupConstraints(){
        tableView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalToSuperview()
        }
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().multipliedBy(0.2)
            
        }
    }

}
