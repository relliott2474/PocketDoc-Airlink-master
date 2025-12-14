//
//  ArticleViewController.swift
//  PocketDoc-Airlink
//
//  Created by HotRod on 6/16/16.
//  Copyright © 2016 Rod. All rights reserved.
//

import UIKit
import WebKit

class ArticleViewController: UIViewController, WKNavigationDelegate {
    var articlePDF = String()
    //let loadIndicator = UIActivityIndicatorView?
    @IBOutlet weak var pdfWebView: WKWebView!
        
    @IBOutlet weak var loadIndicator: UIActivityIndicatorView?
    
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        self.title = "Article View"
        pdfWebView.navigationDelegate = self
        loadPDF()
        
    }
    func loadPDF(){
    if let pdf = Bundle.main.url(forResource: articlePDF, withExtension: "pdf", subdirectory: nil, localization: nil)  {
        let req = URLRequest(url: pdf)
        //let webView = UIWebView(frame: CGRectMake(20,20,self.view.frame.size.width-40,self.view.frame.size.height-40))
        //webView.loadRequest(req)
        //self.view.addSubview(webView)
        self.pdfWebView.load(req)
    }
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        loadIndicator?.isHidden = false
        loadIndicator?.startAnimating()
        print("Webview started Loading")
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        loadIndicator?.isHidden = true
        loadIndicator?.stopAnimating()
        print("Webview stopped Loading")
    }


   
}
