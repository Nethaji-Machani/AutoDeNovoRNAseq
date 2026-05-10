library(ggplot2)

s1 <- read.table("results/salmon_quant/quant.sf", header=TRUE, sep="\t")
s2 <- read.table("results/salmon_quant_S2/quant.sf", header=TRUE, sep="\t")

merged <- merge(
  s1[, c("Name", "TPM", "NumReads")],
  s2[, c("Name", "TPM", "NumReads")],
  by="Name",
  suffixes=c("_Untreated", "_Dex")
)

merged$log2FC_TPM <- log2((merged$TPM_Dex + 1) / (merged$TPM_Untreated + 1))

merged$regulation <- "No major change"
merged$regulation[merged$log2FC_TPM >= 1] <- "Up in Dex"
merged$regulation[merged$log2FC_TPM <= -1] <- "Down in Dex"

dir.create("results/deg", showWarnings=FALSE, recursive=TRUE)

write.csv(merged, "results/deg/exploratory_DEG_TPM_Dex_vs_Untreated.csv", row.names=FALSE)

p <- ggplot(merged, aes(x=log2FC_TPM, fill=regulation)) +
  geom_histogram(bins=80, alpha=0.8) +
  theme_bw() +
  labs(
    title="Exploratory Expression Change: Dex vs Untreated",
    x="log2 Fold Change based on TPM",
    y="Number of transcripts"
  )

ggsave("results/deg/exploratory_log2FC_histogram.png", p, width=8, height=6, dpi=300)

top_up <- merged[order(-merged$log2FC_TPM), ][1:50, ]
top_down <- merged[order(merged$log2FC_TPM), ][1:50, ]

write.csv(top_up, "results/deg/top50_up_in_Dex.csv", row.names=FALSE)
write.csv(top_down, "results/deg/top50_down_in_Dex.csv", row.names=FALSE)

cat("Exploratory expression comparison completed\n")
cat("Total transcripts:", nrow(merged), "\n")
cat("Up in Dex (log2FC >= 1):", sum(merged$log2FC_TPM >= 1), "\n")
cat("Down in Dex (log2FC <= -1):", sum(merged$log2FC_TPM <= -1), "\n")
