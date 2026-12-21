
import UIKit

class ListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UISearchBarDelegate {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var messageLabel: UILabel!

    var movieList: [MovieDto] = []
    var selectedMovie: MovieDto?

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "CineFinder"

        view.backgroundColor = UIColor(red: 0.09, green: 0.08, blue: 0.12, alpha: 1)

        tableView.dataSource = self
        tableView.delegate = self
        tableView.backgroundColor = .clear
        tableView.separatorColor = UIColor.darkGray

        searchBar.delegate = self
        searchBar.placeholder = "Busca una película..."
        searchBar.showsCancelButton = true
        searchBar.barTintColor = view.backgroundColor
        searchBar.searchTextField.backgroundColor = .white
        searchBar.searchTextField.textColor = .black
        searchBar.tintColor = .systemPurple

        messageLabel.text = "🎬\n\n¿Qué película te apetece ver?\n\nBusca tu próxima historia favorita."
        messageLabel.textColor = .white
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
        messageLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movieList.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let movie = movieList[indexPath.row]

        let cell = tableView.dequeueReusableCell(withIdentifier: "Movie Cell", for: indexPath) as! MovieViewCell

        cell.configure(with: movie)

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // El segue conectado a la celda abre automáticamente el detalle.
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        searchMovies(query: searchBar.text ?? "")
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {

        searchBar.text = ""
        searchBar.resignFirstResponder()

        movieList = []
        tableView.reloadData()

        messageLabel.text = "🎬\n\n¿Qué película te apetece ver?\n\nBusca tu próxima historia favorita."
        messageLabel.isHidden = false
    }

    func searchMovies(query: String) {

        let text = query.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !text.isEmpty else { return }

        messageLabel.isHidden = true

        Task {
            let results = await MovieApi.searchMoviesByName(text)

            await MainActor.run {
                self.movieList = results
                self.tableView.reloadData()

                self.messageLabel.isHidden = !results.isEmpty

                if results.isEmpty {
                    self.messageLabel.text = "No se han encontrado películas"
                }
            }
        }
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {

        if segue.identifier == "showDetail",
           let destination = segue.destination as? DetailViewController,
           let indexPath = tableView.indexPathForSelectedRow {

            destination.movie = movieList[indexPath.row]

            tableView.deselectRow(at: indexPath, animated: true)
        }
    }
}

