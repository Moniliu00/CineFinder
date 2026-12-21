import UIKit
import Kingfisher

class MovieViewCell: UITableViewCell {
    @IBOutlet weak var movieImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        movieImageView.contentMode = .scaleAspectFill
        movieImageView.clipsToBounds = true
        movieImageView.layer.cornerRadius = 8
    }

    func configure(with movie: MovieDto) {
        titleLabel.text = movie.title
        yearLabel.text = movie.year
        movieImageView.image = UIImage(systemName: "film")
        if movie.poster != "N/A", let url = URL(string: movie.poster) {
            movieImageView.kf.setImage(with: url, placeholder: UIImage(systemName: "film"))
        }
    }
}
