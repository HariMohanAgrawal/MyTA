//
//  LessonPlanViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit
import CoreMedia

struct ProfessionEngagementStruct {
    var id : String!
    var title : String!
    var date : String!
    var start_time : String!
    var end_time : String!
    var summary : String!
    var user_id : String!
    var created_on : String!
    var add_apst : String!
    var jurisdiction : String!
    var professional_activity : String!
}
 
class ProfessionalDevelopmentTableViewCell: UITableViewCell {
    @IBOutlet weak var professionalTitleLbl: UILabel!
    @IBOutlet weak var stateLbl: UILabel!
    @IBOutlet weak var dateTimeLbl: UILabel!
}

class ProfessionalDevelopmentListViewController: UIViewController, closeProfessionalDevelopmentInfoPopUpTransparent {
    func closePopUpView() {
        
    }
    
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var emptyLbl: UILabel!
    @IBOutlet weak var bottomUIView: UIView!
    @IBOutlet weak var bottomHourCountLbl: UILabel!
    var listArr : [ProfessionEngagementStruct] = []

    override func viewDidLoad() {
        super.viewDidLoad()  
        
        emptyLbl.isHidden = true
        tblView.tableFooterView = UIView() 
        tblView.reloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        
        self.bottomUIView.isHidden = true
        self.getProfessionalDevelopmentListAPI()
    }
    
    func getProfessionalDevelopmentListAPI() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.PROFESSIONAL_DEVELOPMENT_LIST_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.listArr.removeAll()
                    for i in 0..<json["data"].count {
                        let data = json["data"][i]
                        self.listArr.append(ProfessionEngagementStruct.init(id: data["id"].stringValue, title: data["title"].stringValue, date: data["date"].stringValue, start_time: data["start_time"].stringValue, end_time: data["end_time"].stringValue, summary: data["summary"].stringValue, user_id: data["user_id"].stringValue, created_on: data["created_on"].stringValue, add_apst: data["add_apst"].stringValue, jurisdiction: data["jurisdiction"].stringValue, professional_activity: data["professional_activity"].stringValue))
                    }
                    
                    if self.listArr.count > 0 {
                        self.emptyLbl.isHidden = true
                        self.bottomUIView.isHidden = false
                        self.bottomHourCountLbl.text = json["total_hours"].stringValue  
                    }
                    else {
                        self.emptyLbl.isHidden = false
                        self.bottomUIView.isHidden = true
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
    
    @IBAction func createProfessionalDevelopmentBtnTap(_ sender: Any) {
        self.navigationController?.pushViewController(UIStoryboard.createProfessionalDevelopmentListViewController(), animated: true)
    }
    
    @IBAction func backBtnTap(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func infoBtnTap(_ sender: Any) {
        let vc = UIStoryboard.professionalDevelopmentInfoPopUpViewController()
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.present(vc, animated: false)
    }
}

extension ProfessionalDevelopmentListViewController : UITableViewDataSource , UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.listArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ProfessionalDevelopmentTableViewCell") as! ProfessionalDevelopmentTableViewCell
        cell.professionalTitleLbl.text = self.listArr[indexPath.row].title
        cell.dateTimeLbl.text = "\(self.listArr[indexPath.row].date ?? "")        |        \(self.listArr[indexPath.row].start_time ?? "")"
        cell.stateLbl.text = self.listArr[indexPath.row].jurisdiction
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = UIStoryboard.professionalDevelopmentDetailsViewController()
        viewController.obj = self.listArr[indexPath.row]
        self.navigationController?.pushViewController(viewController, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 115
    }
}
