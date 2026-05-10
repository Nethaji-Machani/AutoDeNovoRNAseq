library(tximport)
library(DESeq2)
library(ggplot2)

samples <- read.table("samples.txt", header=TRUE, sep="\t")
rownames(samples) <- samples$sample

files <- file.path(samples$path, "quant.sf")
names(files) <- samples$sample

txi <- tximport(files, type="salmon", txOut=TRUE)

dds <- DESeqDataSetFromTximport(
  txi,
  colData = samples,
  design = ~ condition
)

dds <- DESeq(dds)
res <- results(dds, contrast=c("condition", "Dex", "Untreated"))

res_df <- as.data.frame(res)
res_df$transcript_id <- rownames(res_df)

dir.create("results/deg", showWarnings=FALSE, recursive=TRUE)

write.csv(res_df, "results/deg/DEG_Dex_vs_Untreated.csv", row.names=FALSE)

res_df$significance <- "Not significant"
res_df$significance[res_df$padj < 0.05 & res_df$log2FoldChange > 1] <- "Up in Dex"
res_df$significance[res_df$padj < 0.05 & res_df$log2FoldChange < -1] <- "Down in Dex"

p <- ggplot(res_df, aes(x=log2FoldChange, y=-log10(padj), color=significance)) +
  geom_point(alpha=0.6, size=1.2) +
  theme_bw() +
  labs(
    title="Volcano Plot: Dex vs Untreated",
    x="log2 Fold Change",
    y="-log10 adjusted p-value"
  )

ggsave("results/deg/volcano_Dex_vs_Untreated.png", p, width=8, height=6, dpi=300)
