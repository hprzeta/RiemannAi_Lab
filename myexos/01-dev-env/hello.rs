use std::time::Instant;

fn main() {
    let debut = Instant::now();
    println!("Hello AI");
    let duree = debut.elapsed();

    println!("Temps d'exécution : {:.4?}", duree);
}
