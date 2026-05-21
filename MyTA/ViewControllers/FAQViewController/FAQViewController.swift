//
//  FAQViewController.swift
//  Tactical Taylor
//
//  Created by admin on 19/11/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

struct FAQStruct {
    var createdOn : String = ""
    var question : String = ""
    var answer : String = ""
    var openBool : Bool = false
}

class FAQTableViewCell : UITableViewCell {
    @IBOutlet weak var titleLbl : UILabel!
}

class FAQViewController: UIViewController {
    @IBOutlet weak var tblView : UITableView!
    var faqList:[FAQStruct] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tblView.estimatedRowHeight = 44
        tblView.tableFooterView = UIView()
        self.getFAQApi()
    }
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func getFAQApi() {
        if Reachability.isConnectedToNetwork() {
            showProgressOnView(self.view)
            ServerClass.sharedInstance.getRequestWithUrlParameters([:], path: BASE_URL + PROJECT_URL.FAQ_API, successBlock: { (json) in
                print(json)
                hideAllProgressOnView(self.view)
                let success = json["success"].stringValue
                if success  == "true"  {
                    self.faqList.removeAll()
                    for i in 0..<json["data"].count {
                        self.faqList.append(FAQStruct.init(createdOn: json["data"][i]["createdOn"].stringValue, question: json["data"][i]["question"].stringValue, answer: json["data"][i]["answer"].stringValue, openBool: false))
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

extension FAQViewController : UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return self.faqList.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if self.faqList[section].openBool == false {
            return 1
        }
        else {
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tblView.dequeueReusableCell(withIdentifier: "FAQTableViewCell") as!  FAQTableViewCell
        cell.titleLbl.text = self.faqList[indexPath.section].answer
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = UIView(frame:CGRect(x:0,y:4,width:tblView.frame.size.width,height:35))
        headerView.backgroundColor = UIColor.clear
        
        let sectionTitleLbl = UILabel(frame:CGRect(x:0,y:0,width:tblView.frame.size.width-40,height:35))
        sectionTitleLbl.font = UIFont.systemFont(ofSize:16)
        sectionTitleLbl.textColor = UIColor.black
        sectionTitleLbl.text = self.faqList[section].question
        
        let sectionRightBtn =  UIButton(frame:CGRect(x:tblView.frame.size.width-30,y:2,width:30,height:30))
        sectionRightBtn.contentHorizontalAlignment = UIControl.ContentHorizontalAlignment.right
        if self.faqList[section].openBool == true {
            sectionRightBtn.setImage(UIImage(named: "bottom_arrow"), for: .normal)
        }
        else {
            sectionRightBtn.setImage(UIImage(named: "up_arrow"), for: .normal)
        }
        headerView.addSubview(sectionTitleLbl)
        headerView.addSubview(sectionRightBtn)
        
        let tapRecognizer = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        tapRecognizer.delegate = self
        headerView.tag = section
        tapRecognizer.numberOfTapsRequired = 1
        tapRecognizer.numberOfTouchesRequired = 1
        headerView.addGestureRecognizer(tapRecognizer)
        return headerView
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40
    }
    
    //Mark:- Tap Gesture for Section of TableView
    @objc func handleTap(gestureRecognizer: UIGestureRecognizer){
        if faqList[((gestureRecognizer.view?.tag)!)].openBool == true {
            //            for i in 0..<faqList.count {
            //                if gestureRecognizer.view?.tag == i {
            //                    faqList[((gestureRecognizer.view?.tag)!)].openBool = false
            //                }
            //                else {
            //                    faqList[i].openBool = true
            //                }
            //            }
            faqList[((gestureRecognizer.view?.tag)!)].openBool = false
        }
        else{
            faqList[((gestureRecognizer.view?.tag)!)].openBool = true
        }
        tblView.reloadData()
    }
}
