
#https://www.shinyapps.io/admin/#/dashboard
  
  
install.packages("rsconnect")

rsconnect::setAccountInfo(name='peterchei', token='BE208B8727DC6098B82A5A7F16244242', secret='SLhdJ9G/4AD5XpF3+P/otsClTWaCopqaA53YGudg')


x <- rnorm(10,sd=5,mean=20) y <- 2.5*x - 1.0 + rnorm(10,sd=9,mean=0)
cor(x,y)

plot(x,y,xlab="Independent",ylab="Dependent",main="Random Stuff")
x1 <- runif(8,15,25)
y1 <- 2.5*x1 - 1.0 + runif(8,-6,6)
points(x1,y1,col=2)