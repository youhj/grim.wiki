# brackets

Add brackets to a plot:
```{r}
plot(0, type="n", xlim=c(0,20), ylim=c(0,20))
for(i in 1:5) {
     bracket(i, 10-i, i, 10+i, col=i, h=1)
     bracket(10-i, 20-i, 10+i, 20-i, lty=i)
     bracket(6, 14-i, 6+i, 14)
     bracket(6+i, 6, 14, 14-i, code=2)
     bracket(4+i, 6-i, 16-i, 6-i, code=2)
     bracket(15+i, 4+i, 15+i, 16-i, lwd=i, code=2)
}
```
[[img/bracket_example.png]]


Variaous shapes of brackets: parentheses, brackets, curly braces, angled brackets, and etc.
```{r}
plot(0, type="n", xlim=c(-1, 16), ylim=c(-0.5, 3.5), xaxp=c(0,15,15), yaxp=c(0,3,3), ylab="")
bracket(0, 0, 0, 3)
bracket(1, 0, 1, 3, h=2)
bracket(2, 0, 2, 3, h=3)
bracket(3, 0, 3, 3, code=2)
bracket(4, 0, 4, 3, center=0.3)
bracket(5, 0, 5, 3, center=0.7)
bracket(6, 0, 6, 3, head=NULL)
bracket(7, 0, 7, 3, head=list(height=0.3, width=0.0))
bracket(8, 0, 8, 3, head=list(height=0.3, width=0.01, curvature=0))
bracket(9, 0, 9, 3, wing=list(width=0.1, curvature=0))
bracket(10, 0, 10, 3, wing=list(width=0, curvature=0))
bracket(11, 0, 11, 3, head=NULL, wing=list(width=0, curvature=0))
bracket(13, 0, 13, 3, head=NULL, wing=list(width=0.2, curvature=0))
bracket(12, 0, 12, 3, head=NULL, wing=list(width=0.5, curvature=0))
bracket(14, 0, 14, 3, wing=list(width=1/8, curvature=-0.5))
bracket(15, 0, 15, 3, head=list(height=0.5, width=0.01, curvature=-0.5))
```
[[img/bracket_shapes.png]]
