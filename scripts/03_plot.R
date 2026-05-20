library(ggplot2)

# 加载模型
rf_model <- readRDS("results/rf_model.rds")

# 预测结果
soil$pred_ph <- predict(rf_model, soil)
write.csv(soil, "results/ph_prediction.csv")

# 绘制预测 vs 实测散点图
ggplot(soil, aes(x=ph, y=pred_ph)) +
  geom_point(color="blue", alpha=0.6) +
  geom_abline(slope=1, intercept=0, color="red") +
  labs(x="实测 pH", y="预测 pH") +
  ggsave("results/ph_distribution.png")

# 绘制变量重要性图
png("results/ph_importance.png")
varImpPlot(rf_model)
dev.off()
