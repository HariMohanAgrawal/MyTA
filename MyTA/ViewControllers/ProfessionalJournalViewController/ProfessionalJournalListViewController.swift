//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

struct ProfessionJournalStruct {
    var id : String!
    var heading : String!
    var apst : String!
    var jounal_writing : String!
    var created_on : String!
}

class ProfessionalJournalTableViewCell: UITableViewCell {
    @IBOutlet weak var subjectLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
}

class ProfessionalJournalListViewController: UIViewController, closeProfessionalPlanInfoPopUpTransparent {
    func closeInfoPopUpView() {
        
    }
    
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var tblView: UITableView!
    var listArr : [ProfessionJournalStruct] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()  
        
        tblView.tableFooterView = UIView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        self.getProfessionalJournalListAPI()
    }
    
    @IBAction func createProfessionalJournalBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.createProfessionaJournalViewController(), animated: true)
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func infoBtnTap(_ sender: Any) {
        let vc = UIStoryboard.professionalJournalInfoViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false)
    }
    
    func getProfessionalJournalListAPI() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.PROFESSIONAL_JOURNAL_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(ProfessionJournalStruct.init(id: data["id"].stringValue, heading: data["heading"].stringValue, apst: data["apst"].stringValue, jounal_writing: data["jounal_writing"].stringValue, created_on: data["created_on"].stringValue))
                    }
                    self.tblView.reloadData()
                }
                else {
                    iToast.show(json["message"].stringValue)
//                    if json["status"].stringValue == "Subscription Expired" {
//                        self.navigationController?.pushViewController(UIStoryboard.subscriptionViewController(), animated: true)
//                    }
                }
            }, errorBlock: { (NSError) in
                iToast.show(kUnexpectedErrorAlertString)
                hideAllProgressOnView(self.view)
            })
        }
        else{
            iToast.show("Please Check internet connection")
        }
    }
}

extension ProfessionalJournalListViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProfessionalJournalTableViewCell") as! ProfessionalJournalTableViewCell
        cell.subjectLbl.text = self.listArr[indexPath.row].heading
        cell.dateLbl.text = self.listArr[indexPath.row].created_on
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.professionalJournalDetailsViewController()
        viewController.obj = self.listArr[indexPath.row]
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }
}
