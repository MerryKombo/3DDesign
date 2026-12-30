import math,random,sys
from reportlab.pdfgen import canvas
from reportlab.lib.units import mm
from reportlab.lib.pagesizes import A4
c=canvas.Canvas(sys.argv[1],pagesize=A4); c.setTitle("Paper disc, 36 steps of 10 degrees")
W,H=A4; R=93
c.saveState(); c.translate(W/2,H-103*mm); c.setLineWidth(.3*mm); c.circle(0,0,R*mm)
# marks: 0 at the top, numbers growing counter-clockwise, so they pass a fixed pointer when the plate turns clockwise
for i in range(36):
    c.saveState(); c.rotate(i*10); big=i%3==0
    c.setLineWidth((.7 if big else .35)*mm); c.line(0,(R-(8 if big else 5))*mm,0,R*mm)
    c.setFont("Helvetica-Bold" if big else "Helvetica",11 if big else 7)
    c.drawCentredString(0,(R-(12.5 if big else 8.3))*mm,str(i*10)); c.restoreState()
# irregular pattern, never the same twice
rnd=random.Random(7); placed=[]
while len(placed)<150:
    r=math.sqrt(rnd.uniform(43**2,75**2)); a=rnd.uniform(0,2*math.pi); s=rnd.uniform(1.6,4.2)
    x,y=r*math.cos(a),r*math.sin(a)
    if any(math.hypot(x-u,y-v)<s+t+.8 for u,v,t in placed): continue
    if any(abs(x-u)<s+27 and abs(y-v)<s+6 for u,v in((0,-56),)) or (abs(x+56)<s+6 and abs(y)<s+27): continue
    placed.append((x,y,s)); n=rnd.randint(3,7); g=rnd.uniform(0,.45); c.setFillGray(g)
    st=rnd.uniform(0,6.28); p=c.beginPath()
    for k in range(n):
        t=st+2*math.pi*(k+rnd.uniform(-.25,.25))/n; q=s*rnd.uniform(.6,1)
        (p.moveTo if k==0 else p.lineTo)((x+q*math.cos(t))*mm,(y+q*math.sin(t))*mm)
    p.close(); c.drawPath(p,stroke=0,fill=1)
c.setFillGray(0)
def bar(n,label):
    c.setLineWidth(.25*mm); c.line(0,0,n*mm,0)
    for i in range(n+1): c.line(i*mm,0,i*mm,(4 if i%10==0 else 3 if i%5==0 else 1.8)*mm)
    c.setFont("Helvetica",7); c.drawCentredString(n*mm/2,-3.2*mm,label)
c.saveState(); c.translate(-25*mm,-57*mm); bar(50,"50 mm"); c.restoreState()
c.saveState(); c.rotate(90); c.translate(-25*mm,55*mm); bar(50,"50 mm"); c.restoreState()
c.setLineWidth(.2*mm); c.line(-3*mm,0,3*mm,0); c.line(0,-3*mm,0,3*mm)
c.restoreState()
c.saveState(); c.translate(20*mm,72*mm); bar(150,"Check with a ruler: this line must be 150 mm long"); c.restoreState()
# pointer card
c.saveState(); c.translate(20*mm,20*mm); c.setLineWidth(.3*mm); c.rect(0,0,30*mm,40*mm)
p=c.beginPath(); p.moveTo(15*mm,40*mm); p.lineTo(10*mm,28*mm); p.lineTo(20*mm,28*mm); p.close(); c.drawPath(p,fill=1); c.setLineWidth(.2*mm); c.setDash(1.5*mm,1*mm); c.line(0,18*mm,30*mm,18*mm); c.setDash()
c.setFont("Helvetica",7); c.drawCentredString(15*mm,8*mm,"fold, tape to the table"); c.restoreState()
c.setFont("Helvetica",9.5)
for i,t in enumerate(["1. Cut out the disc and the pointer.","2. Tape the disc on the plate, its cross on the centre of rotation.","3. Tape the folded pointer to the table, its tip next to the marks.","4. Put the board in the white middle. Do not move it on the disc.","5. Turn to the next mark, wait one second, take the photo: 36 times.","6. For a second height, move only the phone and turn once more."]):
    c.drawString(58*mm,(56-i*6.2)*mm,t)
c.save()
