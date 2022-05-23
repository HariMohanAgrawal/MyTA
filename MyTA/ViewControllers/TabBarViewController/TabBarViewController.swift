//
//  TabBarViewController.swift
//  MyMD
//
//  Created by ChawtechSolutions on 27/12/17.
//  Copyright © 2017 ChawtechSolutions. All rights reserved.
//

import UIKit

class TabBarViewController: UITabBarController,UITabBarControllerDelegate{
    @IBOutlet weak var myTabBar: UITabBar?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.delegate = self
        
//        let myTabBarItem1 = (self.myTabBar?.items?[0])! as UITabBarItem
//        myTabBarItem1.image = UIImage(named: "home")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem1.selectedImage = UIImage(named: "home")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        let myTabBarItem2 = (self.myTabBar?.items?[1])! as UITabBarItem
//        myTabBarItem2.image = UIImage(named: "search")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem2.selectedImage = UIImage(named: "search")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        let myTabBarItem3 = (self.myTabBar?.items?[2])! as UITabBarItem
//        myTabBarItem3.image = UIImage(named: "cart")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem3.selectedImage = UIImage(named: "cart")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        let myTabBarItem4 = (self.myTabBar?.items?[3])! as UITabBarItem
//        myTabBarItem4.image = UIImage(named: "likegray")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem4.selectedImage = UIImage(named: "likegray")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//
//        let myTabBarItem5 = (self.myTabBar?.items?[4])! as UITabBarItem
//        myTabBarItem5.image = UIImage(named: "more")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
//        myTabBarItem5.selectedImage = UIImage(named: "more")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
        self.tabBar.tintColor = default_ThemeColor
    }
    
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
//        return viewController != tabBarController.selectedViewController
        return true
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }   
}

//extension UITabBar {
//    override open func sizeThatFits(_ size: CGSize) -> CGSize {
//        super.sizeThatFits(size)
//        var sizeThatFits = super.sizeThatFits(size)
//        sizeThatFits.height = 280
//        return sizeThatFits
//    }
//}
