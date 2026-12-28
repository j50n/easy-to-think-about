import time
class Car:
    __slots__=("kind","x","y","speed","heading")
    def __init__(s,kind,x,y,speed,heading): s.kind=kind;s.x=x;s.y=y;s.speed=speed;s.heading=heading
N=1_000_000; STEPS=20
seed=12345; cars=[]
def rnd():
    global seed
    seed=(seed*1103515245+12345)%2147483648
    return seed/2147483648
for i in range(N): cars.append(Car(i%4,rnd()*1000.0,rnd()*1000.0,rnd()*30.0,rnd()*2.0-1.0))
total=[0.0]*4
for _ in range(STEPS):
    for c in cars:
        c.x+=c.speed*c.heading*0.016; c.y+=c.speed*(1.0-c.heading)*0.016
        if c.x>1000.0: c.x-=1000.0
        elif c.x<0.0: c.x+=1000.0
        if c.y>1000.0: c.y-=1000.0
        total[c.kind]+=c.x*c.y
print(" ".join("%.3f"%t for t in total))
