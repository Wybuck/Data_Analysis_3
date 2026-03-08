# Creates a vector of outcomes of a coinflip
S <- c("heads", "tails")

# Creates the sample size and then replaces each coin after flipped
sample(S, size = 1, replace = TRUE)

sim_fair_coin <- sample(S, size = 100, replace = TRUE)

sim_fair_coin
table(sim_fair_coin)

sim_unfair_coin <- sample(S, size = 100, replace = TRUE, prob = c(0.2, 0.8))

sim_unfair_coin
table(sim_unfair_coin)

D <- c(1, 2, 3, 4, 5, 6)

sim_fair_die <- sample(D, size = 10, replace = TRUE)

sim_fair_die
table(sim_fair_die)

sim_unfair_die <- sample(D, size = 10, replace = TRUE, prob = c(0.3, 0.2, 0.1, 0.2,0.1, 0.1))

sim_unfair_die
table(sim_unfair_die)

wheel_outcomes <- c(rep(-500,2),rep(150,2),
                    rep(200,4),rep(250,2), 
                    rep(300,2),rep(350,1), 
                    rep(400,3),rep(450,1),
                    rep(500,2),rep(700,1),
                    rep(750,1),rep(800,1), 
                    rep(900,1),rep(1000,1))

spins_thousand <- sample(wheel_outcomes, size = 1000, replace = TRUE)

table(as.factor(spins_thousand))/1000

mean(spins_thousand)
