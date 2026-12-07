package com.utils;

import java.io.*;
import java.lang.reflect.Field;
import java.util.*;
import java.util.stream.Collectors;

// Weka依赖（随机森林）
import weka.classifiers.trees.RandomForest;
import weka.core.Attribute;
import weka.core.DenseInstance;
import weka.core.Instance;
import weka.core.Instances;

// DJL依赖（NCF）
import ai.djl.Model;
import ai.djl.ndarray.NDArray;
import ai.djl.ndarray.NDList;
import ai.djl.ndarray.NDManager;
import ai.djl.ndarray.types.DataType;
import ai.djl.ndarray.types.Shape;
import ai.djl.nn.Activation;
import ai.djl.nn.SequentialBlock;
import ai.djl.nn.core.Linear;
import ai.djl.training.DefaultTrainingConfig;
import ai.djl.training.GradientCollector;
import ai.djl.training.ParameterStore;
import ai.djl.training.Trainer;
import ai.djl.training.dataset.ArrayDataset;
import ai.djl.training.dataset.Batch;
import ai.djl.training.loss.Loss;
import ai.djl.training.optimizer.Optimizer;

/**
 * 推荐模型工具类（泛型+反射实现，支持任意实体类）
 * 包含：数据预处理、随机森林模型、NCF模型、模型存储工具
 */
public class RecommendationModels {

    // ======================== 泛型数据预处理方法 ========================

    /**
     * 构建用户-物品交互矩阵（支持任意交互记录实体类）
     *
     * @param <T>          交互记录类型（如收藏、点击、购买记录）
     * @param interactions 交互记录列表
     * @param userIdField  交互记录中用户ID的字段名（如"userid"）
     * @param itemIdField  交互记录中物品ID的字段名（如"refid"）
     * @return 矩阵格式：{用户ID -> {物品ID -> 交互次数}}
     */
    public static <T> Map<String, Map<String, String>> buildUserItemMatrix(
            List<T> interactions, String userIdField, String itemIdField) {
        Map<String, Map<String, String>> matrix = new HashMap<>();
        if (interactions == null || interactions.isEmpty()) {
            return matrix;
        }

        Class<?> clazz = interactions.get(0).getClass();
        try {
            // 反射获取用户ID和物品ID字段（支持私有字段）
            Field userIdFieldObj = getAccessibleField(clazz, userIdField);
            Field itemIdFieldObj = getAccessibleField(clazz, itemIdField);

            for (T record : interactions) {
                // 提取用户ID和物品ID（转为字符串避免类型问题）
                String userId = String.valueOf(userIdFieldObj.get(record));
                String itemId = String.valueOf(itemIdFieldObj.get(record));

                // 累加交互次数（如收藏次数）
                matrix.computeIfAbsent(userId, k -> new HashMap<>())
                        .put(itemId, matrix.get(userId).getOrDefault(itemId, 0+"") + 1);
            }
        } catch (Exception e) {
            throw new RuntimeException("构建用户-物品交互矩阵失败：" + e.getMessage(), e);
        }
        return matrix;
    }

    /**
     * 构建用户特征映射（支持任意用户实体类）
     *
     * @param <T>           用户实体类型（如学生、普通用户）
     * @param users         用户列表
     * @param userIdField   用户ID的字段名（如"id"）
     * @param featureFields 需要提取的特征字段名（如["zhuanye", "xingbie"]）
     * @return 特征格式：{用户ID -> {特征名 -> 特征值}}
     */
    public static <T> Map<String, Map<String, Object>> buildUserFeatures(
            List<T> users, String userIdField, List<String> featureFields) {
        Map<String, Map<String, Object>> features = new HashMap<>();
        if (users == null || users.isEmpty() || featureFields.isEmpty()) {
            return features;
        }

        Class<?> clazz = users.get(0).getClass();
        try {
            // 反射获取用户ID字段
            Field userIdFieldObj = getAccessibleField(clazz, userIdField);
            // 反射获取所有特征字段
            Map<String, Field> featureFieldMap = new HashMap<>();
            for (String fieldName : featureFields) {
                featureFieldMap.put(fieldName, getAccessibleField(clazz, fieldName));
            }

            for (T user : users) {
                // 提取用户ID（转为字符串）
                String userId = String.valueOf(userIdFieldObj.get(user));
                // 提取特征值
                Map<String, Object> userFeat = new HashMap<>();
                for (Map.Entry<String, Field> entry : featureFieldMap.entrySet()) {
                    String fieldName = entry.getKey();
                    Field field = entry.getValue();
                    userFeat.put(fieldName, field.get(user)); // 保留原始特征值类型
                }
                features.put(userId, userFeat);
            }
        } catch (Exception e) {
            throw new RuntimeException("构建用户特征失败：" + e.getMessage(), e);
        }
        return features;
    }


    // ======================== 反射工具辅助方法 ========================

    /**
     * 获取类的字段（支持私有字段）并设置为可访问
     */
    private static Field getAccessibleField(Class<?> clazz, String fieldName) throws NoSuchFieldException {
        // 从当前类开始查找字段，直到父类
        while (clazz != null) {
            try {
                Field field = clazz.getDeclaredField(fieldName);
                field.setAccessible(true); // 允许访问私有字段
                return field;
            } catch (NoSuchFieldException e) {
                clazz = clazz.getSuperclass(); // 查找父类
            }
        }
        throw new NoSuchFieldException("字段不存在：" + fieldName);
    }


    // ======================== 模型存储工具类 ========================

    public static class ModelStorage {
        private static final Map<String, Object> MODEL_CACHE = new HashMap<>();
        private static final String BASE_DIR = "models/"; // 模型存储目录

        static {
            // 初始化存储目录
            File dir = new File(BASE_DIR);
            if (!dir.exists()) {
                dir.mkdirs();
            }
        }

        /**
         * 预测
         * @param modelName
         * @param userId
         * @param limit
         * @param cfRecommendations
         * @param userItemMatrix
         * @return
         */
        public static List<String> predict(String modelName, String userId, int limit, List<String> cfRecommendations,
                                           Map<String, Map<String, String>> userItemMatrix) {
            List<String> dlRecommendations = new ArrayList<>();

            // 获取用户已交互的物品
            final Set<String> userInteractedItems = new HashSet<>();
            if (userItemMatrix != null && userItemMatrix.containsKey(userId)) {
                userInteractedItems.addAll(userItemMatrix.get(userId).keySet());
            }

            if (ModelStorage.hasModel(modelName+"_ncf_model")) {
                NCFModel ncfModel = (NCFModel) ModelStorage.getModel(modelName+"_ncf_model");
                dlRecommendations = ncfModel.predict(userId, limit * 2); // 获取更多候选结果
            }
            if (ModelStorage.hasModel(modelName+"_random_forest_model")) {
                RandomForestModel rfModel = (RandomForestModel) ModelStorage.getModel(modelName+"_random_forest_model");
                dlRecommendations = rfModel.predict(userId, limit * 2); // 获取更多候选结果
            }

            // 结果合并与排序（加权融合策略）
            Map<String, Double> itemScores = new HashMap<>();

            // 协同过滤结果加权（权重0.4）
            for (int i = 0; i < cfRecommendations.size(); i++) {
                String itemId = cfRecommendations.get(i);
                double score = (cfRecommendations.size() - i) * 0.4 / cfRecommendations.size();
                itemScores.put(itemId, itemScores.getOrDefault(itemId, 0.0) + score);
            }

            // 深度学习结果加权（权重0.6）
            for (int i = 0; i < dlRecommendations.size(); i++) {
                String itemId = dlRecommendations.get(i);
                double score = (dlRecommendations.size() - i) * 0.6 / dlRecommendations.size();
                itemScores.put(itemId, itemScores.getOrDefault(itemId, 0.0) + score);
            }

            // 过滤掉用户已经交互过的物品并返回结果
            return itemScores.entrySet().stream()
                    .filter(entry -> !userInteractedItems.contains(entry.getKey())) // 过滤已交互物品
                    .sorted(Map.Entry.<String, Double>comparingByValue().reversed())
                    .limit(limit)
                    .map(Map.Entry::getKey)
                    .collect(Collectors.toList());
        }


        /**
         * 保存模型到本地文件并缓存
         *
         * @param modelName 模型名称（唯一标识）
         * @param model     模型对象（需实现Serializable）
         */
        public static void saveModel(String modelName, Object model) {
            if (!(model instanceof Serializable)) {
                throw new IllegalArgumentException("模型必须实现Serializable接口");
            }
            String filePath = BASE_DIR + modelName + ".ser";
            try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(filePath))) {
                oos.writeObject(model);
                MODEL_CACHE.put(modelName, model); // 写入内存缓存
            } catch (IOException e) {
                throw new RuntimeException("模型保存失败：" + modelName, e);
            }
        }

        /**
         * 加载模型（优先从缓存读取）
         *
         * @param modelName 模型名称
         * @return 模型对象（需强转使用）
         */
        public static Object getModel(String modelName) {
            // 先查缓存
            if (MODEL_CACHE.containsKey(modelName)) {
                return MODEL_CACHE.get(modelName);
            }
            // 缓存无则从文件加载
            String filePath = BASE_DIR + modelName + ".ser";
            File modelFile = new File(filePath);
            if (!modelFile.exists()) {
                return null;
            }
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(filePath))) {
                Object model = ois.readObject();
                MODEL_CACHE.put(modelName, model); // 更新缓存
                return model;
            } catch (Exception e) {
                throw new RuntimeException("模型加载失败：" + modelName, e);
            }
        }

        /**
         * 检查模型是否存在
         */
        public static boolean hasModel(String modelName) {
            return MODEL_CACHE.containsKey(modelName)
                    || new File(BASE_DIR + modelName + ".ser").exists();
        }

        /**
         * 清除内存缓存（模型更新后调用）
         */
        public static void clearCache() {
            MODEL_CACHE.clear();
        }
    }


    // ======================== 随机森林推荐模型 ========================

    public static class RandomForestModel implements Serializable {
        private static final long serialVersionUID = 1L;
        private RandomForest forest; // Weka随机森林实例
        private List<String> allItemIds; // 所有物品ID列表
        private Map<String, Map<String, Object>> userFeatures; // 用户特征映射
        private List<String> featureNames; // 特征名称列表（用于构建输入）

        /**
         * 训练随机森林模型
         *
         * @param userFeatures   用户特征（buildUserFeatures的输出）
         * @param userItemMatrix 用户-物品交互矩阵（buildUserItemMatrix的输出）
         */
        public void train(Map<String, Map<String, Object>> userFeatures,
                          Map<String, Map<String, String>> userItemMatrix) {
            this.userFeatures = userFeatures;

            // 提取所有物品ID
            Set<String> itemIdSet = new HashSet<>();
            userItemMatrix.values().forEach(itemMap -> itemIdSet.addAll(itemMap.keySet()));
            this.allItemIds = new ArrayList<>(itemIdSet);

            // 提取特征名称（在构建训练数据之前）
            if (!userFeatures.isEmpty()) {
                Map<String, Object> sampleFeat = userFeatures.values().iterator().next();
                this.featureNames = new ArrayList<>(sampleFeat.keySet());
                // 添加itemId特征名
                this.featureNames.add("itemId");
            } else {
                this.featureNames = new ArrayList<>();
            }

            try {
                // 构建训练数据集（含正负样本）
                Instances trainingData = buildTrainingInstances(userFeatures, userItemMatrix);

                // 初始化并训练随机森林（Weka 3.8.5兼容）
                forest = new RandomForest();
                //forest.setNTrees(100); // 设置树数量（注意方法名是setNTrees）
                forest.buildClassifier(trainingData);
            } catch (Exception e) {
                throw new RuntimeException("随机森林训练失败", e);
            }
        }


        /**
         * 为指定用户推荐物品
         *
         * @param userId 用户ID
         * @param limit  推荐数量
         * @return 物品ID列表（按推荐分数降序）
         */
        public List<String> predict(String userId, int limit) {
            if (forest == null || !userFeatures.containsKey(userId)) {
                return Collections.emptyList();
            }

            Map<String, Double> itemScores = new HashMap<>();
            Map<String, Object> userFeat = userFeatures.get(userId);

            // 计算所有物品的推荐分数
            for (String itemId : allItemIds) {
                try {
                    Instance instance = buildInstance(userFeat, itemId);
                    double score = forest.classifyInstance(instance); // 预测交互概率
                    itemScores.put(itemId, score);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

            // 按分数排序并取前N
            return itemScores.entrySet().stream()
                    .sorted(Map.Entry.<String, Double>comparingByValue().reversed())
                    .limit(limit)
                    .map(Map.Entry::getKey)
                    .collect(Collectors.toList());
        }

        /**
         * 构建Weka训练数据集（含正负样本）
         */
        private Instances buildTrainingInstances(Map<String, Map<String, Object>> userFeatures,
                                                 Map<String, Map<String, String>> userItemMatrix) {
            // 定义特征属性
            ArrayList<Attribute> attributes = new ArrayList<>();

            // 添加用户特征属性（如专业、性别）
            if (!userFeatures.isEmpty() && featureNames != null) {
                for (String featName : featureNames) {
                    if (!featName.equals("itemId")) {
                        attributes.add(new Attribute(featName));
                    }
                }
            }

            // 添加物品ID属性
            attributes.add(new Attribute("itemId"));

            // 添加标签属性（1=交互，0=未交互）
            List<String> classLabels = Arrays.asList("0", "1");
            attributes.add(new Attribute("label", classLabels));

            // 初始化数据集
            Instances instances = new Instances("user_item_data", attributes, 0);
            instances.setClassIndex(attributes.size() - 1); // 最后一列为标签

            // 添加正样本（用户已交互的物品）
            for (Map.Entry<String, Map<String, String>> userEntry : userItemMatrix.entrySet()) {
                String userId = userEntry.getKey();
                Map<String, String> itemMap = userEntry.getValue();
                Map<String, Object> userFeat = userFeatures.get(userId);

                // 增加空值检查
                if (userFeat == null || userFeat.isEmpty()) continue;

                for (String itemId : itemMap.keySet()) {
                    Instance instance = buildInstance(userFeat, itemId, instances);
                    instance.setClassValue("1");
                    instances.add(instance);
                }
            }

            // 添加负样本（数量与正样本相当）
            int positiveCount = instances.size();
            int negativeCount = 0;
            Random random = new Random();
            for (Map.Entry<String, Map<String, String>> userEntry : userItemMatrix.entrySet()) {
                String userId = userEntry.getKey();
                Map<String, String> interactedItems = userEntry.getValue();
                Map<String, Object> userFeat = userFeatures.get(userId);

                // 增加空值检查
                if (userFeat == null || userFeat.isEmpty()) continue;

                int maxAttempts = allItemIds.size() * 10; // 最大尝试次数
                int attempts = 0;
                while (negativeCount < positiveCount && attempts < maxAttempts) {
                    String randomItemId = allItemIds.get(random.nextInt(allItemIds.size()));
                    attempts++;
                    if (!interactedItems.containsKey(randomItemId)) {
                        Instance instance = buildInstance(userFeat, randomItemId, instances);
                        instance.setClassValue("0");
                        instances.add(instance);
                        negativeCount++;
                        break;
                    }
                }

            }

            return instances;
        }

        /**
         * 构建单条数据的Instance（用户特征+物品ID）
         */
        /**
         * 构建单条数据的Instance（用户特征+物品ID）
         */
        private Instance buildInstance(Map<String, Object> userFeat, String itemId) {
            // 添加空值检查
            if (userFeat == null || featureNames == null) {
                throw new IllegalArgumentException("userFeat and featureNames cannot be null");
            }

            // 创建属性列表（与训练时保持一致）
            ArrayList<Attribute> attributes = new ArrayList<>();
            for (String featName : featureNames) {
                if (!featName.equals("itemId")) {
                    attributes.add(new Attribute(featName));
                }
            }
            attributes.add(new Attribute("itemId"));

            List<String> classLabels = Arrays.asList("0", "1");
            attributes.add(new Attribute("label", classLabels));

            // 创建数据集结构
            Instances dataset = new Instances("temp", attributes, 0);
            dataset.setClassIndex(attributes.size() - 1); // 设置类索引

            // 创建实例
            Instance instance = new DenseInstance(attributes.size());
            instance.setDataset(dataset);

            int index = 0;
            for (String featName : featureNames) {
                if (featName.equals("itemId")) continue;

                Object value = userFeat.get(featName);
                if (value == null) {
                    instance.setValue(index, 0.0);
                } else if (value instanceof String) {
                    instance.setValue(index, ((String) value).hashCode());
                } else if (value instanceof Number) {
                    instance.setValue(index, ((Number) value).doubleValue());
                } else {
                    instance.setValue(index, 0.0);
                }
                index++;
            }

            // 设置itemId
            instance.setValue(index, itemId.hashCode());

            return instance;
        }


        /**
         * 构建单条数据的Instance（用户特征+物品ID），带数据集结构
         */
        private Instance buildInstance(Map<String, Object> userFeat, String itemId, Instances dataset) {
            // 添加空值检查
            if (userFeat == null || featureNames == null) {
                throw new IllegalArgumentException("userFeat and featureNames cannot be null");
            }

            Instance instance = new DenseInstance(dataset.numAttributes());
            instance.setDataset(dataset);

            int index = 0;
            for (String featName : featureNames) {
                if (featName.equals("itemId")) continue;

                Object value = userFeat.get(featName);
                if (value == null) {
                    // 处理null值情况
                    instance.setValue(index, 0.0); // 或者使用其他默认值
                } else if (value instanceof String) {
                    instance.setValue(index, ((String) value).hashCode());
                } else if (value instanceof Number) {
                    instance.setValue(index, ((Number) value).doubleValue());
                } else {
                    // 处理其他类型或抛出异常
                    instance.setValue(index, 0.0);
                }
                index++;
            }

            // 设置itemId
            instance.setValue(index, itemId.hashCode());

            return instance;
        }

    }


    // ======================== NCF（神经协同过滤）模型 ========================

    public static class NCFModel implements Serializable {
        private static final long serialVersionUID = 1L;
        private transient Model djlModel; // DJL模型
        private List<String> allItemIds; // 所有物品ID
        private Map<String, Map<String, Object>> userFeatures; // 用户特征
        private int inputSize; // 输入特征维度
        private double[] mean; // 标准化均值
        private double[] std;  // 标准化标准差

        /**
         * 训练NCF模型（DJL版本）
         *
         * @param userItemMatrix 用户-物品交互矩阵
         * @param userFeatures   用户特征
         * @param epochs         训练迭代次数
         * @param learningRate   学习率
         */
        public void train(Map<String, Map<String, String>> userItemMatrix, Map<String, Map<String, Object>> userFeatures, int epochs, double learningRate) {
            this.userFeatures = userFeatures;

            // 提取所有物品ID
            Set<String> itemIdSet = new HashSet<>();
            userItemMatrix.values().forEach(itemMap -> itemIdSet.addAll(itemMap.keySet()));
            this.allItemIds = new ArrayList<>(itemIdSet);

            try {
                // 构建训练数据集
                double[][] featuresData = buildTrainingFeatures(userItemMatrix, userFeatures);
                double[][] labelsData = buildTrainingLabels(userItemMatrix, userFeatures);
                this.inputSize = featuresData[0].length;

                // 数据标准化
                normalizeData(featuresData);

                // 使用DJL构建神经网络
                djlModel = Model.newInstance("NCF");

                // 定义网络结构
                SequentialBlock block = new SequentialBlock();
                block.add(Linear.builder().setUnits(64).build()).add(Activation.reluBlock()).add(Linear.builder().setUnits(32).build()).add(Activation.reluBlock()).add(Linear.builder().setUnits(1).build()).add(Activation.sigmoidBlock());

                djlModel.setBlock(block);

                // 获取训练器
                DefaultTrainingConfig config = new DefaultTrainingConfig(Loss.l2Loss()).optOptimizer(Optimizer.adam().optLearningRateTracker(ai.djl.training.tracker.Tracker.fixed((float) learningRate)).build());
                try (Trainer trainer = djlModel.newTrainer(config)) {
                    // 初始化模型
                    trainer.initialize(new Shape(1, inputSize));

                    // 转换数据为DJL格式
                    try (NDManager manager = NDManager.newBaseManager()) {
                        // 明确设置数据类型为Float32
                        NDArray featuresArray = manager.create(featuresData).toType(DataType.FLOAT32, false);
                        NDArray labelsArray = manager.create(labelsData).toType(DataType.FLOAT32, false);

                        // 创建数据集
                        ArrayDataset dataset = new ArrayDataset.Builder()
                                .setData(featuresArray)
                                .optLabels(labelsArray)
                                .setSampling(32, false)
                                .build();
                        // 训练模型
                        for (int epoch = 0; epoch < epochs; epoch++) {
                            // 手动迭代批次
                            for (Batch batch : dataset.getData(manager)) {
                                try (GradientCollector gc = trainer.newGradientCollector()) {
                                    NDList logits = trainer.forward(batch.getData());
                                    // 直接使用返回的NDArray，不需要强制转换
                                    NDArray loss = trainer.getLoss().evaluate(batch.getLabels(), logits);
                                    gc.backward(loss);
                                }
                                trainer.step();
                                batch.close();
                            }
                        }
                    }
                }
            } catch (Exception e) {
                throw new RuntimeException("NCF模型训练失败", e);
            }
        }


        /**
         * 为用户推荐物品
         *
         * @param userId 用户ID
         * @param limit  推荐数量
         * @return 物品ID列表（按推荐分数降序）
         */
        public List<String> predict(String userId, int limit) {
            if (djlModel == null || !userFeatures.containsKey(userId)) {
                return Collections.emptyList();
            }

            Map<String, Double> itemScores = new HashMap<>();
            Map<String, Object> userFeat = userFeatures.get(userId);

            // 计算所有物品的推荐分数
            for (String itemId : allItemIds) {
                try {
                    double[] inputVector = buildInputVector(userFeat, itemId);
                    normalizeVector(inputVector); // 标准化输入

                    // 使用DJL进行预测
                    try (NDManager manager = NDManager.newBaseManager()) {
                        NDArray array = manager.create(inputVector).reshape(1, -1);

                        // 执行推理
                        try (Trainer trainer = djlModel.newTrainer(new DefaultTrainingConfig(Loss.l2Loss()))) {
                            NDArray output = djlModel.getBlock().forward((ParameterStore) trainer.getManager(), new ai.djl.ndarray.NDList(array), true).singletonOrThrow();
                            double score = output.getFloat(0);
                            itemScores.put(itemId, score);
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

            // 按分数排序并取前N
            return itemScores.entrySet().stream().sorted(Map.Entry.<String, Double>comparingByValue().reversed()).limit(limit).map(Map.Entry::getKey).collect(Collectors.toList());
        }

        /**
         * 构建训练特征数据
         */
        private double[][] buildTrainingFeatures(Map<String, Map<String, String>> userItemMatrix, Map<String, Map<String, Object>> userFeatures) {
            List<double[]> featuresList = new ArrayList<>();
            Random random = new Random();

            // 添加正样本（用户已交互的物品）
            for (Map.Entry<String, Map<String, String>> userEntry : userItemMatrix.entrySet()) {
                String userId = userEntry.getKey();
                Map<String, String> itemMap = userEntry.getValue();
                Map<String, Object> userFeat = userFeatures.get(userId);

                if (userFeat == null) continue;

                for (String itemId : itemMap.keySet()) {
                    featuresList.add(buildInputVector(userFeat, itemId));
                }
            }

            // 添加负样本（数量与正样本相当）
            int positiveCount = featuresList.size();
            int negativeCount = 0;
            for (Map.Entry<String, Map<String, String>> userEntry : userItemMatrix.entrySet()) {
                String userId = userEntry.getKey();
                Map<String, String> interactedItems = userEntry.getValue();
                Map<String, Object> userFeat = userFeatures.get(userId);

                if (userFeat == null) continue;

                int maxAttempts = allItemIds.size() * 10; // 最大尝试次数
                int attempts = 0;
                while (negativeCount < positiveCount && attempts < maxAttempts) {
                    String randomItemId = allItemIds.get(random.nextInt(allItemIds.size()));
                    attempts++;
                    if (!interactedItems.containsKey(randomItemId)) {
                        featuresList.add(buildInputVector(userFeat, randomItemId));
                        negativeCount++;
                    }
                }
            }

            return featuresList.toArray(new double[0][]);
        }

        /**
         * 构建训练标签数据
         */
        private double[][] buildTrainingLabels(Map<String, Map<String, String>> userItemMatrix, Map<String, Map<String, Object>> userFeatures) {
            List<double[]> labelsList = new ArrayList<>();
            Random random = new Random();

            // 添加正样本标签
            for (Map.Entry<String, Map<String, String>> userEntry : userItemMatrix.entrySet()) {
                String userId = userEntry.getKey();
                Map<String, String> itemMap = userEntry.getValue();
                Map<String, Object> userFeat = userFeatures.get(userId);

                if (userFeat == null) continue;

                for (String itemId : itemMap.keySet()) {
                    labelsList.add(new double[]{1.0}); // 正样本标签
                }
            }

            // 添加负样本标签
            int positiveCount = labelsList.size();
            int negativeCount = 0;
            for (Map.Entry<String, Map<String, String>> userEntry : userItemMatrix.entrySet()) {
                String userId = userEntry.getKey();
                Map<String, String> interactedItems = userEntry.getValue();
                Map<String, Object> userFeat = userFeatures.get(userId);

                if (userFeat == null) continue;

                int maxAttempts = allItemIds.size() * 10; // 最大尝试次数
                int attempts = 0;
                while (negativeCount < positiveCount && attempts < maxAttempts) {
                    String randomItemId = allItemIds.get(random.nextInt(allItemIds.size()));
                    attempts++;
                    if (!interactedItems.containsKey(randomItemId)) {
                        labelsList.add(new double[]{0.0}); // 负样本标签
                        negativeCount++;
                    }
                }
            }

            return labelsList.toArray(new double[0][]);
        }

        /**
         * 构建用户-物品特征向量（输入模型的特征）
         */
        private double[] buildInputVector(Map<String, Object> userFeat, String itemId) {
            List<Double> values = new ArrayList<>();

            // 添加用户特征
            for (Object value : userFeat.values()) {
                if (value instanceof String) {
                    values.add((double) ((String) value).hashCode()); // 字符串转哈希
                } else if (value instanceof Number) {
                    values.add(((Number) value).doubleValue()); // 数值直接使用
                } else {
                    values.add(0.0); // 未知类型默认0
                }
            }

            // 添加物品特征（物品ID哈希值）
            values.add((double) itemId.hashCode());

            // 转换为double数组
            double[] input = new double[values.size()];
            for (int i = 0; i < input.length; i++) {
                input[i] = values.get(i);
            }
            return input;
        }

        /**
         * 数据标准化（计算均值和标准差）
         */
        private void normalizeData(double[][] data) {
            int features = data[0].length;
            mean = new double[features];
            std = new double[features];

            // 计算均值
            for (int j = 0; j < features; j++) {
                double sum = 0;
                for (int i = 0; i < data.length; i++) {
                    sum += data[i][j];
                }
                mean[j] = sum / data.length;
            }

            // 计算标准差
            for (int j = 0; j < features; j++) {
                double sum = 0;
                for (int i = 0; i < data.length; i++) {
                    double diff = data[i][j] - mean[j];
                    sum += diff * diff;
                }
                std[j] = Math.sqrt(sum / data.length);
                if (std[j] == 0) std[j] = 1; // 避免除零
            }

            // 应用标准化
            for (int i = 0; i < data.length; i++) {
                for (int j = 0; j < features; j++) {
                    data[i][j] = (data[i][j] - mean[j]) / std[j];
                }
            }
        }

        /**
         * 对单个向量进行标准化
         */
        private void normalizeVector(double[] vector) {
            for (int j = 0; j < vector.length; j++) {
                vector[j] = (vector[j] - mean[j]) / std[j];
            }
        }
    }
}
