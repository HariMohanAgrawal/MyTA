//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

struct ProfessionalMembershipStruct {
   var id: String!
    var heading: String!
    var date: String!
    var role: String!
    var p_association: String!
    var subject: String!
    var apst: String!
    var activity: String!
    var t_association_name: String!
    var t_association_subject: String!
    var t_association_activity: String!
    var status: String!
    var created_on: String!
}

class ProfessionalMembershipListTableViewCell: UITableViewCell {
    @IBOutlet weak var headingLbl: UILabel!
    @IBOutlet weak var dateLbl: UILabel!
}

class ProfessionalMembershipListViewController: UIViewController {
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var tblView: UITableView!
    var listArr : [ProfessionalMembershipStruct] = []

    override func viewDidLoad() {
        super.viewDidLoad()  
        
        tblView.tableFooterView = UIView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        self.getProfessionMembershipListAPI()
    }
    
    @IBAction func createCollegialMeetingsBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.createProfessionalMembershipViewController(), animated: true)
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func getProfessionMembershipListAPI() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.PROFESSIONAL_MEMBERSHIP_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(ProfessionalMembershipStruct.init(
                                                id: data["id"].stringValue,
                                                heading: data["heading"].stringValue,
                                                date: data["date"].stringValue,
                                                role: data["role"].stringValue,
                                                p_association: data["p_association"].stringValue,
                                                subject: data["subject"].stringValue,
                                                apst: data["apst"].stringValue,
                                                activity: data["activity"].stringValue,
                                                t_association_name: data["t_association_name"].stringValue,
                                                t_association_subject: data["t_association_subject"].stringValue,
                                                t_association_activity: data["t_association_activity"].stringValue,
                                                status: data["status"].stringValue,
                                                created_on: data["created_on"].stringValue))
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

extension ProfessionalMembershipListViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProfessionalMembershipListTableViewCell") as! ProfessionalMembershipListTableViewCell
        cell.headingLbl.text = self.listArr[indexPath.row].p_association
        cell.dateLbl.text = "Date - " + self.listArr[indexPath.row].date
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.professionalMembershipDetailsViewController()
        viewController.obj = self.listArr[indexPath.row]
        self.navigationController?.pushViewController(viewController, animated: true)
    }
     
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 95
    }   
}
