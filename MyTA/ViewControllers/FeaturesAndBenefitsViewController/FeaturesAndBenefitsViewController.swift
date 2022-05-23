//
//  FeaturesAndBenefitsViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class FeaturedAndBenefitsTableViewCell : UITableViewCell {
    @IBOutlet weak var imgView : UIImageView!
    @IBOutlet weak var nameLbl : UILabel!

}

class FeaturesAndBenefitsViewController: UIViewController {
    @IBOutlet weak var tblView : UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()  
    }  
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}

extension FeaturesAndBenefitsViewController : UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
      
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tblView.dequeueReusableCell(withIdentifier: "FeaturedAndBenefitsTableViewCell") as!  FeaturedAndBenefitsTableViewCell
        if indexPath.row == 0 {
            cell.imgView.image = UIImage(named: "Group 10")
            cell.nameLbl.text = "eSolution"
        }
        else if indexPath.row == 1 {
            cell.imgView.image = UIImage(named: "Group 11")
   cell.nameLbl.text = "One stop shop"
        }
        else if indexPath.row == 2 {
            cell.imgView.image = UIImage(named: "Group 9")
    cell.nameLbl.text = "Immediate access to APST"
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return (self.view.frame.size.height - 140) / 3
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            let viewController = UIStoryboard.featuresAndBenefitsDetailsViewController()
            viewController.titleStr = "eSolution"
            viewController.imageNameStr = "Group 10"
            self.navigationController?.pushViewController(viewController, animated: true)
        }
        else if indexPath.row == 1 {
            let viewController = UIStoryboard.featuresAndBenefitsDetailsViewController()
            viewController.titleStr = "One stop shop"
            viewController.imageNameStr = "Group 11"
            self.navigationController?.pushViewController(viewController, animated: true)
        }
        else if indexPath.row == 2 {
            let viewController = UIStoryboard.featuresAndBenefitsDetailsViewController()
            viewController.titleStr = "Immediate access to APST"
            viewController.imageNameStr = ""
            self.navigationController?.pushViewController(viewController, animated: true)
        }
        
        
    }
}
