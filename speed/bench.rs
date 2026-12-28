struct Car { kind: usize, x: f64, y: f64, speed: f64, heading: f64 }
fn main() {
    let (n, steps) = (1_000_000usize, 20);
    let mut seed: u64 = 12345;
    let mut rnd = || { seed = (seed * 1103515245 + 12345) % 2147483648; seed as f64 / 2147483648.0 };
    let mut cars: Vec<Car> = Vec::new();
    for i in 0..n { let x = rnd() * 1000.0; let y = rnd() * 1000.0; let speed = rnd() * 30.0; let heading = rnd() * 2.0 - 1.0; cars.push(Car { kind: i % 4, x, y, speed, heading }); }
    let mut total = [0.0f64; 4];
    for _ in 0..steps { for c in cars.iter_mut() {
        c.x += c.speed * c.heading * 0.016; c.y += c.speed * (1.0 - c.heading) * 0.016;
        if c.x > 1000.0 { c.x -= 1000.0 } else if c.x < 0.0 { c.x += 1000.0 }
        if c.y > 1000.0 { c.y -= 1000.0 }
        total[c.kind] += c.x * c.y;
    } }
    println!("{:.3} {:.3} {:.3} {:.3}", total[0], total[1], total[2], total[3]);
}
