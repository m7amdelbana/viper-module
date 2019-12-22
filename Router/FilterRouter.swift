
//
//  FilterRouter.swift
//  Elbana
//
//  Created by Mohamed Elbana on 12/0/2019.
//  Copyright © 2019 Mohamed Elbana. All rights reserved.
//

import UIKit

class FilterRouter: FilterRouterInterface {
    
    weak var viewController: UIViewController?

    static func assembleModule() -> UIViewController {
        let view: FilterController = UIStoryboard(name: "FilterStoryboard", bundle: nil).instantiateViewController(withIdentifier: "FilterController") as! FilterController
            
        let presenter = FilterPresenter()
        let interactor = FilterInteractor()
        let router = FilterRouter()
            
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.output = presenter
        router.viewController = view
        return view
    }
}