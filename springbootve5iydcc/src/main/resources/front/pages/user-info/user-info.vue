<template>
<view class="content">
	<view class="box" :style='{"minHeight":"100vh","width":"100%","padding":"40rpx","position":"relative","background":"#ecf6fa","height":"auto"}'>
		<view :style='{"width":"100%","padding":"0","background":"none","display":"block","height":"auto"}'>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='yonghu'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>用户账号</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.yonghuzhanghao"  v-model="ruleForm.yonghuzhanghao" placeholder="用户账号"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='yonghu'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>用户姓名</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.yonghuxingming"  v-model="ruleForm.yonghuxingming" placeholder="用户姓名"></input>
			</view>
			<view v-if="tableName=='yonghu'" :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' class=" select">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}' class="title">性别</view>
				<picker :style='{"width":"100%","flex":"1","height":"auto"}' :disabled="ro.xingbie" @change="yonghuxingbieChange" :value="yonghuxingbieIndex" :range="yonghuxingbieOptions">
					<view :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","lineHeight":"88rpx","height":"88rpx"}' class="uni-input picker-select-input">{{ruleForm.xingbie?ruleForm.xingbie:"请选择性别"}}</view>
				</picker>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='yonghu'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>年龄</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.nianling"  v-model="ruleForm.nianling" placeholder="年龄"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='yonghu'" @tap="yonghutouxiangTap" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>头像</view>
				<image :style='{"width":"80rpx","borderRadius":"100%","objectFit":"cover","display":"block","height":"80rpx"}' v-if="ruleForm.touxiang" style="margin: 0;" class="avator" :src="baseUrl+ruleForm.touxiang" mode=""></image>
				<image :style='{"width":"80rpx","borderRadius":"100%","objectFit":"cover","display":"block","height":"80rpx"}' v-else class="avator" style="margin: 0;" src="../../static/gen/upload.png" mode=""></image>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='yonghu'" class=" select">
				<view :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}' class="title">注册时间</view>
				<picker :style='{"width":"100%","flex":"1","height":"auto"}' mode="date" :value="ruleForm.zhuceshijian" @change="yonghuzhuceshijianDateChange" :disabled="ro.zhuceshijian">
					<view :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","lineHeight":"88rpx","height":"88rpx"}' class="uni-input">{{ruleForm.zhuceshijian?ruleForm.zhuceshijian:"请选择注册时间"}}</view>
				</picker>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='yonghu'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>手机号</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.mobile"  v-model="ruleForm.mobile" placeholder="手机号"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='shangjia'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>商家账号</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.shangjiazhanghao"  v-model="ruleForm.shangjiazhanghao" placeholder="商家账号"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='shangjia'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>商家名称</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.shangjiamingcheng"  v-model="ruleForm.shangjiamingcheng" placeholder="商家名称"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='shangjia'" @tap="shangjiatouxiangTap" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>营业执照</view>
				<image :style='{"width":"80rpx","borderRadius":"100%","objectFit":"cover","display":"block","height":"80rpx"}' v-if="ruleForm.touxiang" style="margin: 0;" class="avator" :src="baseUrl+ruleForm.touxiang" mode=""></image>
				<image :style='{"width":"80rpx","borderRadius":"100%","objectFit":"cover","display":"block","height":"80rpx"}' v-else class="avator" style="margin: 0;" src="../../static/gen/upload.png" mode=""></image>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='shangjia'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>负责人</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.fuzeren"  v-model="ruleForm.fuzeren" placeholder="负责人"></input>
			</view>
			<view :style='{"padding":"12rpx 40rpx 12rpx 40rpx","margin":"0 0 8rpx 0","borderColor":"#ccc","alignItems":"center","borderRadius":"0","borderWidth":"0 0 0px 0","background":"none","display":"flex","width":"100%","borderStyle":"solid","height":"auto"}' v-if="tableName=='shangjia'" class="">
				<view class="title" :style='{"padding":"0 20rpx 0 0","whiteSpace":"nowrap","color":"#333","textAlign":"right","width":"auto","lineHeight":"80rpx","fontSize":"28rpx"}'>联系电话</view>
				<input :style='{"border":"2rpx solid #23baf650","padding":"0 24rpx 0 24rpx","margin":"0 0 0px 0","color":"#333","borderRadius":"20rpx","textAlign":"left","background":"#fff","width":"100%","fontSize":"28rpx","height":"88rpx"}' :disabled="ro.lianxidianhua"  v-model="ruleForm.lianxidianhua" placeholder="联系电话"></input>
			</view>
			<view :style='{"width":"100%","margin":"40rpx 0 0","justifyContent":"center","display":"flex","height":"auto"}' class="btn">
				<button @tap="update()" class="cu-btn lg" :style='{"border":"0","padding":"0 20rpx 0 20rpx","margin":"0 10rpx 0 10rpx","color":"#fff","borderRadius":"8rpx","background":"#23baf7","width":"auto","lineHeight":"80rpx","fontSize":"32rpx","minWidth":"160rpx","height":"80rpx"}'>保存</button>
				<button @tap="logout()" class="cu-btn lg" :style='{"border":"2rpx solid #cccccc","padding":"0 20rpx 0 20rpx","margin":"0 10rpx 0 10rpx","color":"#8d8d8d","borderRadius":"8rpx","background":"#ededed","width":"auto","lineHeight":"80rpx","fontSize":"32rpx","height":"80rpx"}'>退出登录</button>
			</view>
		</view>
	</view>
</view>
</template>

<script>

	import xiaEditor from '@/components/xia-editor/xia-editor';
	import multipleSelect from "@/components/momo-multipleSelect/momo-multipleSelect";
	export default {
		data() {
			return {
				ruleForm: {
				},
				tableName:"",
				ro: {},
				yonghuxingbieOptions: [],
				yonghuxingbieIndex: 0,
			}
		},
		components: {
			multipleSelect,
			xiaEditor
		},
		computed: {
			baseUrl() {
				return this.$base.url;
			}
		},
		async onLoad() {
			let table = uni.getStorageSync("nowTable");
			let that = this
			let res = {}
			this.tableName = table;
			this.getSession()
			if(this.tableName=='yonghu'){
				// 自定义下拉框值
				this.yonghuxingbieOptions = "男,女".split(',');
				this.yonghuxingbieOptions.forEach((item, index) => {
					if(item==this.ruleForm.xingbie) {
						this.yonghuxingbieIndex = index;
					}
				});
				this.ruleForm.zhuceshijian = this.$utils.getCurDate();
				this.ro = {
					yonghuzhanghao: true,
					mima: false,
					yonghuxingming: false,
					xingbie: false,
					nianling: false,
					touxiang: false,
					paypassword: false,
					zhuceshijian: true,
					mobile: false,
					money: false,
				}
			}
			if(this.tableName=='shangjia'){
				this.ro = {
					shangjiazhanghao: true,
					mima: false,
					shangjiamingcheng: false,
					touxiang: false,
					fuzeren: false,
					lianxidianhua: false,
					sfsh: false,
					shhf: false,
					money: false,
				}
			}
			this.styleChange()
			this.$forceUpdate()
		},
		methods: {
			async getSession(){
				let res = await this.$api.session(this.tableName)
				this.ruleForm = res.data;
				uni.setStorageSync('userSession',JSON.stringify(res.data))
			},
			// 下拉变化
			yonghuxingbieChange(e) {
				this.yonghuxingbieIndex = e.target.value
				this.ruleForm.xingbie = this.yonghuxingbieOptions[this.yonghuxingbieIndex]
			},
			yonghutouxiangTap() {
				if(this.ro.touxiang){
					return false
				}
				let _this = this;
				this.$api.upload(function(res) {
					_this.ruleForm.touxiang = 'upload/' + res.file;
					_this.$forceUpdate();
				});
			},
			yonghuzhuceshijianDateChange(e) {
				this.ruleForm.zhuceshijian = e.target.value;
				this.$forceUpdate();
			},
			shangjiatouxiangTap() {
				if(this.ro.touxiang){
					return false
				}
				let _this = this;
				this.$api.upload(function(res) {
					_this.ruleForm.touxiang = 'upload/' + res.file;
					_this.$forceUpdate();
				});
			},

			toggleTab(str,str1) {
				if(this.ro[str1]){
					return false
				}
				this.$refs[str + str1].show();
			},

			styleChange() {
				this.$nextTick(()=>{
					// document.querySelectorAll('. .uni-input-input').forEach(el=>{
					//   el.style.backgroundColor = this.userInfoForm.list.input.backgroundColor
					// })
				})
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			logout() {
				uni.clearStorageSync()
				this.$utils.jump('../login/login');
			},
			// 注册
			async update() {
				if(`yonghu` == this.tableName&&(!this.ruleForm.yonghuzhanghao)){
					this.$utils.msg(`用户账号不能为空`);
					return
				}
				if(`yonghu` == this.tableName&&(!this.ruleForm.mima)){
					this.$utils.msg(`密码不能为空`);
					return
				}
				if(`yonghu` == this.tableName&&(!this.ruleForm.yonghuxingming)){
					this.$utils.msg(`用户姓名不能为空`);
					return
				}
				if(`yonghu` == this.tableName && this.ruleForm.nianling&&(!this.$validate.isIntNumer(this.ruleForm.nianling))){
					this.$utils.msg(`年龄应输入整数`);
					return
				}
				if(`yonghu` == this.tableName && this.ruleForm.mobile&&(!this.$validate.isMobile(this.ruleForm.mobile))){
					this.$utils.msg(`手机号应输入手机格式`);
					return
				}
				if(`yonghu` == this.tableName && this.ruleForm.money&&(!this.$validate.isNumber(this.ruleForm.money))){
					this.$utils.msg(`余额应输入数字`);
					return
				}
				if(`shangjia` == this.tableName&&this.ruleForm.shangjiazhanghao.length<3){
					this.$utils.msg(`商家账号长度不能小于3`);
					return
				}
				if(`shangjia` == this.tableName&&this.ruleForm.shangjiazhanghao.length>10){
					this.$utils.msg(`商家账号长度不能大于10`);
					return
				}
				if(`shangjia` == this.tableName&&(!this.ruleForm.shangjiazhanghao)){
					this.$utils.msg(`商家账号不能为空`);
					return
				}
				if(`shangjia` == this.tableName&&(!this.ruleForm.mima)){
					this.$utils.msg(`密码不能为空`);
					return
				}
				if(`shangjia` == this.tableName&&(!this.ruleForm.shangjiamingcheng)){
					this.$utils.msg(`商家名称不能为空`);
					return
				}
				if(`shangjia` == this.tableName&&(!this.ruleForm.touxiang)){
					this.$utils.msg(`营业执照不能为空`);
					return
				}
				if(`shangjia` == this.tableName&&(!this.ruleForm.fuzeren)){
					this.$utils.msg(`负责人不能为空`);
					return
				}
				if(`shangjia` == this.tableName&&(!this.ruleForm.lianxidianhua)){
					this.$utils.msg(`联系电话不能为空`);
					return
				}
				if(`shangjia` == this.tableName && this.ruleForm.lianxidianhua&&(!this.$validate.isMobile(this.ruleForm.lianxidianhua))){
					this.$utils.msg(`联系电话应输入手机格式`);
					return
				}
				if(`shangjia` == this.tableName && this.ruleForm.money&&(!this.$validate.isNumber(this.ruleForm.money))){
					this.$utils.msg(`余额应输入数字`);
					return
				}
				let table = uni.getStorageSync("nowTable");
				await this.$api.update(table, this.ruleForm);
				this.$utils.msgBack('修改成功');;
				this.getSession()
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
