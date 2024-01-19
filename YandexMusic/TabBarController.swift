//
//  TabBarController.swift
//  YandexMusic
//
//  Created by Асет Тагвай on 22.11.2023.
//

import UIKit
import SnapKit

class TabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        
        self.tabBar.tintColor = .white
        self.tabBar.unselectedItemTintColor = .gray
        
        setTabBarAppeearance()
        
//        self.tabBar.backgroundColor = .darkGray
    }
    private func setupTabs(){
        let home = self.createNavBars(with: UIImage(named: "6"), and: HomeViewController())
        let mic = self.createNavBars(with: UIImage(named: "5"), and: PlayerViewController())
        let songs = self.createNavBars(with: UIImage(named: "3"), and: PlayListsViewController())
        self.setViewControllers([home, mic, songs], animated: true)
    }
    private func createNavBars(with image: UIImage?, and vc: UIViewController) -> UINavigationController
    {
        let nav = UINavigationController(rootViewController: vc)
        nav.tabBarItem.image = image
        return nav
    }
//    func changeViewController() {
//            selectedViewController = PlayerViewController()
//        }
    
    
    private func setTabBarAppeearance(){
        self.tabBar.itemWidth = 10.0
    }
}

