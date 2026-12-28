type Kind = 0 | 1 | 2 | 3;
interface Car { readonly kind: Kind; x: number; y: number; speed: number; heading: number }
const N = 1_000_000, STEPS = 20;
let seed = 12345;
function rnd(): number { seed = (Math.imul(seed, 1103515245) + 12345) & 0x7fffffff; return seed / 2147483648; }
const cars: Car[] = [];
for (let i = 0; i < N; i++) cars.push({ kind: (i % 4) as Kind, x: rnd() * 1000, y: rnd() * 1000, speed: rnd() * 30, heading: rnd() * 2 - 1 });
const total: [number, number, number, number] = [0, 0, 0, 0];
for (let s = 0; s < STEPS; s++) for (const c of cars) {
  c.x += c.speed * c.heading * 0.016; c.y += c.speed * (1 - c.heading) * 0.016;
  if (c.x > 1000) c.x -= 1000; else if (c.x < 0) c.x += 1000;
  if (c.y > 1000) c.y -= 1000;
  total[c.kind] += c.x * c.y;
}
console.log(total.map((t) => t.toFixed(3)).join(" "));
