//
//  FeaturesAndBenefitsDetailsViewController.swift
//  MyTA
//
//  Created by admin on 24/12/20.
//  Copyright © 2020 admin. All rights reserved.
//

import UIKit

class FeaturesAndBenefitsDetailsViewController: UIViewController {
    @IBOutlet weak var titleLbl : UILabel!
    @IBOutlet weak var firstUIView : UIView!
    @IBOutlet weak var secondUIView : UIView!
    @IBOutlet weak var imgView : UIImageView!
    @IBOutlet weak var textView : UITextView!
    @IBOutlet weak var bottomImgView : UIImageView!
    @IBOutlet weak var topTextView : UITextView!
    
    var titleStr : String = ""
    var imageNameStr : String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        titleLbl.text = titleStr
        
        if imageNameStr != "" {
            firstUIView.isHidden = false
            secondUIView.isHidden = true
            imgView.image = UIImage(named: imageNameStr)
        }
        else {
            firstUIView.isHidden = true
            secondUIView.isHidden = false
            bottomImgView.image = UIImage(named: "p1")
        }
        
        var textStr = ""
        if titleStr == "eSolution" {
            textStr = "<p>&bull; MyTA is the 100% digital solution for PDP plans &amp; goals including professional practice observations, evidence</p><p>&nbsp;&nbsp; gathering etc.</p><p>&bull;&nbsp; Immediately available within seconds</p><p>&bull;&nbsp; Anywhere | anytime</p><p>&bull;&nbsp; editing is easy</p><p>&bull;&nbsp; With or without WIFI</p><p>&bull;&nbsp; At home, school &amp; in between</p><p>&bull;&nbsp; When ideas, reflections, suggestions &amp; your creativity come into play, your teaching app comes to life without delay. Nothing is lost because you can document it at once.</p><p>&bull;&nbsp; Your documentation, input and evidence are securely stored and promptly retrievable.</p><p>&bull;&nbsp; Electronic signatures available with time and date stamping.</p><p>&nbsp;</p>"
        }
        else if titleStr == "One stop shop" {
            textStr = "<p>&bull;&nbsp; MyTA offers multiple services &amp; products for maintaining your teaching accreditation requirements.</p><p>&bull;&nbsp; Everything you need and want is located in one place and immediately accessible and usable.</p><p>&bull;&nbsp; Printing a hard copy of your documentation and PDPs is easy and quick.</p><p>&bull;&nbsp; Lesson Observations become a documentary breeze.</p><p>&bull;&nbsp; Using MyTA is fast, easy &amp; intuitive.</p><p>&bull;&nbsp; Your portable devices (smart phones and tablets) belong to you and therefore you are in control of your data, evidence and documentation.</p>"
        }
        else if titleStr == "Immediate access to APST" {
            textStr = "<p>&bull;&nbsp; MyTA is the boldest &amp; most innovative solution for teachers in Australia: quickly justifying &amp; validating their PDP goals &nbsp;&nbsp;&nbsp;&nbsp;with the 37 Standard Descriptors from the APST.</p><p>&bull;&nbsp; Teachers are able to immediately match their PDP goals and plans to the Standards.</p><p>&bull;&nbsp; Justifying a goal is easy.</p><p>&bull;&nbsp; MyTA is 100% compliant with APST</p><p>&bull;&nbsp; Evidence gathering too is easy.</p>"
        }
        
        textView.attributedText = textStr.convertHtml()
        topTextView.attributedText = textStr.convertHtml()  
    }  
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}
