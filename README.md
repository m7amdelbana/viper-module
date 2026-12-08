# VIPER Module Template

A ready-to-copy VIPER module for iOS. Every layer is wired together, so you can rename it and start writing the feature.

![Swift](https://img.shields.io/badge/Swift-5-F05138) ![Architecture](https://img.shields.io/badge/Architecture-VIPER-4285F4)

## Structure

| File | Layer | Role |
| --- | --- | --- |
| `Contract/FilterContract.swift` | Contract | All the protocols between the layers |
| `View/FilterController.swift` | View | Shows data and forwards user actions |
| `Interactor/FilterInteractor.swift` | Interactor | Business logic and data access |
| `Presenter/FilterPresenter.swift` | Presenter | Connects the view, interactor and router |
| `Router/FilterRouter.swift` | Router | Builds the module and handles navigation |

```text
View ⇄ Presenter ⇄ Interactor
           ↓
         Router
```

The back references (presenter to view, interactor to presenter, router to view controller) are `weak`, so the module has no retain cycles.

## Usage

1. Copy the folders into your project.
2. Replace `Filter` with your feature name in the files, types and storyboard.
3. Add your methods to the protocols in the contract, then implement them.
4. Present the module:

```swift
let controller = FilterRouter.assembleModule()
navigationController?.pushViewController(controller, animated: true)
```

## Requirements

- `FilterController` inherits from `BaseController`. Use your own base class, or change it to `UIViewController`.
- `FilterInteractor` has an RxSwift `DisposeBag`. Remove it if you do not use RxSwift.

## Author

**Mohamed Elbana** · [GitHub](https://github.com/m7amdelbana) · [LinkedIn](https://www.linkedin.com/in/mohamed-elbana-a5a214ab)

Questions and suggestions are welcome: please open an issue.
