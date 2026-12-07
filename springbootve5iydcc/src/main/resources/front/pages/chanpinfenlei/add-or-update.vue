  

<template>
<view class="content">
	<view :style='{"minHeight":"100vh","width":"100%","padding":"40rpx","position":"relative","background":"#ecf6fa","height":"auto"}' v-if="showType==1">
		<form :style='{"width":"100%","padding":"0 0 48rpx","background":"none","display":"block","height":"auto"}' class="app-update-pv">




			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class=" select">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品类型</view>
				<picker :disabled="ro.chanpinleixing" :style='{"width":"100%","flex":"1","height":"auto"}' @change="chanpinleixingChange1" :value="chanpinleixingIndex" :range="chanpinleixingOptions">
					<view :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","color":"#23baf7","borderRadius":"8rpx","background":"#fff","width":"100%","lineHeight":"80rpx","fontSize":"28rpx"}' class="uni-input">{{ruleForm.chanpinleixing?ruleForm.chanpinleixing:"请选择产品类型"}}</view>
				</picker>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 12rpx 0","borderColor":"#cccccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class="">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx","fontWeight":"600"}' class="title">产品分类</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0px","color":"#333","borderRadius":"8rpx","flex":"1","background":"#fff","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.chanpinfenlei" v-model="ruleForm.chanpinfenlei" placeholder="产品分类"  type="text"></input>
			</view>
  
			
			<view :style='{"width":"100%","margin":"40rpx 0","justifyContent":"center","display":"flex","height":"auto"}' class="btn" >
				<button :style='{"border":"0","padding":"0","margin":"0 40rpx 0 0","color":"rgb(255, 255, 255)","borderRadius":"8rpx","background":"#23baf7","width":"250rpx","lineHeight":"80rpx","fontSize":"32rpx","height":"80rpx"}' @tap="onSubmitTap" class="bg-red">提交</button>
			</view>
		</form>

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
				chanpinleixing: '',
				chanpinfenlei: '',
				},
				chanpinleixingOptions: [],
				chanpinleixingIndex: 0,
				// 登录用户信息
				user: {},
				ro:{
				   chanpinleixing : false,
				   chanpinfenlei : false,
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
			let table = uni.getStorageSync("nowTable");
			// 获取用户信息
			let res = await this.$api.session(table);
			this.user = res.data;
			
			// ss读取

			// 跨表
			this.cross = options.cross;
			if(options.cross){
				var obj = uni.getStorageSync('crossObj');
				for (var o in obj){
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
						this.ro.chanpinfenlei = true;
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
				res = await this.$api.info(`chanpinfenlei`, this.ruleForm.id);
				if(res.data.chanpinleixing) {
					for(let x in this.chanpinleixingOptions) {
						if(this.chanpinleixingOptions[x] == res.data.chanpinleixing) {
							this.chanpinleixingIndex = Number(x)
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

			// 多级联动参数





			getUUID () {
				return new Date().getTime();
			},
			async onSubmitTap() {
				let that = this
				//跨表计算判断
				var obj;
				if((!this.ruleForm.chanpinfenlei)){
					this.$utils.msg(`产品分类不能为空`);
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
						let res = await this.$api.list(`chanpinfenlei`, params);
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
					await this.$api.update(`chanpinfenlei`, this.ruleForm);
				}else{
					oet = await this.$api.add(`chanpinfenlei`, this.ruleForm);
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
