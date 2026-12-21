
import UIKit
import Kingfisher

class DetailViewController: UIViewController {

    @IBOutlet weak var posterImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var genreLabel: UILabel!
    @IBOutlet weak var runtimeLabel: UILabel!
    @IBOutlet weak var directorLabel: UILabel!
    @IBOutlet weak var actorsLabel: UILabel!
    @IBOutlet weak var plotLabel: UILabel!

    var movie: MovieDto?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = UIColor(red: 0.09, green: 0.08, blue: 0.12, alpha: 1)

        posterImageView.contentMode = .scaleAspectFit
        posterImageView.backgroundColor = .clear
        posterImageView.image = UIImage(systemName: "film")
        posterImageView.tintColor = .systemPurple

        titleLabel.textColor = .white
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .bold)

        yearLabel.textColor = .lightGray
        ratingLabel.textColor = .systemYellow
        genreLabel.textColor = .white
        runtimeLabel.textColor = .white
        directorLabel.textColor = .white
        actorsLabel.textColor = .white
        plotLabel.textColor = .lightGray

        plotLabel.numberOfLines = 0
        actorsLabel.numberOfLines = 0

        guard let movie = movie else { return }

        title = movie.title

        titleLabel.text = movie.title
        yearLabel.text = movie.year

        if movie.poster != "N/A",
           let url = URL(string: movie.poster) {
            posterImageView.kf.setImage(
                with: url,
                placeholder: UIImage(systemName: "film")
            )
        }

        loadMovieDetails(id: movie.imdbID)
    }

    func loadMovieDetails(id: String) {

        Task {
            let result = await MovieApi.getMovieById(id)

            await MainActor.run {

                guard let detail = result else {
                    self.plotLabel.text = "No se ha podido cargar la información."
                    return
                }

                self.titleLabel.text = detail.title
                self.yearLabel.text = "\(detail.year) · \(detail.released)"
                self.ratingLabel.text = "⭐ IMDb: \(detail.imdbRating) · \(detail.rated)"
                self.genreLabel.text = detail.genre
                self.runtimeLabel.text = detail.runtime
                self.directorLabel.text = detail.director
                self.actorsLabel.text = detail.actors
                self.plotLabel.text = detail.plot

                if detail.poster != "N/A",
                   let url = URL(string: detail.poster) {
                    self.posterImageView.kf.setImage(
                        with: url,
                        placeholder: UIImage(systemName: "film")
                    )
                }
            }
        }
    }
}

