# brackets

```
## Loading required package: grid
## Loading required package: gridBase
```

- `bracketGrob()` : returns a bracket grob (grid graphical object)
- `grid.bracket()` : draw a bracket grob
- `grim.bracket()` : add a bracket to a base graphics plot

## Example
How to add curly braces to a plot?

```r
par(mar=c(6, 6, 0.5, 0.5))
plot(1:6, xlim=c(0,7), ylim=c(0,7), xlab="", ylab="")
grim.bracket(1, 1, 3, 3, offset=1, lwd=2)
grim.bracket(4, 4, 6, 6, offset=1, col="red")
grim.bracket(2, 2, 4, 4, code=2, offset=1, padding=c(0, 0.5))
grim.bracket(4, 4, 6, 6, code=2, offset=1, padding=c(0, 0.5))
grim.bracket(3, 3, 5, 5, code=2, offset=3, h=1, lty=3)
grim.bracket(2, 2, 5, 5, h=3, offset=3)
grim.bracket(1, -0.3, 3, -0.3, code=2, offset=3, lwd=2)
grim.bracket(4, -0.3, 6, -0.3, code=2, offset=3, col="red")
grim.bracket(-0.3, 1, -0.3, 6, offset=3, col="blue")
```

![](figure/brackets_example-1.png) 

## Bracket types
Supported types of brackets: parentheses, brackets, curly braces, angled brackets, and etc.

```r
plot(0, type="n", xlim=c(-1, 16), ylim=c(-0.5, 3.5))
grim.bracket(0, 0, 0, 3)
grim.bracket(1, 0, 1, 3, h=1.5)
grim.bracket(2, 0, 2, 3, h=2)
grim.bracket(3, 0, 3, 3, code=2)
grim.bracket(4, 0, 4, 3, center=0.3)
grim.bracket(5, 0, 5, 3, center=0.9)
grim.bracket(6, 0, 6, 3, lty=3)
grim.bracket(7, 0, 7, 3, lwd=2)
grim.bracket(8, 0, 8, 3, col="red")
grim.bracket(9, 0, 9, 3, type="round")
grim.bracket(10, 0, 10, 3, type="round", h=2)
grim.bracket(11, 0, 11, 3, type="square", h=1.5)
grim.bracket(12, 0, 12, 3, type="square", code=2)
grim.bracket(13, 0, 13, 3, type="angle")
grim.bracket(14, 0, 14, 3, type="angle", code=2, center=1/3, h=.15) 
grim.bracket(15, 0, 15, 3, type="angle", code=2, center=2/3) 
```

![](figure/bracket_types-1.png) 

## Custom brackets


```r
plot(0, type="n", xlim=c(-1, 16), ylim=c(-0.5, 3.5))
grim.bracket(0, 0, 0, 3)
grim.bracket(1, 0, 1, 3, head=NULL)
grim.bracket(2, 0, 2, 3, tail=NULL)
grim.bracket(3, 0, 3, 3, head=NULL, tail=NULL)
grim.bracket(4, 0, 4, 3, head=list(height=0.3, width=0.0, curvature=0))
grim.bracket(5, 0, 5, 3, head=list(height=0.3, width=0.01, curvature=0))
grim.bracket(6, 0, 6, 3, tail=list(height=0.5, width=0.1, curvature=0))
grim.bracket(7, 0, 7, 3, tail=list(height=0.5, width=0, curvature=0))
grim.bracket(8, 0, 8, 3, h=0.5, head=NULL, tail=list(height=0.5, width=0, curvature=0))
grim.bracket(9, 0, 9, 3, h=0.5, head=list(height=0, width=0.25, curvature=0), tail=list(height=1, width=0.25, curvature=0))
grim.bracket(10, 0, 10, 3, tail=list(height=0.5, width=1/8, curvature=-0.5))
grim.bracket(11, 0, 11, 3, head=list(height=0.5, width=0.01, curvature=-0.5))
grim.bracket(12, 0, 12, 3, head=list(height=-0.5, width=0.2, curvature=-0.5))
grim.bracket(13, 0, 13, 3, tail=list(height=-0.5, width=0.1, curvature=-0.5))
grim.bracket(14, 0, 14, 3, tail=list(height=-0.5, width=0.1, curvature=0.5))
grim.bracket(15, 0.5, 15, 2.5, tail=list(height=0.5, width=-0.25, curvature=0.5))
```

![](figure/custom_brackets-1.png) 

## Bracket parameters

![](figure/bracket_parameters-1.png) 
