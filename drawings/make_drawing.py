import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, FancyBboxPatch
from matplotlib.backends.backend_pdf import PdfPages
M4,M6,M8=4.5,6.6,8.5
small=[(75,75,M4,"75x75 M4"),(100,100,M4,"100x100 M4"),(200,100,M6,"200x100 M6"),(200,200,M6,"200x200 M6")]
tv=[(300,200,M8,"300x200 M6/M8"),(300,300,M8,"300x300 M6/M8"),(400,200,M8,"400x200 M6/M8"),(400,300,M8,"400x300 M6/M8")]
cols=["#1f77b4","#2ca02c","#d62728","#9467bd","#8c564b","#e377c2","#17becf","#bcbd22"]
def page(pdf,kind):
    pats=small+(tv if kind=="tv" else []); W,H=(440,340) if kind=="tv" else (240,240)
    slots=[75,125] if kind=="tv" else [75]
    pw,ph=(420,297) if kind=="tv" else (297,420)   # A3 mm
    fig=plt.figure(figsize=(pw/25.4,ph/25.4))
    scale=1.0 if kind=="monitor" else 0.55
    ax=fig.add_axes([0,0,1,1]); ax.set_xlim(-pw/2/scale,pw/2/scale); ax.set_ylim(-ph/2/scale,ph/2/scale); ax.set_aspect("equal"); ax.axis("off")
    oy = 0 if kind=="monitor" else 10
    ax.add_patch(FancyBboxPatch((-W/2+8,-H/2+8+oy),W-16,H-16,boxstyle="round,pad=8",fill=False,lw=1))
    ax.plot([-W/2-10,W/2+10],[oy,oy],"k-.",lw=.4); ax.plot([0,0],[-H/2-10+oy,H/2+10+oy],"k-.",lw=.4)
    for i,(w,h,d,l) in enumerate(pats):
        for sx in (-1,1):
            for sy in (-1,1):
                x,y=sx*w/2,sy*h/2+oy
                ax.add_patch(Circle((x,y),d/2,fill=False,color=cols[i],lw=.8))
                ax.plot([x-3,x+3],[y,y],color=cols[i],lw=.3); ax.plot([x,x],[y-3,y+3],color=cols[i],lw=.3)
    for x in slots:
        for s in (-1,1):
            for yy in (-10,0,10):
                ax.add_patch(Circle((s*x,yy+oy),M6/2,fill=False,color="k",lw=.8))
                ax.plot([s*x-3,s*x+3],[yy+oy,yy+oy],color="k",lw=.3); ax.plot([s*x,s*x],[yy+oy-3,yy+oy+3],color="k",lw=.3)
    txt=[f"VESA PLATE - {'TV' if kind=='tv' else 'MONITOR'}   {W} x {H} mm, 5 mm aluminium (or 3 mm steel), corner R8",
         "Scale 1:1 on A3 - print at 100% / 'actual size' and check the 100 mm bar" if kind=="monitor" else "NOT to scale (55%) - mark out from the table, or send vesa_plate_tv.dxf for cutting",
         "All positions from the plate centre (+). Drill only the patterns you need.",
         "Hole sizes: M4 = 4.5 mm, M6 = 6.6 mm, M8 = 8.5 mm (use washers if an M6 TV uses the 8.5 holes)",
         "Crossbar holes (black): 6.6 mm at y = -10, 0, +10. 4040 crossbar: middle hole. 2040 crossbar: middle hole (20 tall)",
         "or the outer two (40 tall). M6 bolts (M5 for 2040) with washers into T-nuts."]
    for i,t in enumerate(txt): ax.text(-pw/2/scale+12,ph/2/scale-14-i*8,t,fontsize=8 if i else 10,weight="bold" if i==0 else None,va="top")
    ty=-ph/2/scale+12+ (len(pats)+1)*7
    ax.text(-pw/2/scale+12,ty,"Pattern       x (+/-)   y (+/-)   hole",fontsize=7,family="monospace",weight="bold")
    for i,(w,h,d,l) in enumerate(pats):
        ax.text(-pw/2/scale+12,ty-(i+1)*7,f"{l:<14}{w/2:>6.1f}   {h/2:>6.1f}   {d} mm",fontsize=7,family="monospace",color=cols[i])
    ax.text(-pw/2/scale+150,ty-7,f"Crossbar holes: x = +/-{', +/-'.join(str(s) for s in slots)}, y = -10, 0, +10 (6.6 mm)",fontsize=7,family="monospace")
    if kind=="monitor":
        bx=-pw/2/scale+150; by=-ph/2/scale+20
        ax.plot([bx,bx+100],[by,by],"k-",lw=1.5); ax.text(bx,by+3,"100 mm check bar",fontsize=7)
    pdf.savefig(fig); plt.close(fig)
with PdfPages("vesa_plate_drawing.pdf") as pdf:
    page(pdf,"monitor"); page(pdf,"tv")
