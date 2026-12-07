package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import com.utils.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;
import com.entity.OrdersEntity;
import com.service.OrdersService;
import com.utils.UserBasedCollaborativeFiltering;

import com.entity.NongchanpinxinxiEntity;
import com.entity.view.NongchanpinxinxiView;

import com.service.NongchanpinxinxiService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;
import com.service.StoreupService;
import com.entity.StoreupEntity;

/**
 * 农产品信息
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-01 20:09:52
 */
@RestController
@RequestMapping("/nongchanpinxinxi")
public class NongchanpinxinxiController {
    @Autowired
    private NongchanpinxinxiService nongchanpinxinxiService;

    @Autowired
    private StoreupService storeupService;

    @Autowired
    private OrdersService ordersService;








    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,NongchanpinxinxiEntity nongchanpinxinxi,
                @RequestParam(required = false) Double pricestart,
                @RequestParam(required = false) Double priceend,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("shangjia")) {
			nongchanpinxinxi.setShangjiazhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<NongchanpinxinxiEntity> ew = new EntityWrapper<NongchanpinxinxiEntity>();
        if(pricestart!=null) ew.ge("price", pricestart);
        if(priceend!=null) ew.le("price", priceend);


        //查询结果
		PageUtils page = nongchanpinxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nongchanpinxinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,NongchanpinxinxiEntity nongchanpinxinxi,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd") Date fabushijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd") Date fabushijianend,
                @RequestParam(required = false) Double onelimittimesstart,
                @RequestParam(required = false) Double onelimittimesend,
                @RequestParam(required = false) Double alllimittimesstart,
                @RequestParam(required = false) Double alllimittimesend,
                @RequestParam(required = false) Double pricestart,
                @RequestParam(required = false) Double priceend,
                @RequestParam(required = false) Double thumbsupnumstart,
                @RequestParam(required = false) Double thumbsupnumend,
                @RequestParam(required = false) Double crazilynumstart,
                @RequestParam(required = false) Double crazilynumend,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date clicktimestart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date clicktimeend,
                @RequestParam(required = false) Double clicknumstart,
                @RequestParam(required = false) Double clicknumend,
                @RequestParam(required = false) Double discussnumstart,
                @RequestParam(required = false) Double discussnumend,
                @RequestParam(required = false) Double onshelvesstart,
                @RequestParam(required = false) Double onshelvesend,
                @RequestParam(required = false) Double storeupnumstart,
                @RequestParam(required = false) Double storeupnumend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<NongchanpinxinxiEntity> ew = new EntityWrapper<NongchanpinxinxiEntity>();
        if(fabushijianstart!=null) ew.ge("fabushijian", fabushijianstart);
        if(fabushijianend!=null) ew.le("fabushijian", fabushijianend);
        if(onelimittimesstart!=null) ew.ge("onelimittimes", onelimittimesstart);
        if(onelimittimesend!=null) ew.le("onelimittimes", onelimittimesend);
        if(alllimittimesstart!=null) ew.ge("alllimittimes", alllimittimesstart);
        if(alllimittimesend!=null) ew.le("alllimittimes", alllimittimesend);
        if(pricestart!=null) ew.ge("price", pricestart);
        if(priceend!=null) ew.le("price", priceend);
        if(thumbsupnumstart!=null) ew.ge("thumbsupnum", thumbsupnumstart);
        if(thumbsupnumend!=null) ew.le("thumbsupnum", thumbsupnumend);
        if(crazilynumstart!=null) ew.ge("crazilynum", crazilynumstart);
        if(crazilynumend!=null) ew.le("crazilynum", crazilynumend);
        if(clicktimestart!=null) ew.ge("clicktime", clicktimestart);
        if(clicktimeend!=null) ew.le("clicktime", clicktimeend);
        if(clicknumstart!=null) ew.ge("clicknum", clicknumstart);
        if(clicknumend!=null) ew.le("clicknum", clicknumend);
        if(discussnumstart!=null) ew.ge("discussnum", discussnumstart);
        if(discussnumend!=null) ew.le("discussnum", discussnumend);
        if(onshelvesstart!=null) ew.ge("onshelves", onshelvesstart);
        if(onshelvesend!=null) ew.le("onshelves", onshelvesend);
        if(storeupnumstart!=null) ew.ge("storeupnum", storeupnumstart);
        if(storeupnumend!=null) ew.le("storeupnum", storeupnumend);

        //查询结果
		PageUtils page = nongchanpinxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nongchanpinxinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( NongchanpinxinxiEntity nongchanpinxinxi){
       	EntityWrapper<NongchanpinxinxiEntity> ew = new EntityWrapper<NongchanpinxinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( nongchanpinxinxi, "nongchanpinxinxi"));
        return R.ok().put("data", nongchanpinxinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(NongchanpinxinxiEntity nongchanpinxinxi){
        EntityWrapper< NongchanpinxinxiEntity> ew = new EntityWrapper< NongchanpinxinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( nongchanpinxinxi, "nongchanpinxinxi"));
		NongchanpinxinxiView nongchanpinxinxiView =  nongchanpinxinxiService.selectView(ew);
		return R.ok("查询农产品信息成功").put("data", nongchanpinxinxiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        NongchanpinxinxiEntity nongchanpinxinxi = nongchanpinxinxiService.selectById(id);
        if(null==nongchanpinxinxi.getClicknum()){
            nongchanpinxinxi.setClicknum(0);
        }
		nongchanpinxinxi.setClicknum(nongchanpinxinxi.getClicknum()+1);
		nongchanpinxinxiService.updateById(nongchanpinxinxi);
        nongchanpinxinxi = nongchanpinxinxiService.selectView(new EntityWrapper<NongchanpinxinxiEntity>().eq("id", id));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(nongchanpinxinxi,deSens);
        return R.ok().put("data", nongchanpinxinxi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        NongchanpinxinxiEntity nongchanpinxinxi = nongchanpinxinxiService.selectById(id);
        if(null==nongchanpinxinxi.getClicknum()){
            nongchanpinxinxi.setClicknum(0);
        }
		nongchanpinxinxi.setClicknum(nongchanpinxinxi.getClicknum()+1);
		nongchanpinxinxiService.updateById(nongchanpinxinxi);
        nongchanpinxinxi = nongchanpinxinxiService.selectView(new EntityWrapper<NongchanpinxinxiEntity>().eq("id", id));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(nongchanpinxinxi,deSens);
        return R.ok().put("data", nongchanpinxinxi);
    }



    /**
     * 赞或踩
     */
    @RequestMapping("/thumbsup/{id}")
    public R vote(@PathVariable("id") String id,String type){
        NongchanpinxinxiEntity nongchanpinxinxi = nongchanpinxinxiService.selectById(id);
        if(type.equals("1")) {
        	nongchanpinxinxi.setThumbsupnum(nongchanpinxinxi.getThumbsupnum()+1);
        } else {
        	nongchanpinxinxi.setCrazilynum(nongchanpinxinxi.getCrazilynum()+1);
        }
        nongchanpinxinxiService.updateById(nongchanpinxinxi);
        return R.ok("投票成功");
    }

    /**
     * 后台保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody NongchanpinxinxiEntity nongchanpinxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(nongchanpinxinxi);
        nongchanpinxinxiService.insert(nongchanpinxinxi);
        return R.ok().put("data",nongchanpinxinxi.getId());
    }

    /**
     * 前台保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody NongchanpinxinxiEntity nongchanpinxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(nongchanpinxinxi);
        nongchanpinxinxiService.insert(nongchanpinxinxi);
        return R.ok().put("data",nongchanpinxinxi.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody NongchanpinxinxiEntity nongchanpinxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(nongchanpinxinxi);
        //全部更新
        nongchanpinxinxiService.updateById(nongchanpinxinxi);
        return R.ok();
    }

    /**
     * 审核
     */
    @RequestMapping("/shBatch")
    @Transactional
    public R update(@RequestBody Long[] ids, @RequestParam String sfsh, @RequestParam String shhf){
        List<NongchanpinxinxiEntity> list = new ArrayList<NongchanpinxinxiEntity>();
        for(Long id : ids) {
            NongchanpinxinxiEntity nongchanpinxinxi = nongchanpinxinxiService.selectById(id);
            nongchanpinxinxi.setSfsh(sfsh);
            nongchanpinxinxi.setShhf(shhf);
            list.add(nongchanpinxinxi);
        }
        nongchanpinxinxiService.updateBatchById(list);
        return R.ok();
    }




    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        nongchanpinxinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

	/**
     * 前台智能排序
     */
	@IgnoreAuth
    @RequestMapping("/autoSort")
    public R autoSort(@RequestParam Map<String, Object> params,NongchanpinxinxiEntity nongchanpinxinxi, HttpServletRequest request,String pre){
        EntityWrapper<NongchanpinxinxiEntity> ew = new EntityWrapper<NongchanpinxinxiEntity>();
        ew.eq("onshelves","1");
        Map<String, Object> newMap = new HashMap<String, Object>();
        Map<String, Object> param = new HashMap<String, Object>();
        // 组装参数
		Iterator<Map.Entry<String, Object>> it = param.entrySet().iterator();
		while (it.hasNext()) {
			Map.Entry<String, Object> entry = it.next();
			String key = entry.getKey();
			String newKey = entry.getKey();
			if (pre.endsWith(".")) {
				newMap.put(pre + newKey, entry.getValue());
			} else if (StringUtils.isEmpty(pre)) {
				newMap.put(newKey, entry.getValue());
			} else {
				newMap.put(pre + "." + newKey, entry.getValue());
			}
		}
		params.put("sort", "clicknum");
        params.put("order", "desc");

		PageUtils page = nongchanpinxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nongchanpinxinxi), params), params));
        return R.ok().put("data", page);
    }


    /**
     * 训练推荐，模型名称(随机森林、NCF)
     *
     * @return
     */
    @RequestMapping("/trainRecommend")
    public R trainRecommend() throws Exception {
        Map<String, Map<String, Object>> features = new HashMap<>();
        // 1. 角色数据准备
        List yonghuList = (List) SpringContextUtils.getBeanMethod("yonghuService", "selectList", new Class[]{Wrapper.class}, new Object[]{new EntityWrapper<>()});
        if (yonghuList.isEmpty())  return R.ok("模型训练完成");
        // 用户ID字段是"id"，特征字段是专业、性别
        List<String> yonghuFields = Arrays.stream("[xingbie, nianling]".replaceAll("\\[", "").replaceAll("\\]", "").split( ",")).map(String::trim).collect(Collectors.toList());
        features.putAll(RecommendationModels.buildUserFeatures(yonghuList, "id", yonghuFields));
        // 2. 特征工程：构建用户-物品交互矩阵及特征
            // 查询订单数据
        List<OrdersEntity> interactions = ordersService.selectList(new EntityWrapper<OrdersEntity>());
        if (interactions.isEmpty()) return R.ok("模型训练完成");
        // 收藏记录中用户ID字段是"userid"，物品ID是"goodid"
        Map<String, Map<String, String>> userItemMatrix = RecommendationModels.buildUserItemMatrix(interactions, "userid", "goodid");
        // 从数据库获取购买记录数据
        // 3. 训练模型
        RecommendationModels.RandomForestModel rfModel = new RecommendationModels.RandomForestModel();
        rfModel.train(features, userItemMatrix);
        RecommendationModels.ModelStorage.saveModel("nongchanpinxinxi_random_forest_model", rfModel);
        return R.ok("模型训练完成");
    }

    /**
     * 协同算法（基于用户的协同算法：购买、收藏、关注）
     */
    @RequestMapping("/autoSort2")
    public R autoSort2(@RequestParam Map<String, Object> params,NongchanpinxinxiEntity nongchanpinxinxi, HttpServletRequest request){
        String userId = request.getSession().getAttribute("userId").toString();
        Integer limit = params.get("limit") == null ? 10 : Integer.parseInt(params.get("limit").toString());
        // 创建协同过滤对象
        UserBasedCollaborativeFiltering filter = new UserBasedCollaborativeFiltering();
        //用户行为数据
        List<UserBasedCollaborativeFiltering.UserBehavior> userBehaviors = new ArrayList<>();
        // 查询订单数据
        userBehaviors.addAll(ordersService.selectList(new EntityWrapper<>()).stream().map(order -> {
            return new UserBasedCollaborativeFiltering.UserBehavior(order.getUserid().toString(), order.getGoodid().toString());
        }).collect(Collectors.toList()));
        // 查询收藏/关注数据
        userBehaviors.addAll(storeupService.selectList(new EntityWrapper<StoreupEntity>().eq("type", 1 ).eq("tablename", "nongchanpinxinxi")).stream().map(storeup -> {
            return new UserBasedCollaborativeFiltering.UserBehavior(storeup.getUserid().toString(), storeup.getRefid().toString());
        }).collect(Collectors.toList()));
        // 查询点赞数据
        userBehaviors.addAll(storeupService.selectList(new EntityWrapper<StoreupEntity>().eq("type", 21).eq("tablename", "nongchanpinxinxi")).stream().map(storeup -> {
            return new UserBasedCollaborativeFiltering.UserBehavior(storeup.getUserid().toString(), storeup.getRefid().toString());
        }).collect(Collectors.toList()));
        // 根据物品推荐用户
        List<String> recommendations = filter.recommendItems(userBehaviors, userId, limit, true );

        // 构建用户-物品交互矩阵用于过滤已收藏物品
        Map<String, Map<String, String>> userItemMatrix = RecommendationModels.buildUserItemMatrix(userBehaviors, "userId", "itemId");
        // 结合深度学习推荐，为指定用户推荐物品
        recommendations = RecommendationModels.ModelStorage.predict("nongchanpinxinxi", userId, limit, recommendations, userItemMatrix);
        // 输出推荐结果
        System.out.println("Recommendations for " + userId + ":");
        for (String item : recommendations) {
            System.out.println(item);
        }

        EntityWrapper<NongchanpinxinxiEntity> ew = new EntityWrapper<NongchanpinxinxiEntity>();
                                                                                                        ew.eq("onshelves","1");
        if(recommendations!=null && recommendations.size()>0 && recommendations.size()>0) {
            ew.in("id", recommendations);
            ew.last("order by FIELD(id, "+String.join(",", recommendations)+")");
        }
        // 根据协同结果查询结果并返回
        PageUtils page = nongchanpinxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nongchanpinxinxi), params), params));
        List<NongchanpinxinxiEntity> pageList = (List<NongchanpinxinxiEntity>)page.getList();
        if(recommendations!=null && recommendations.size()>0 && pageList.size()<limit) {
            int toAddNum = limit-pageList.size();
            ew = new EntityWrapper<NongchanpinxinxiEntity>();
            ew.notIn("id", recommendations);
            ew.orderBy("id", false);
            ew.last("limit "+toAddNum);
            pageList.addAll(nongchanpinxinxiService.selectList(ew));
        } else if(pageList.size()>limit) {
            pageList = pageList.subList(0, limit);
        }
        page.setList(pageList);

        return R.ok().put("data", page);
    }




    /**
     * 总数量
     */
    @RequestMapping("/count")
    public R count(@RequestParam Map<String, Object> params,NongchanpinxinxiEntity nongchanpinxinxi, HttpServletRequest request){
        String tableName = request.getSession().getAttribute("tableName").toString();
        if(tableName.equals("shangjia")) {
            nongchanpinxinxi.setShangjiazhanghao((String)request.getSession().getAttribute("username"));
        }
        EntityWrapper<NongchanpinxinxiEntity> ew = new EntityWrapper<NongchanpinxinxiEntity>();
        int count = nongchanpinxinxiService.selectCount(MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, nongchanpinxinxi), params), params));
        return R.ok().put("data", count);
    }


}
