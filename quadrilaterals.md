# Quadrilaterals


- `grim.rect()` : rectangle

## Rectangle


```r
par(mar=c(2.5, 2.5, 0.5, 0.5))
plot(0, type="n", xlim=c(0, 10), ylim=c(0, 10))
grim.rect(0, 0, 1, 1, hpos=1:9, width=0.9, height=c(1:4, 5, 4:1))
grim.text(0, 0, 1, 1, hpos=1:9, LETTERS[1:9], cex=c(1:4, 5, 4:1))
```

![](figure/grim_rect_example-1.png) 












