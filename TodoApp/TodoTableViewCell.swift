//
//  TodoTableViewCell.swift
//  TodoApp
//
//  Created by DONGHYUN on 8/6/25.
//

import UIKit

class TodoTableViewCell: UITableViewCell {

    @IBOutlet var titleLabel: UILabel!
    @IBOutlet var doneButton: UIButton!
    @IBOutlet var favoriteButton: UIButton!
    
    var toggleDone: (() -> Void)?
    var toggleFavorite: (() -> Void)?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    @IBAction func didTapDone(_ sender: Any) {
        toggleDone?()
        print("done")
    }
    
    @IBAction func DidTapFavorite(_ sender: Any) {
        toggleFavorite?()
    }
    
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
