library(randomForest)

# 构建随机森林模型
rf_model <- randomForest(ph ~ N + P + K, data=soil, ntree=500, mtry=2)

# 保存模型对象
saveRDS(rf_model, "results/rf_model.rds")

# 模型评估
pred <- predict(rf_model, soil)
rmse <- sqrt(mean((soil$ph - pred)^2))
r2 <- cor(soil$ph, pred)^2

print(paste("RMSE:", rmse))
print(paste("R²:", r2))

# 变量重要性
varImpPlot(rf_model)
