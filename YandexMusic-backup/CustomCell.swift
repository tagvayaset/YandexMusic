//
//  CustomCell.swift
//  YandexMusic
//
//  Created by Асет Тагвай on 22.11.2023.
//

import UIKit

class CustomCell: UITableViewCell {

    static let identifier = "Cell"
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = .black
        setupUI()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    var poster : UIImageView = {
        var iv = UIImageView()
        iv.layer.cornerRadius = 4
        iv.contentMode = .scaleToFill
        return iv
    }()

    var name : UILabel = {
        var l = UILabel()
        l.font = .systemFont(ofSize: 18, weight: .bold)
        l.textColor = .white
        return l
    }()
    
    var detail : UILabel = {
        var l = UILabel()
        l.font = .systemFont(ofSize: 17, weight: .light)
        l.textColor = .white
        return l
    }()
    
    func configure(with imageName: String, and name: String, detail : String){
        poster.image = UIImage(named: imageName)
        self.name.text = name
        self.detail.text = detail
    }
}

extension CustomCell {
    func setupUI(){
        setupView()
        setupConstraints()
        poster.translatesAutoresizingMaskIntoConstraints = false
        name.translatesAutoresizingMaskIntoConstraints = false
        detail.translatesAutoresizingMaskIntoConstraints = false
    }
    func setupView(){
        contentView.addSubview(poster)
        contentView.addSubview(name)
        contentView.addSubview(detail)
        
    }
    func setupConstraints(){
        poster.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalToSuperview().offset(10)
            make.size.equalTo(60)
        }
        name.snp.makeConstraints { make in
            make.centerY.equalToSuperview().multipliedBy(0.5)
            make.left.equalTo(poster.snp.right).offset(30)
        }
        detail.snp.makeConstraints { make in
            make.top.equalTo(name).offset(25)
            make.left.equalTo(name)
        }
    }
}
