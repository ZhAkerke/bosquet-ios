//
//  ExploreViewController.swift
//  Bosquet
//
//  Created by Akerke Zhanykul on 14.12.2026.
//

import UIKit

final class ExploreViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var collectionView: UICollectionView!

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Explore"
        collectionView.dataSource = self
        collectionView.delegate = self
    }

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "showHabitList",
              let listVC = segue.destination as? HabitListViewController,
              let module = sender as? HabitModule else { return }
        listVC.module = module
    }
}

// MARK: - Collection view
extension ExploreViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        HabitModule.allCases.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ModuleCell",
                                                            for: indexPath) as? ModuleCell else {
            return UICollectionViewCell()
        }
        cell.configure(with: HabitModule.allCases[indexPath.item])
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let margins: CGFloat = 20 * 2
        let gap: CGFloat = 16
        let width = (collectionView.bounds.width - margins - gap) / 2
        return CGSize(width: width, height: width)
    }

    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {
        let module = HabitModule.allCases[indexPath.item]
        performSegue(withIdentifier: "showHabitList", sender: module)
    }
}
