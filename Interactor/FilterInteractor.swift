
//
//  FilterInteractor.swift
//  Elbana
//
//  Created by Mohamed Elbana on 12/0/2019.
//  Copyright © 2019 Mohamed Elbana. All rights reserved.
//

import UIKit
import RxSwift
    
class FilterInteractor: FilterInteractorInterface {
        
    weak var output: FilterInteractorOutput?
    var disposeBag = DisposeBag()
}