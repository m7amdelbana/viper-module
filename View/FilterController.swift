
//
//  FilterView.swift
//  Elbana
//
//  Created by Mohamed Elbana on 12/0/2019.
//  Copyright © 2019 Mohamed Elbana. All rights reserved.
//

import UIKit

class FilterController: BaseController {
        
    var presenter: FilterPresenterInterface!
        
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }

    func setupView() {

    }
}
    
extension FilterController: FilterView {

}