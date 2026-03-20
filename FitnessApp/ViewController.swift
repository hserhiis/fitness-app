
import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UINib(nibName: "ProgramTableViewCell", bundle: nil), forCellReuseIdentifier: ProgramTableViewCell.identifier)
        tableView.separatorStyle = .none
        tableView.rowHeight = 150
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        super.prepare(for: segue, sender: sender)
        if segue.identifier == "goToWorkout" {
            let destinationVC = segue.destination as! CircleViewController
            destinationVC.program = sender as? Program
        }
    }

}

extension ViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return ProgramType.allCases.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ProgramTableViewCell.identifier, for: indexPath) as! ProgramTableViewCell
        let program = ProgramType.allCases[indexPath.row]
        let programFactory = ProgramFactory.make(program)
        let title = programFactory.title
        let duration = programFactory.totalDuration
        let calories = programFactory.calories
        let image = programFactory.image
        cell.configure(title: title, duration: duration, calories: calories, image: image)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let program = ProgramType.allCases[indexPath.row]
        let programFactory = ProgramFactory.make(program)
        performSegue(withIdentifier: "goToWorkout", sender: programFactory)
    }
    
}
