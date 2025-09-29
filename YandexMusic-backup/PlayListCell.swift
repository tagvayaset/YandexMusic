//
//  PlayListCell.swift
//  YandexMusic
//
//  Created by Асет Тагвай on 30.11.2023.
//

import UIKit

class PlayListCell: UITableViewCell {

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = .black
        setupUI()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    static var identifier = "PlayListIdentifier"
    
    var label : UILabel = {
        var l = UILabel()
        l.font = .systemFont(ofSize: 20, weight: .bold)
        l.textColor = .white
        l.textAlignment = .center
        return l
    }()
    
    var image : UIImageView = {
        var i = UIImageView()
        return i;
    }()
    
    func configure(with name: String, and imageName: String){
        label.text = name
        self.image.image = UIImage(named: imageName)
    }
}

extension PlayListCell{
    func setupUI(){
        setupView()
        setupConstraints()
    }
    func setupView(){
        contentView.addSubview(label)
        contentView.addSubview(image)
    }
    func setupConstraints(){
        label.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(image.snp.right).offset(20)
        }
        image.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.centerX.equalToSuperview().multipliedBy(0.3)
            make.size.equalTo(70)
        }
    }
}
