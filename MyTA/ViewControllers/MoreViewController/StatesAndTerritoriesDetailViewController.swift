//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
 
class StatesAndTerritoriesDetailViewController: UIViewController {
    @IBOutlet weak var desc1Lbl: UILabel!
    @IBOutlet weak var desc2Lbl: UILabel!
    @IBOutlet weak var desc3Lbl: UILabel!
    var stateAndTerritorObj : StatesAndTerritorStruct!
    
    override func viewDidLoad() {
        super.viewDidLoad()
      
        desc1Lbl.text = stateAndTerritorObj.desc1
        desc2Lbl.text = stateAndTerritorObj.desc2
        desc3Lbl.text = stateAndTerritorObj.desc3  
    }
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}
