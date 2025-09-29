//
//  ViewController.swift
//  YandexMusic
//
//  Created by Асет Тагвай on 22.11.2023.
//

import UIKit
import SnapKit

final class HomeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setupUI()
    }
    var image: UIImageView = {
        let iv = UIImageView(image: UIImage.gifImageWithName("blob"))
        return iv
    }()
    
    var label : UILabel = {
        var l = UILabel()
        l.text = "Яндекс Музыка"
        l.font = UIFont(name: "DINCondensed-Bold", size: 40)
        l.textAlignment = .center
        l.textColor = .white
        return l
    }()

    var search : UIImageView = {
        var iv = UIImageView(image: UIImage(named: "10"))
        return iv
    }()
    
    var user : UIImageView = {
        var iv = UIImageView(image: UIImage(named: "8"))
        return iv
    }()
    var volnaIcon : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "9"), for: .normal)
        b.setTitle(" Моя волна", for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 40, weight: .bold)
        b.titleLabel?.textColor = .white
        b.addTarget(self, action: #selector(volnaTapped), for: .touchUpInside)
        return b
    }()
    static var flag = false;
    
    private lazy var playerView : UIView = {
        var view = UIView()
        view.isUserInteractionEnabled = true
        return view
    }()
    
    static var pauseResumeButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "9"), for: .normal)
        b.addTarget(self, action: #selector(pauseResumeTapped), for: .touchUpInside)
        return b
    }()
    static var liked : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "3"), for: .normal)
        b.addTarget(self, action: #selector(like), for: .touchUpInside)
        return b
    }()
    
    static var name : UILabel = {
        var l = UILabel()
        l.font = .systemFont(ofSize: 18, weight: .bold)
        l.text = "Lorem Ipsum Song"
        l.textColor = .white
        return l
    }()
    static var detail : UILabel = {
        var l = UILabel()
        l.font = .systemFont(ofSize: 17, weight: .light)
        l.text = "Lorem Ipsum Singer"
        l.textColor = .white
        return l
    }()
}
// MARK: HomeViewController

extension HomeViewController {
    
    
    @objc func volnaTapped(){
        PlayListDetailViewController.configure()
        
    }
    @objc func pauseResumeTapped(){
        
        if(!HomeViewController.flag){
            HomeViewController.pauseResumeButton.setImage(UIImage(named: "7"), for: .normal)
            HomeViewController.flag = true

            PlayerViewController.flag = true
            PlayerViewController.pauseResumeButton.setImage(UIImage(named: "7"), for: .normal)

            PlayListDetailViewController.player?.play()
        }else{
            HomeViewController.pauseResumeButton.setImage(UIImage(named: "9"), for: .normal)
            HomeViewController.flag = false

            PlayerViewController.flag = false
            PlayerViewController.pauseResumeButton.setImage(UIImage(named: "9"), for: .normal)

            PlayListDetailViewController.player?.pause()
        }
    }    
    @objc func like(){
        if PlayListDetailViewController.playList!.songs[PlayListDetailViewController.possition].liked {
            
            PlayerViewController.likeButton.setImage(UIImage(named: "3"), for: .normal)
            HomeViewController.liked.setImage(UIImage(named: "3"), for: .normal)
            
            var id = PlayListDetailViewController.playList!.songs[PlayListDetailViewController.possition].id
            
            for j in 0..<PlayListsViewController.playLists[1].songs.count{
                let song = PlayListsViewController.playLists[1].songs[j]
                if song.id == id {
                    PlayListsViewController.playLists[1].songs.remove(at: j)
                    break
                }
            }
            
            for j in 0..<PlayListsViewController.playLists[0].songs.count{
                var song = PlayListsViewController.playLists[0].songs[j]
                if song.id == id {
                    PlayListsViewController.playLists[0].songs[j].liked = false
                }
            }
            
        }else{
            PlayerViewController.likeButton.setImage(UIImage(named: "11"), for: .normal)
            HomeViewController.liked.setImage(UIImage(named: "11"), for: .normal)
            
            PlayListDetailViewController.playList?.songs[PlayListDetailViewController.possition].liked = true
            
            PlayListsViewController.playLists[1].songs.append(PlayListDetailViewController.playList!.songs[PlayListDetailViewController.possition])
            
            var id = PlayListDetailViewController.playList!.songs[PlayListDetailViewController.possition].id
            
            for j in 0..<PlayListsViewController.playLists[0].songs.count{
                var song = PlayListsViewController.playLists[0].songs[j]
                if song.id == id {
                    PlayListsViewController.playLists[0].songs[j].liked = true
                }
            }
        }
    }
    
    func setupUI(){
        setupView()
        setupConstraints()
    }
    func setupView(){
        view.addSubview(image)
        view.addSubview(label)
        view.addSubview(search)
        view.addSubview(user)
        view.addSubview(volnaIcon)
        view.addSubview(playerView)
        playerView.addSubview(HomeViewController.liked)
        playerView.addSubview(HomeViewController.pauseResumeButton)
        playerView.addSubview(HomeViewController.name)
        playerView.addSubview(HomeViewController.detail)
    }
    func setupConstraints(){
        image.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().multipliedBy(0.8)
            make.size.equalTo(400)
        }
        label.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalToSuperview().offset(60)
        }
        search.snp.makeConstraints { make in
            make.centerY.equalTo(label).multipliedBy(0.96)
            make.centerX.equalToSuperview().multipliedBy(1.8)
            make.size.equalTo(25)
        }
        user.snp.makeConstraints { make in
            make.centerY.equalTo(label).multipliedBy(0.96)
            make.centerX.equalToSuperview().multipliedBy(0.2)
            make.size.equalTo(25)
        }

        volnaIcon.snp.makeConstraints { make in
            make.center.equalTo(image)
            make.width.equalToSuperview()
            make.height.equalTo(40)
        }
        playerView.snp.makeConstraints { make in
            make.width.equalToSuperview()
            make.height.equalTo(60)
            make.bottom.equalToSuperview().inset(100)
            make.centerX.equalToSuperview()
        }
        HomeViewController.pauseResumeButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(1.8)
            make.size.equalTo(20)
        }
        HomeViewController.liked.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(0.2)
            make.size.equalTo(25)
        }
        HomeViewController.name.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(80)
            make.centerY.equalToSuperview().multipliedBy(0.8)
        }
        HomeViewController.detail.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(80)
            make.centerY.equalToSuperview().multipliedBy(1.4)
        }
    }
    
}

