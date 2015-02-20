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


## Baseline, horizontal position and vertical offset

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
