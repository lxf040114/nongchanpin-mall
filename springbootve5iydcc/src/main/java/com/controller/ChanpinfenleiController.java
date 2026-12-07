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

import com.entity.ChanpinfenleiEntity;
import com.entity.view.ChanpinfenleiView;

import com.service.ChanpinfenleiService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 产品分类
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-01 20:09:52
 */
@RestController
@RequestMapping("/chanpinfenlei")
public class ChanpinfenleiController {
    @Autowired
    private ChanpinfenleiService chanpinfenleiService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ChanpinfenleiEntity chanpinfenlei,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<ChanpinfenleiEntity> ew = new EntityWrapper<ChanpinfenleiEntity>();


        //查询结果
		PageUtils page = chanpinfenleiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chanpinfenlei), params), params));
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
    public R list(@RequestParam Map<String, Object> params,ChanpinfenleiEntity chanpinfenlei,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<ChanpinfenleiEntity> ew = new EntityWrapper<ChanpinfenleiEntity>();

        //查询结果
		PageUtils page = chanpinfenleiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chanpinfenlei), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ChanpinfenleiEntity chanpinfenlei){
       	EntityWrapper<ChanpinfenleiEntity> ew = new EntityWrapper<ChanpinfenleiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( chanpinfenlei, "chanpinfenlei"));
        return R.ok().put("data", chanpinfenleiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ChanpinfenleiEntity chanpinfenlei){
        EntityWrapper< ChanpinfenleiEntity> ew = new EntityWrapper< ChanpinfenleiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( chanpinfenlei, "chanpinfenlei"));
		ChanpinfenleiView chanpinfenleiView =  chanpinfenleiService.selectView(ew);
		return R.ok("查询产品分类成功").put("data", chanpinfenleiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ChanpinfenleiEntity chanpinfenlei = chanpinfenleiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(chanpinfenlei,deSens);
        return R.ok().put("data", chanpinfenlei);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ChanpinfenleiEntity chanpinfenlei = chanpinfenleiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(chanpinfenlei,deSens);
        return R.ok().put("data", chanpinfenlei);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody ChanpinfenleiEntity chanpinfenlei, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(chanpinfenleiService.selectCount(new EntityWrapper<ChanpinfenleiEntity>().eq("chanpinfenlei", chanpinfenlei.getChanpinfenlei()))>0) {
            return R.error("产品分类已存在");
        }
        //ValidatorUtils.validateEntity(chanpinfenlei);
        chanpinfenleiService.insert(chanpinfenlei);
        return R.ok().put("data",chanpinfenlei.getId());
    }

    /**
     * 前台保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody ChanpinfenleiEntity chanpinfenlei, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(chanpinfenleiService.selectCount(new EntityWrapper<ChanpinfenleiEntity>().eq("chanpinfenlei", chanpinfenlei.getChanpinfenlei()))>0) {
            return R.error("产品分类已存在");
        }
        //ValidatorUtils.validateEntity(chanpinfenlei);
        chanpinfenleiService.insert(chanpinfenlei);
        return R.ok().put("data",chanpinfenlei.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody ChanpinfenleiEntity chanpinfenlei, HttpServletRequest request){
        //ValidatorUtils.validateEntity(chanpinfenlei);
        //验证字段唯一性，否则返回错误信息
        if(chanpinfenleiService.selectCount(new EntityWrapper<ChanpinfenleiEntity>().ne("id", chanpinfenlei.getId()).eq("chanpinfenlei", chanpinfenlei.getChanpinfenlei()))>0) {
            return R.error("产品分类已存在");
        }
        //全部更新
        chanpinfenleiService.updateById(chanpinfenlei);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        chanpinfenleiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
