//
//  ButtonViewController.swift
//  SCMC ICU meds
//
//  Created by HotRod on 4/9/15.
//  Copyright (c) 2015 Rod Elliott-Mullens. All rights reserved.
//

import UIKit


class ButtonViewController: UIViewController {
    
    
    @IBOutlet weak var refArticles: UIButton!
    @IBOutlet weak var refMeds: UIButton!
    @IBOutlet weak var notesButton: UIButton!

    //@IBOutlet weak var calcButton: UIButton!
    
    override var shouldAutorotate: Bool {
        return false
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return UIInterfaceOrientationMask.portrait
    }
    
    override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation {
        return UIInterfaceOrientation.portrait
    }
    
    let buttonColor:UIColor = UIColor.white
    let barColorTint:UIColor = UIColor(red:0.94, green:0.33, blue:0.31, alpha:1.0)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // this sets the navigation bar Color
        navigationController!.navigationBar.barTintColor = buttonColor
        
        //this sets the navigation bar title text color
        navigationController!.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        
        //this sets the back bar button color in the navigation bar.
       navigationController!.navigationBar.tintColor = UIColor.white
        //navigationController?.navigationBar
        //borders()
        
        //set a pic to the background of the title bar.
        navigationController!.navigationBar.barTintColor = UIColor.clear
        let image:UIImage = UIImage(named: "Header Airlink")!
        
        self.navigationController!.navigationBar.setBackgroundImage(image , for:.default)
        self.title = "Main Screen"
        
    }
    
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        //navigationController!.navigationBar.barTintColor = UIColor.redColor()
        
    }
    
    func notify(_ name:String, number:String){
        
        let callAlert = UIAlertController(title: "Call", message: "Do you wish to call \(name)?", preferredStyle: UIAlertController.Style.alert)
        
        callAlert.addAction(UIAlertAction(title: "Yes", style: .default, handler: {( action:UIAlertAction!) in
            if let url = URL(string: number) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }))
        
        callAlert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        self.present(callAlert, animated:true, completion:nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let value = UIInterfaceOrientation.portrait.rawValue
        UIDevice.current.setValue(value, forKey: "orientation")
        
    }
    
        
    
    
}
