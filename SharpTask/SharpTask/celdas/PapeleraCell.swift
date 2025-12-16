//
//  PapeleraCell.swift
//  SharpTask
//
//  Created by DAMII on 13/12/25.
//

import UIKit

class PapeleraCell: UITableViewCell {
    
    @IBOutlet weak var lblTitulo: UILabel!
    @IBOutlet weak var lblFecha: UILabel!
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
