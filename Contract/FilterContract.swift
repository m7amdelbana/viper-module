
//
//  FilterContract.swift
//  Elbana
//
//  Created by Mohamed Elbana on 12/0/2019.
//  Copyright © 2019 Mohamed Elbana. All rights reserved.
//

import UIKit

protocol FilterView: class {
    var presenter: FilterPresenterInterface! { get set }
}
    
protocol FilterPresenterInterface: class {
    var view: FilterView? { get set }
    var router: FilterRouterInterface! { get set }
    var interactor: FilterInteractorInterface! { get set }
}
    
protocol FilterInteractorInterface: class {
    var output: FilterInteractorOutput? { get set }
}
    
protocol FilterInteractorOutput: class {
        
}
    
protocol FilterRouterInterface: class {
    var viewController: UIViewController? { get set }

    static func assembleModule() -> UIViewController
}