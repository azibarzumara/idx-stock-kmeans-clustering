library(psych)
library(factoextra)
options(ggrepel.max.overlaps = Inf)

data_saham <- data.frame(
  Kode = c("BBCA", "BBRI", "BMRI", "BBNI", "BRIS", "BNGA", "NISP", "AMMN", "ANTM", "INCO",
           "INKP", "INTP", "MDKA", "SMGR", "TPIA", "BRPT", "AVIA", "TINS", "TKIM", "ASII",
           "UNTR", "AMRT", "KLBF", "SIDO", "TSPC", "GOTO", "JSMR", "BSDE", "CTRA", "PWON"),
  PER  = c(10.34, 6.93, 5.42, 5.88, 5.81, 6.14, 5.12, 11.64, 6.25, 11.89,
           3.10, 7.69, 43.96, 23.77, 67.56, 38.75, 9.50, 5.64, 2.69, 6.50,
           11.57, 10.70, 9.06, 9.44, 8.23, 36.28, 5.70, 5.06, 4.47, 6.13),
  DER  = c(4.75, 6.16, 7.55, 7.50, 1.97, 5.68, 6.43, 1.23, 0.45, 0.27,
           0.84, 0.36, 1.09, 0.56, 1.84, 1.95, 0.20, 0.44, 0.28, 0.76,
           0.76, 1.23, 0.26, 0.11, 0.38, 0.65, 1.56, 0.53, 0.70, 0.40),
  ROE  = c(20.92, 18.63, 21.17, 12.08, 15.64, 10.59, 11.77, 20.24, 24.44, 5.90,
           9.02, 10.90, 1.86, 0.79, 1.83, 2.18, 19.27, 40.36, 12.26, 10.04,
           7.51, 18.54, 14.19, 31.46, 12.62, 2.56, 5.59, 3.80, 8.55, 8.24)
)
rownames(data_saham) <- data_saham$Kode
X <- data_saham[, c("PER", "DER", "ROE")]

summary(X)
sapply(X, sd)

KMO(cor(X))
cor(X)
diag(solve(cor(X)))

X_scaled <- scale(X)
head(X_scaled)

fviz_nbclust(X_scaled, kmeans, method = "wss", nstart = 25) +
  labs(title = "Metode Elbow (Within-Cluster Sum of Squares)")
fviz_nbclust(X_scaled, kmeans, method = "silhouette", nstart = 25) +
  labs(title = "Metode Average Silhouette")

set.seed(123)
km_model <- kmeans(X_scaled, centers = 3, nstart = 25)
km_model

fviz_cluster(km_model, data = X_scaled,
             palette = c("#D95F02", "#7570B3", "#1B9E77"),
             geom = c("point", "text"), repel = TRUE, labelsize = 9, ellipse.type = "convex",
             ggtheme = theme_bw(),
             main = "Hasil K-Means Clustering (K = 3) Emiten BEI")

data_saham$Cluster <- km_model$cluster
data_saham[order(data_saham$Cluster), ]
aggregate(cbind(PER, DER, ROE) ~ Cluster, data = data_saham, FUN = mean)