# 数据清洗与整合（01_clean.R）

# 导入数据
soil <- read.csv("dataraw/soil_data.csv")

# 剔除缺失值
soil <- na.omit(soil)

# 基本统计描述
summary(soil)

# 设置随机种子保证复现性
set.seed(123)
