  

<template>
<view class="content">
	<view :style='{"minHeight":"100vh","width":"100%","padding":"40rpx","position":"relative","background":"#ecf6fa","height":"auto"}' v-if="showType==1">
		<form :style='{"width":"100%","padding":"0 0 48rpx","background":"none","display":"block","height":"auto"}' class="app-update-pv">


















































			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品名称</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.chanpinmingcheng" v-model="ruleForm.chanpinmingcheng" placeholder="产品名称"  type="text"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class=" select">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品类型</view>
				<picker :disabled="ro.chanpinleixing" :style='{"width":"100%","flex":"1","height":"auto"}' @change="chanpinleixingChange1" :value="chanpinleixingIndex" :range="chanpinleixingOptions">
					<view :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","color":"#23baf7","borderRadius":"8rpx","background":"#fff","width":"100%","lineHeight":"80rpx","fontSize":"28rpx"}' class="uni-input">{{ruleForm.chanpinleixing?ruleForm.chanpinleixing:"请选择产品类型"}}</view>
				</picker>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class=" select">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品分类</view>
				<picker :disabled="ro.chanpinfenlei" :style='{"width":"100%","flex":"1","height":"auto"}' @change="chanpinfenleiChange" :value="chanpinfenleiIndex" :range="chanpinfenleiOptions">
					<view :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","color":"#23baf7","borderRadius":"8rpx","background":"#fff","width":"100%","lineHeight":"80rpx","fontSize":"28rpx"}' class="uni-input">{{ruleForm.chanpinfenlei?ruleForm.chanpinfenlei:"请选择产品分类"}}</view>
				</picker>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="" @tap="chanpintupianTap">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品图片</view>
				<image :style='{"width":"80rpx","borderRadius":"100%","objectFit":"cover","display":"block","height":"80rpx"}' class="avator" v-if="ruleForm.chanpintupian" :src="baseUrl+ruleForm.chanpintupian.split(',')[0]" mode="aspectFill"></image>
				<image :style='{"width":"80rpx","borderRadius":"100%","objectFit":"cover","display":"block","height":"80rpx"}' class="avator" v-else src="../../static/gen/upload.png" mode="aspectFill"></image>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品产地</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.chanpinchandi" v-model="ruleForm.chanpinchandi" placeholder="产品产地"  type="text"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品规格</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.chanpinguige" v-model="ruleForm.chanpinguige" placeholder="产品规格"  type="text"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">发布时间</view>
				<input :disabled="ro.fabushijian" :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.fabushijian" placeholder="发布时间" @tap="toggleTab('fabushijian')"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">营养成分</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.yingyangchengfen" v-model="ruleForm.yingyangchengfen" placeholder="营养成分"  type="text"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">保质期</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.baozhiqi" v-model="ruleForm.baozhiqi" placeholder="保质期"  type="text"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">外观特征</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.waiguantezheng" v-model="ruleForm.waiguantezheng" placeholder="外观特征"  type="text"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">单限</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.onelimittimes" v-model="ruleForm.onelimittimes" placeholder="单限" type="number" @input="numberChange"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">库存</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.alllimittimes" v-model="ruleForm.alllimittimes" placeholder="库存" type="number" @input="numberChange"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">价格</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.price" v-model="ruleForm.price" placeholder="价格" type="digit" @input="numberChange"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">商家账号</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.shangjiazhanghao" v-model="ruleForm.shangjiazhanghao" placeholder="商家账号"  type="text"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">商家名称</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.shangjiamingcheng" v-model="ruleForm.shangjiamingcheng" placeholder="商家名称"  type="text"></input>
			</view>
                         
			<view :style='{"padding":"10rpx 20rpx 10rpx 20rpx","margin":"0","borderColor":"#cccccc","borderRadius":"8rpx","borderWidth":"0 0 0px 0","background":"#fff","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","color":"#333","fontWeight":"600"}' class="title">产品描述</view>
				<xia-editor ref="chanpinmiaoshu" :style='{"minHeight":"300rpx","border":"0px solid #efefef","width":"100%","height":"auto"}' v-model="ruleForm.chanpinmiaoshu" placeholder="产品描述" @editorChange="chanpinmiaoshuChange"></xia-editor>
			</view>
			
			<view :style='{"width":"100%","margin":"40rpx 0","justifyContent":"center","display":"flex","height":"auto"}' class="btn" >
				<button :style='{"border":"0","padding":"0","margin":"0 40rpx 0 0","color":"rgb(255, 255, 255)","borderRadius":"8rpx","background":"#23baf7","width":"250rpx","lineHeight":"80rpx","fontSize":"32rpx","height":"80rpx"}' @tap="onSubmitTap" class="bg-red">提交</button>
			</view>
		</form>

		<w-picker  mode="date" step="1" :current="false" :hasSecond="false" @confirm="fabushijianConfirm" ref="fabushijian" themeColor="#333333"></w-picker>
		<w-picker  mode="dateTime" step="1" :current="false" :hasSecond="false" @confirm="clicktimeConfirm" ref="clicktime" themeColor="#333333"></w-picker>
	</view>
</view>
</template>

<script>
	import wPicker from "@/components/w-picker/w-picker.vue";
	import xiaEditor from '@/components/xia-editor/xia-editor';
	import multipleSelect from "@/components/momo-multipleSelect/momo-multipleSelect";
	export default {
		data() {
			return {
				cross:'',
				ruleForm: {
				chanpinmingcheng: '',
				chanpinleixing: '',
				chanpinfenlei: '',
				chanpintupian: '',
				chanpinchandi: '',
				chanpinguige: '',
				fabushijian: '',
				yingyangchengfen: '',
				baozhiqi: '',
				waiguantezheng: '',
				onelimittimes: '',
				alllimittimes: '',
				price: '',
				chanpinmiaoshu: '',
				shangjiazhanghao: '',
				shangjiamingcheng: '',
				shhf: '',
				discussnum: '',
				onshelves: '',
				storeupnum: '',
				},
				chanpinleixingOptions: [],
				chanpinleixingIndex: 0,
				chanpinfenleiOptions: [],
				chanpinfenleiIndex: 0,
				// 登录用户信息
				user: {},
				ro:{
				   chanpinmingcheng : false,
				   chanpinleixing : false,
				   chanpinfenlei : false,
				   chanpintupian : false,
				   chanpinchandi : false,
				   chanpinguige : false,
				   fabushijian : false,
				   yingyangchengfen : false,
				   baozhiqi : false,
				   waiguantezheng : false,
				   onelimittimes : false,
				   alllimittimes : false,
				   price : false,
				   chanpinmiaoshu : false,
				   shangjiazhanghao : false,
				   shangjiamingcheng : false,
				   sfsh : false,
				   shhf : false,
				   thumbsupnum : false,
				   crazilynum : false,
				   clicktime : false,
				   clicknum : false,
				   discussnum : false,
				   onshelves : false,
				   storeupnum : false,
				},
				virtualPay: false,
				showType: 1,
			}
		},
		components: {
			wPicker,
			xiaEditor,
			multipleSelect,
		},
		computed: {
			baseUrl() {
				return this.$base.url;
			},
			sessionForm() {
				return uni.getStorageSync("appUserid")?JSON.parse(uni.getStorageSync('userSession')):{}
			},



		},
		async onLoad(options) {
			if(options.virtualPay){
				this.virtualPay = true
			}
			this.ruleForm.fabushijian = this.$utils.getCurDate();
			let table = uni.getStorageSync("nowTable");
			// 获取用户信息
			let res = await this.$api.session(table);
			this.user = res.data;
			
			// ss读取
			this.ruleForm.shangjiazhanghao = this.user.shangjiazhanghao
			this.ro.shangjiazhanghao = true;
			this.ruleForm.shangjiamingcheng = this.user.shangjiamingcheng
			this.ro.shangjiamingcheng = true;

			// 跨表
			this.cross = options.cross;
			if(options.cross){
				var obj = uni.getStorageSync('crossObj');
				for (var o in obj){
					if(o=='chanpinmingcheng'){
						this.ruleForm.chanpinmingcheng = obj[o];
						this.ro.chanpinmingcheng = true;
						continue;
					}
					if(o=='chanpinleixing'){
						this.ruleForm.chanpinleixing = obj[o];
						for(let x in this.chanpinleixingOptions) {
							if(this.chanpinleixingOptions[x] == this.ruleForm.chanpinleixing) {
								this.chanpinleixingIndex = Number(x)
							}
						}
						this.ro.chanpinleixing = true;
						continue;
					}
					if(o=='chanpinfenlei'){
						this.ruleForm.chanpinfenlei = obj[o];
						for(let x in this.chanpinfenleiOptions) {
							if(this.chanpinfenleiOptions[x] == this.ruleForm.chanpinfenlei) {
								this.chanpinfenleiIndex = Number(x)
							}
						}
						this.ro.chanpinfenlei = true;
						continue;
					}
					if(o=='chanpintupian'){
						this.ruleForm.chanpintupian = obj[o].split(",")[0];
						this.ro.chanpintupian = true;
						continue;
					}
					if(o=='chanpinchandi'){
						this.ruleForm.chanpinchandi = obj[o];
						this.ro.chanpinchandi = true;
						continue;
					}
					if(o=='chanpinguige'){
						this.ruleForm.chanpinguige = obj[o];
						this.ro.chanpinguige = true;
						continue;
					}
					if(o=='fabushijian'){
						this.ruleForm.fabushijian = obj[o];
						this.ro.fabushijian = true;
						continue;
					}
					if(o=='yingyangchengfen'){
						this.ruleForm.yingyangchengfen = obj[o];
						this.ro.yingyangchengfen = true;
						continue;
					}
					if(o=='baozhiqi'){
						this.ruleForm.baozhiqi = obj[o];
						this.ro.baozhiqi = true;
						continue;
					}
					if(o=='waiguantezheng'){
						this.ruleForm.waiguantezheng = obj[o];
						this.ro.waiguantezheng = true;
						continue;
					}
					if(o=='onelimittimes'){
						this.ruleForm.onelimittimes = obj[o];
						this.ro.onelimittimes = true;
						continue;
					}
					if(o=='alllimittimes'){
						this.ruleForm.alllimittimes = obj[o];
						this.ro.alllimittimes = true;
						continue;
					}
					if(o=='price'){
						this.ruleForm.price = obj[o];
						this.ro.price = true;
						continue;
					}
					if(o=='chanpinmiaoshu'){
						this.ruleForm.chanpinmiaoshu = obj[o];
						this.ro.chanpinmiaoshu = true;
						continue;
					}
					if(o=='shangjiazhanghao'){
						this.ruleForm.shangjiazhanghao = obj[o];
						this.ro.shangjiazhanghao = true;
						continue;
					}
					if(o=='shangjiamingcheng'){
						this.ruleForm.shangjiamingcheng = obj[o];
						this.ro.shangjiamingcheng = true;
						continue;
					}
					if(o=='thumbsupnum'){
						this.ruleForm.thumbsupnum = obj[o];
						this.ro.thumbsupnum = true;
						continue;
					}
					if(o=='crazilynum'){
						this.ruleForm.crazilynum = obj[o];
						this.ro.crazilynum = true;
						continue;
					}
					if(o=='clicktime'){
						this.ruleForm.clicktime = obj[o];
						this.ro.clicktime = true;
						continue;
					}
					if(o=='clicknum'){
						this.ruleForm.clicknum = obj[o];
						this.ro.clicknum = true;
						continue;
					}
					if(o=='discussnum'){
						this.ruleForm.discussnum = obj[o];
						this.ro.discussnum = true;
						continue;
					}
					if(o=='onshelves'){
						this.ruleForm.onshelves = obj[o];
						this.ro.onshelves = true;
						continue;
					}
					if(o=='storeupnum'){
						this.ruleForm.storeupnum = obj[o];
						this.ro.storeupnum = true;
						continue;
					}
				}
			}

			var chanpinleixingRefParams = {}
			// 下拉框
			res = await this.$api.option(`chanpinleixing`,`chanpinleixing`,chanpinleixingRefParams);
			this.chanpinleixingOptions = res.data;
			this.chanpinleixingOptions.unshift("请选择产品类型");
			if(this.ruleForm.chanpinleixing) {
				for(let x in this.chanpinleixingOptions) {
					if(this.chanpinleixingOptions[x] == this.ruleForm.chanpinleixing) {
						this.chanpinleixingIndex = Number(x)
					}
				}
			}

			// 如果有登录，获取登录后保存的userid
			this.ruleForm.userid = uni.getStorageSync("appUserid")
			if (options.refid) {
				// 如果上一级页面传递了refid，获取改refid数据信息
				this.ruleForm.refid = Number(options.refid);
				this.ruleForm.nickname = uni.getStorageSync("nickname");
			}
			// 如果是更新操作
			if (options.id) {
				this.ruleForm.id = options.id;
				// 获取信息
				res = await this.$api.info(`nongchanpinxinxi`, this.ruleForm.id);
				if(res.data.chanpinleixing) {
					for(let x in this.chanpinleixingOptions) {
						if(this.chanpinleixingOptions[x] == res.data.chanpinleixing) {
							this.chanpinleixingIndex = Number(x)
						}
					}
				}
				if(res.data.chanpinfenlei) {
					for(let x in this.chanpinfenleiOptions) {
						if(this.chanpinfenleiOptions[x] == res.data.chanpinfenlei) {
							this.chanpinfenleiIndex = Number(x)
						}
					}
				}
				this.ruleForm = res.data;
			}
			this.$forceUpdate()
			if (uni.getStorageSync('raffleType') && uni.getStorageSync('raffleType') != null) {
				uni.removeStorageSync('raffleType')
				setTimeout(() => {
					this.onSubmitTap()
				}, 300)
			}
		},
		methods: {
			numberChange(e) {
				e = Number(e)
			},
			chanpinmiaoshuChange(e) {
				this.ruleForm.chanpinmiaoshu = e
			},

			// 多级联动参数

			fabushijianChange(e) {
				this.ruleForm.fabushijian = e.target.value;
				this.$forceUpdate();
			},

			// 日长控件选择日期时间
			fabushijianConfirm(val) {
				this.ruleForm.fabushijian = val.result;
				this.$forceUpdate();
			},
			// 日长控件选择日期时间
			clicktimeConfirm(val) {
				this.ruleForm.clicktime = val.result;
				this.$forceUpdate();
			},

			async chanpinleixingChange1(e) {
				this.chanpinleixingIndex = e.target.value
				this.ruleForm.chanpinleixing = this.chanpinleixingOptions[this.chanpinleixingIndex]
				this.ruleForm.chanpinfenlei = '';
				this.chanpinfenleiOptions = [];
				this.chanpinfenleiIndex = 0;
				var chanpinfenleiRefParams = {
					conditionColumn:'chanpinleixing',
					conditionValue:this.chanpinleixingOptions[this.chanpinleixingIndex],
				}
				let res = await this.$api.option(`chanpinfenlei`, `chanpinfenlei`, chanpinfenleiRefParams);
				if (res && res.code === 0) {
					  this.chanpinfenleiOptions = res.data;
					  this.chanpinfenleiOptions.unshift("请选择产品分类");
				}
			},
			// 下拉变化
			chanpinfenleiChange(e) {
				this.chanpinfenleiIndex = e.target.value
				this.ruleForm.chanpinfenlei = this.chanpinfenleiOptions[this.chanpinfenleiIndex]
			},

			chanpintupianTap() {
				if(this.ro.chanpintupian){
					return false
				}
				let _this = this;
				this.$api.upload(function(res) {
					_this.ruleForm.chanpintupian = 'upload/' + res.file;
					_this.$forceUpdate();
				});
			},

			getUUID () {
				return new Date().getTime();
			},
			async onSubmitTap() {
				let that = this
				//跨表计算判断
				var obj;
				if((!this.ruleForm.chanpinmingcheng)){
					this.$utils.msg(`产品名称不能为空`);
					return
				}
				if((!this.ruleForm.chanpinleixing)){
					this.$utils.msg(`产品类型不能为空`);
					return
				}
				if(this.ruleForm.onelimittimes&&(!this.$validate.isIntNumer(this.ruleForm.onelimittimes))){
					this.$utils.msg(`单限应输入整数`);
					return
				}
				if(this.ruleForm.alllimittimes&&(!this.$validate.isIntNumer(this.ruleForm.alllimittimes))){
					this.$utils.msg(`库存应输入整数`);
					return
				}
				if((!this.ruleForm.price)){
					this.$utils.msg(`价格不能为空`);
					return
				}
				if(this.ruleForm.price&&(!this.$validate.isNumber(this.ruleForm.price))){
					this.$utils.msg(`价格应输入数字`);
					return
				}
				if(this.ruleForm.thumbsupnum&&(!this.$validate.isIntNumer(this.ruleForm.thumbsupnum))){
					this.$utils.msg(`赞应输入整数`);
					return
				}
				if(this.ruleForm.crazilynum&&(!this.$validate.isIntNumer(this.ruleForm.crazilynum))){
					this.$utils.msg(`踩应输入整数`);
					return
				}
				if(this.ruleForm.clicknum&&(!this.$validate.isIntNumer(this.ruleForm.clicknum))){
					this.$utils.msg(`点击次数应输入整数`);
					return
				}
				if(this.ruleForm.discussnum&&(!this.$validate.isIntNumer(this.ruleForm.discussnum))){
					this.$utils.msg(`评论数应输入整数`);
					return
				}
				if(this.ruleForm.onshelves&&(!this.$validate.isIntNumer(this.ruleForm.onshelves))){
					this.$utils.msg(`是否上架(1:上架，0:下架)应输入整数`);
					return
				}
				if(this.ruleForm.storeupnum&&(!this.$validate.isIntNumer(this.ruleForm.storeupnum))){
					this.$utils.msg(`收藏数应输入整数`);
					return
				}
				//更新跨表属性
				var crossuserid;
				var crossrefid;
				var crossoptnum;
				if(this.cross){
					var statusColumnName = uni.getStorageSync('statusColumnName');
					var statusColumnValue = uni.getStorageSync('statusColumnValue');
					if(statusColumnName!='') {
						if(!obj) {
							obj = uni.getStorageSync('crossObj');
						}
						if(!statusColumnName.startsWith("[")) {
							for (var o in obj){
								if(o==statusColumnName){
									obj[o] = statusColumnValue;
								}
							}
							var table = uni.getStorageSync('crossTable');
							await this.$api.update(`${table}`, obj);
						} else {
								crossuserid=Number(uni.getStorageSync('appUserid'));
								crossrefid=obj['id'];
								crossoptnum=uni.getStorageSync('statusColumnName');
								crossoptnum=crossoptnum.replace(/\[/,"").replace(/\]/,"");
						}
					}
					if(crossrefid && crossuserid) {
						this.ruleForm.crossuserid=crossuserid;
						this.ruleForm.crossrefid=crossrefid;
						let params = {
							page: 1,
							limit:10,
							crossuserid:crossuserid,
							crossrefid:crossrefid,
						}
						let res = await this.$api.list(`nongchanpinxinxi`, params);
						if (res.data.total >= crossoptnum) {
							this.$utils.msg(uni.getStorageSync('tips'));
							uni.removeStorageSync('crossCleanType');
							return false;
						}
					}
					//跨表计算
				}
				let oet = {}
				if(this.ruleForm.id){
					await this.$api.update(`nongchanpinxinxi`, this.ruleForm);
				}else{
					oet = await this.$api.add(`nongchanpinxinxi`, this.ruleForm);
				}
				if(this.cross){
					uni.setStorageSync('crossCleanType',true);
				}
				that.$utils.msgBack('提交成功');
			},
			optionsChange(e) {
				this.index = e.target.value
			},
			bindDateChange(e) {
				this.date = e.target.value
			},
			getDate(type) {
				const date = new Date();
				let year = date.getFullYear();
				let month = date.getMonth() + 1;
				let day = date.getDate();
				if (type === 'start') {
					year = year - 60;
				} else if (type === 'end') {
					year = year + 2;
				}
				month = month > 9 ? month : '0' + month;;
				day = day > 9 ? day : '0' + day;
				return `${year}-${month}-${day}`;
			},
			toggleTab(str) {
				if(this.ro[str]){
					return false
				}
				this.$refs[str].show();
			},
		}
	}
</script>

<style lang="scss" scoped>
	.content {
		min-height: calc(100vh - 44px);
		box-sizing: border-box;
	}
</style>
