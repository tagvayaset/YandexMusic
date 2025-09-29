import UIKit
import SnapKit
import AVFoundation

class PlayerViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .black
        Timer.scheduledTimer(timeInterval: 0.1, target: self, selector: #selector(updateSlider), userInfo: nil, repeats: true)
        setupUI()
    }
    static var albumCover : UIImageView = {
        var image = UIImageView()
        image.layer.cornerRadius = 10
        image.backgroundColor = .darkGray
        image.clipsToBounds = true
        return image
    }()
    static var name : UILabel = {
        var l = UILabel()
        l.font = .systemFont(ofSize: 26, weight: .bold)
        l.text = "Lorem Ipsum Song"
        l.textColor = .white
        return l
    }()
    static var detail : UILabel = {
        var l = UILabel()
        l.font = .systemFont(ofSize: 20, weight: .light)
        l.text = "Lorem Ipsum Singer"
        l.textColor = .white
        return l
    }()
    var controller : UIView = {
        var view = UIView()
        return view
    }()

    static var pauseResumeButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "9"), for: .normal)
        b.addTarget(self, action: #selector(pauseResumeTapped), for: .touchUpInside)
        return b
    }()
    var forwardButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "2"), for: .normal)
        b.addTarget(self, action: #selector(nextSong), for: .touchUpInside)
        return b
    }()
    var backwardButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "1"), for: .normal)
        b.addTarget(self, action: #selector(prevSong), for: .touchUpInside)
        return b
    }()
    static var likeButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "3"), for: .normal)
        b.addTarget(self, action: #selector(likeTapped), for: .touchUpInside)
        return b
    }()
    static var notLikeButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "16"), for: .normal)
        return b
    }()
    
    static var flag = false
 
    var slider : UISlider = {
        var s = UISlider()
        s.addTarget(self, action: #selector(sliderChanged), for: .valueChanged)
        return s
    }()
    var extraControler : UIView = {
        var view = UIView()
        
        return view
    }()
    var repeatButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "12"), for: .normal)
        b.addTarget(self, action: #selector(repeatButtonTapped), for: .touchUpInside)
        return b
    }()
    
    var textButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "14"), for: .normal)
        b.addTarget(self, action: #selector(textButtonTapped), for: .touchUpInside)
        return b
    }()
    
    var timerButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "15"), for: .normal)
        return b
    }()
    
    var shuffleButton : UIButton = {
        var b = UIButton()
        b.setImage(UIImage(named: "13"), for: .normal)
        b.addTarget(self, action: #selector(shuffleButtonTapped), for: .touchUpInside)
        return b
    }()
    var shuffleTrue = false
    var repeatTrue = false
    
    static var remain = "00:00"
    static var whole = "00:00"
    var timeLabel : UILabel = {
        var l = UILabel()
        l.text = "\(PlayerViewController.remain)/\(PlayerViewController.whole)"
        l.textColor = .white
        return l
    }()
    
}

extension PlayerViewController {
    @objc func textButtonTapped(){
        
        let avPlayer = AVPlayer(url: Bundle.main.url(forResource: "video", withExtension: "mp4")!)
        let avPlayerLayer = AVPlayerLayer(player: avPlayer)
        avPlayerLayer.frame = view.bounds
        avPlayerLayer.opacity = 0.7
        view.layer.addSublayer(avPlayerLayer)
        avPlayer.play()
    }
    
    @objc func shuffleButtonTapped(){
        
        if shuffleTrue {
            shuffleTrue = false
            shuffleButton.setImage(UIImage(named: "13"), for: .normal)
        }else {
            shuffleTrue = true
            shuffleButton.setImage(UIImage(named: "17"), for: .normal)
        }
    }
    
    @objc func repeatButtonTapped(){
        if repeatTrue {
            repeatTrue = false
            repeatButton.setImage(UIImage(named: "12"), for: .normal)
        }else {
            repeatTrue = true
            repeatButton.setImage(UIImage(named: "18"), for: .normal)
        }
    }
    
    @objc func likeTapped(){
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
    
    @objc func nextSong(){
        
        if repeatTrue {
            
        } else if shuffleTrue{
            PlayListDetailViewController.possition = Array(0..<PlayListsViewController.playLists[PlayListsViewController.playListPossition].songs.count).randomElement() ?? 0
        }
        else {
            PlayListDetailViewController.possition += 1
            if PlayListsViewController.playLists[PlayListsViewController.playListPossition].songs.count ==
                PlayListDetailViewController.possition {
                PlayListDetailViewController.possition = 0;
            }
        }
        
        PlayListDetailViewController.configure()
    }
    @objc func prevSong(){
        
        if repeatTrue {
            
        } else if shuffleTrue{
            
            PlayListDetailViewController.possition = Array(0..<PlayListsViewController.playLists[PlayListsViewController.playListPossition].songs.count).randomElement()!
        }
        else {
            PlayListDetailViewController.possition -= 1
            if PlayListDetailViewController.possition == -1 {
                PlayListDetailViewController.possition = PlayListsViewController.playLists[PlayListsViewController.playListPossition].songs.count - 1;
            }
        }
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
    @objc func updateSlider(){
        
        slider.maximumValue = Float((PlayListDetailViewController.player?.duration  ?? 0) / 500)
        slider.value = Float(PlayListDetailViewController.player?.currentTime ?? 0) / 500
        
        var h1 = Int((PlayListDetailViewController.player?.duration  ?? 0 )) / 3600
        var h2 = Int((PlayListDetailViewController.player?.currentTime  ?? 0 )) / 3600
        
        var m1 = Int((PlayListDetailViewController.player?.duration  ?? 0 )) / 60 % 60
        var m2 = Int((PlayListDetailViewController.player?.currentTime  ?? 0 )) / 60 % 60
        
        var s1 = Int((PlayListDetailViewController.player?.duration  ?? 0 )) % 60
        var s2 = Int((PlayListDetailViewController.player?.currentTime  ?? 0 )) % 60
        
        PlayerViewController.whole = String(format: "%02i:%02i", m1, s1)
        PlayerViewController.remain = String(format: "%02i:%02i", m2, s2)
        
        timeLabel.text = "\(PlayerViewController.remain)/\(PlayerViewController.whole)"
    }
    @objc func sliderChanged(){
        PlayListDetailViewController.player?.stop()
        PlayListDetailViewController.player?.currentTime = TimeInterval(slider.value * 500)

        PlayListDetailViewController.player?.prepareToPlay()
        PlayListDetailViewController.player?.play()
    }
    
    func setupUI(){
        setupView()
        setupConstraints()
    }
    func setupView(){
        view.addSubview(PlayerViewController.albumCover)
        view.addSubview(PlayerViewController.name)
        view.addSubview(PlayerViewController.detail)
        view.addSubview(controller)
        controller.addSubview(PlayerViewController.pauseResumeButton)
        controller.addSubview(forwardButton)
        controller.addSubview(backwardButton)
        controller.addSubview(PlayerViewController.notLikeButton)
        controller.addSubview(PlayerViewController.likeButton)
        view.addSubview(slider)
        view.addSubview(extraControler)
        extraControler.addSubview(repeatButton)
        extraControler.addSubview(textButton)
        extraControler.addSubview(timerButton)
        extraControler.addSubview(shuffleButton)
        view.addSubview(timeLabel)
    }
    func setupConstraints(){
        PlayerViewController.albumCover.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().multipliedBy(0.7)
            
            make.width.equalToSuperview().multipliedBy(0.8)
            make.height.equalTo(PlayerViewController.albumCover.snp.width)
        }
        PlayerViewController.name.snp.makeConstraints { make in
            make.left.equalTo(PlayerViewController.albumCover)
            make.top.equalTo(PlayerViewController.albumCover.snp.bottom).multipliedBy(1.05)
        }
        PlayerViewController.detail.snp.makeConstraints { make in
            make.left.equalTo(PlayerViewController.albumCover)
            make.top.equalTo(PlayerViewController.albumCover.snp.bottom).multipliedBy(1.11)
        }
        controller.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().multipliedBy(1.5)
            make.height.equalTo(100)
            make.width.equalToSuperview()
        }
        PlayerViewController.pauseResumeButton.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(100)
        }
        backwardButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(0.6)
            make.size.equalTo(60)
        }
        forwardButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(1.4)
            make.size.equalTo(60)
        }
        PlayerViewController.likeButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(1.75)
            make.size.equalTo(30)
        }
        PlayerViewController.notLikeButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(0.25)
            make.size.equalTo(30)
        }
        
        slider.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.width.equalToSuperview().multipliedBy(0.8)
            make.bottom.equalTo(controller.snp.top).multipliedBy(0.98)
        }
        extraControler.snp.makeConstraints { make in
            make.height.equalTo(60)
            make.width.equalToSuperview()
            make.top.equalTo(controller.snp.bottom)
            make.centerX.equalToSuperview()
        }
        repeatButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(0.3)
            make.size.equalTo(25)
        }
        textButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(0.75)
            make.size.equalTo(25)
        }
        timerButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(1.25)
            make.size.equalTo(25)
        }
        shuffleButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(1.7)
            make.size.equalTo(25)
        }
        timeLabel.snp.makeConstraints { make in
            make.right.equalTo(PlayerViewController.likeButton.snp.right)
            make.top.equalTo(slider.snp.bottom).offset(10)
        }
    }
}
