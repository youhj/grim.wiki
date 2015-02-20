# text


- `grim.text()` : add grid text to a base graphics plot

## Example


```r
set.seed(12345)
par(mar=c(2.5, 2.5, 0.5, 0.5))
xs <- 0:10
ys <- 10*runif(11)
labels <- signif(sqrt(diff(xs)^2 + diff(ys)^2), 3)
plot(xs, ys, xlim=c(0,10), ylim=c(0,10))
for(i in 1:10) {
    grim.bracket(xs[i], ys[i], xs[i+1], ys[i+1], offset=0.2, code=i%%2 + 1)
    grim.text(xs[i], ys[i], xs[i+1], ys[i+1], label=labels[i], voffset=2*ifelse(i%%2==0, 1, -1))
}
```

![](figure/text_example-1.png) 


## Parameters

### Baseline, horizontal position and vertical offset

- `grim.text(x0, y0, x1, y1, label, hpos, voffset)` 


```r
par(mar=c(2.5, 2.5, 0.5, 0.5))
plot(1:9, 1:9, xlim=c(0, 10), ylim=c(0, 10), pch=7, col="gray")
abline(0, 1, col="gray")
arrows(5, 5, 6, 6, length=0.1, lwd=2)
grim.text(5, 5, 6, 6, paste("voffset", 1:4, sep="="), hpos=0, voffset=1:4, col="red")
grim.text(5, 5, 6, 6, paste("voffset", -1:-4, sep="="), hpos=0, voffset=-1:-4, col="blue")
grim.text(5, 5, 6, 6, paste("hpos", -1:-4, sep="="), hpos=-1:-4, voffset=1)
grim.text(5, 5, 6, 6, paste("hpos", 1:4, sep="="), hpos=1:4, voffset=-1)
```

![](figure/grim_text_parameters-1.png) 

### Other parameters

- Parameters `rot` (rotation), `just` (justification), `hjust` (horizontal
  justificaiton), `vjust (vertical justification)` are passed to `grid.text()`


```r
par(mar=c(2.5, 2.5, 0.5, 0.5))
plot(0, type="n", xlim=c(0, 10), ylim=c(0, 10))
##- rot
abline(0, 1/3, col="gray")
points(0:8, (0:8)/3, pch=7, col="red")
grim.text(0, 0, 1, 1/3, paste("rot", (0:8)*45, sep="="), hpos=0:8, rot=(0:8)*45, just=c("left", "bottom"))
##- just
abline(h=5, col="gray")
points(1:3, rep(5, 3), pch=7, col="red")
grim.text(0, 5, 1, 5, c("right", "bottom"), hpos=1, voffset=1:0, just=c("right", "bottom"))
grim.text(0, 5, 1, 5, c("center", "bottom"), hpos=2, voffset=1:0, just=c("center", "bottom"))
grim.text(0, 5, 1, 5, c("left", "bottom"), hpos=3, voffset=1:0, just=c("left", "bottom"))
##- hjust, vjust
abline(10, -1/3, col="gray")
points(0:8, 10-(0:8)/3, pch=7, col="red")
grim.text(0, 10, 1, 10-1/3, "text", hpos=0:8, hjust=rep(c(0, 0.5, 1), 3), vjust=rep(c(0, 0.5, 1), each=3))
```

![](figure/grim_grid_text_parameters-1.png) 

