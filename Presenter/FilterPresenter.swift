
//
//  FilterPresenter.swift
//  Elbana
//
//  Created by Mohamed Elbana on 12/0/2019.
//  Copyright © 2019 Mohamed Elbana. All rights reserved.
//

import UIKit

class FilterPresenter: FilterPresenterInterface {
    
    weak var view: FilterView?
    var router: FilterRouterInterface!
    var interactor: FilterInteractorInterface!
}
    
extension FilterPresenter: FilterInteractorOutput {
        
}