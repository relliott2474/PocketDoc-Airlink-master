//
//  ArticleTableViewController.swift
//  PocketDoc-Airlink
//
//  Created by HotRod on 6/16/16.
//  Copyright © 2016 Rod. All rights reserved.
//

import UIKit

class ArticleTableViewController: UITableViewController, UISearchResultsUpdating {
    var articles = [NSDictionary]()
    var cellContent:Array = [[String:String]]()
    var segueName = identified
    var filteredContent = [[String:String]]()
    // Search
    var searchController: UISearchController!
    var filteredArticles = [NSDictionary]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadTableData(identified)
        self.title = identified
        // Configure search controller
        searchController = UISearchController(searchResultsController: nil)
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchResultsUpdater = self
        if #available(iOS 11.0, *) {
            navigationItem.searchController = searchController
            navigationItem.hidesSearchBarWhenScrolling = false
        } else {
            tableView.tableHeaderView = searchController.searchBar
        }
        definesPresentationContext = true
        filteredArticles = articles
        
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return isFiltering() ? filteredArticles.count : articles.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "articleCell", for: indexPath) as! ArticleTableViewCell
    
        // Configure the cell...
        //let article = articles[indexPath.row]
        //let article = articles.objectForKey("pdf name") as! String
        let source = isFiltering() ? filteredArticles : articles
        cell.mainName.text = source[(indexPath as NSIndexPath).row]["pdf name"] as? String
        cell.mainName.adjustsFontSizeToFitWidth = true
        
        return cell
    }
    

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let destinationVC = segue.destination as! ArticleViewController
        if let indexPath = self.tableView.indexPathForSelectedRow{
            let row = Int((indexPath as NSIndexPath).row)
            let source = isFiltering() ? filteredArticles : articles
            destinationVC.articlePDF = (source[row]["pdf name" ] ) as! String
        }
    }
 
    func loadTableData(_ segueName:String){
        //func for segue load
        let path = Bundle.main.path(forResource: "pdf List", ofType:"plist")
        let cellContent:Array = NSArray(contentsOfFile:path!) as! [[String:String]]
        filteredContent = cellContent.filter{$0["type"] == segueName}
        let filtArray:NSArray = filteredContent as NSArray
        let descriptor: NSSortDescriptor = NSSortDescriptor(key: "pdf name", ascending: true)
        let sortedResults = filtArray.sortedArray(using: [descriptor])
        articles = sortedResults as! [NSDictionary]
        // keep filtered in sync
        filteredArticles = articles
        
    }

    // MARK: - Search
    func updateSearchResults(for searchController: UISearchController) {
        let query = searchController.searchBar.text?.lowercased() ?? ""
        if query.isEmpty {
            filteredArticles = articles
        } else {
            filteredArticles = articles.filter { dict in
                let name = (dict["pdf name"] as? String ?? "").lowercased()
                return name.contains(query)
            }
        }
        tableView.reloadData()
    }

    private func isFiltering() -> Bool {
        return searchController?.isActive == true && !(searchController.searchBar.text?.isEmpty ?? true)
    }
    

}
