<template>
<view class="content">
	<view class="register-box" :style="{'backgroundImage': indexBgUrl?`url(${$base.url + indexBgUrl})`:''}">
		<view :style='{"border":"0px solid #ffffff","padding":"24rpx 48rpx 24rpx 48rpx","margin":"0px 0 0 0","borderRadius":"20rpx","textAlign":"center","background":"none","display":"block","width":"100%","position":"relative","height":"auto"}'>
			<image :style='{"margin":"0 auto 24rpx auto","borderRadius":"8rpx","top":"-220rpx","left":"40%","display":"none","width":"160rpx","position":"absolute","height":"160rpx"}' :src="indexLogoUrl?($base.url + indexLogoUrl):'http://codegen.caihongy.cn/20241029/0bf4804c0dfc44c380a901f86e773df3.png'" mode="aspectFill"></image>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">用户账号：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.yonghuzhanghao" v-model="ruleForm.yonghuzhanghao"  type="text"  class="uni-input" name="" placeholder="用户账号" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">密码：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.mima" v-model="ruleForm.mima" type="password"  class="uni-input" name="" placeholder="密码" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">确认密码：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.mima2" type="password" class="uni-input" name="" placeholder="确认密码" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">用户姓名：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.yonghuxingming" v-model="ruleForm.yonghuxingming"  type="text"  class="uni-input" name="" placeholder="用户姓名" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">性别：</view>
				<picker :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" :disabled="ro.xingbie" @change="yonghuxingbieChange" :value="yonghuxingbieIndex" :range="yonghuxingbieOptions">
					<view>
						<view :style='{"border":"2rpx solid #23baf7","padding":"0 20rpx","color":"#666","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' class="uni-input">{{ruleForm.xingbie?ruleForm.xingbie:"请选择性别"}}</view>
					</view>
				</picker>
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">年龄：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.nianling" v-model="ruleForm.nianling"  type="text"  class="uni-input" name="" placeholder="年龄" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" @tap="yonghutouxiangTap" class="">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">头像：</view>
				<image :style='{"width":"180rpx","margin":"0px 0 0 0","borderRadius":"16rpx","objectFit":"cover","display":"block","height":"120rpx"}' v-if="ruleForm.touxiang" class="avator" :src="baseUrl+ruleForm.touxiang" mode=""></image>
				<image :style='{"width":"180rpx","margin":"0px 0 0 0","borderRadius":"16rpx","objectFit":"cover","display":"block","height":"120rpx"}' v-else class="avator" src="../../static/gen/upload.png" mode=""></image>
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">支付密码：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.paypassword" v-model="ruleForm.paypassword" type="password"  class="uni-input" name="" placeholder="支付密码" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">确认支付密码：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.paypassword2" type="password" class="uni-input" name="" placeholder="确认支付密码" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">手机：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.mobile" type="text" class="uni-input" name="" placeholder="手机号码" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='yonghu' && true" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">验证码：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0 24rpx 0 24rpx","margin":"0","color":"#333","borderRadius":"20rpx 0 0 20rpx","textAlign":"left","background":"#ffffff80","flex":"1","width":"60%","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="smscode" type="text" class="uni-input" name="" placeholder="请输入短信验证码" />
				<button :style='{"border":"0px solid #dddddd","padding":"0px","margin":"0px","alignItems":"center","color":"#fff","display":"flex","justifyContent":"center","borderRadius":"0 20rpx 20rpx 0","background":"#23baf6","borderWidth":"0px 0px 0px 0","width":"200rpx","lineHeight":"80rpx","height":"80rpx"}' type="primary" v-if="isEndFlag" @tap="sendsmscode" class="bg-red">发送验证码</button>
				<button :style='{"border":"0px solid #dddddd","padding":"0px","margin":"0px","alignItems":"center","color":"#fff","display":"flex","justifyContent":"center","borderRadius":"0 20rpx 20rpx 0","background":"#23baf6","borderWidth":"0px 0px 0px 0","width":"200rpx","lineHeight":"80rpx","height":"80rpx"}' type="primary" v-if="!isEndFlag" disabled="disabled" class="bg-red">{{SecondToDate}}</button>
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='shangjia'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">商家账号：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.shangjiazhanghao" v-model="ruleForm.shangjiazhanghao"  type="text"  class="uni-input" name="" placeholder="商家账号" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='shangjia'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">密码：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.mima" v-model="ruleForm.mima" type="password"  class="uni-input" name="" placeholder="密码" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='shangjia'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">确认密码：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' v-model="ruleForm.mima2" type="password" class="uni-input" name="" placeholder="确认密码" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='shangjia'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">商家名称：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.shangjiamingcheng" v-model="ruleForm.shangjiamingcheng"  type="text"  class="uni-input" name="" placeholder="商家名称" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='shangjia'" @tap="shangjiatouxiangTap" class="">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">营业执照：</view>
				<image :style='{"width":"180rpx","margin":"0px 0 0 0","borderRadius":"16rpx","objectFit":"cover","display":"block","height":"120rpx"}' v-if="ruleForm.touxiang" class="avator" :src="baseUrl+ruleForm.touxiang" mode=""></image>
				<image :style='{"width":"180rpx","margin":"0px 0 0 0","borderRadius":"16rpx","objectFit":"cover","display":"block","height":"120rpx"}' v-else class="avator" src="../../static/gen/upload.png" mode=""></image>
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='shangjia'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">负责人：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.fuzeren" v-model="ruleForm.fuzeren"  type="text"  class="uni-input" name="" placeholder="负责人" />
			</view>
			<view :style='{"border":"0","margin":"0 0 24rpx 0","borderRadius":"20rpx","flexWrap":"wrap","background":"none","display":"flex","width":"calc(100% - 0px)","height":"auto"}' v-if="tableName=='shangjia'" class="uni-form-item uni-column">
				<view :style='{"width":"100%","lineHeight":"80rpx","fontSize":"28rpx","minWidth":"180rpx","color":"#333","textAlign":"left"}' class="label">联系电话：</view>
				<input :style='{"border":"2rpx solid #23baf7","padding":"0px 24rpx 0px 24rpx","margin":"0px","color":"#333","borderRadius":"20rpx","textAlign":"left","flex":"1","background":"#ffffff80","fontSize":"28rpx","lineHeight":"80rpx","height":"80rpx"}' :disabled="ro.lianxidianhua" v-model="ruleForm.lianxidianhua"  type="text"  class="uni-input" name="" placeholder="联系电话" />
			</view>
			<button :style='{"border":"0","padding":"0 40rpx 0 40rpx","margin":"24rpx 0 24rpx 0","color":"#fff","borderRadius":"20rpx","background":"#23baf7","display":"inline-block","width":"100%","lineHeight":"88rpx","fontSize":"36rpx","minWidth":"200rpx","height":"88rpx"}' class="btn-submit" @tap="register" type="primary">注册</button>
			
			<view class="idea1" :style='{"width":"100%","background":"#ff0000","display":"none","height":"80rpx"}'>idea1</view>
			<view class="idea2" :style='{"width":"100%","background":"#ff0000","display":"none","height":"80rpx"}'>idea2</view>
			<view class="idea3" :style='{"width":"100%","background":"#ff0000","display":"none","height":"80rpx"}'>idea3</view>
		</view>
		<w-picker  mode="date" step="1" :current="false" :hasSecond="false" @confirm="yonghuzhuceshijianConfirm" ref="yonghuzhuceshijian" themeColor="#333333"></w-picker>
	</view>
</view>
</template>

<script>
	import multipleSelect from "@/components/momo-multipleSelect/momo-multipleSelect";
	export default {
		data() {
			return {
				yonghuxingbieOptions: [],
				yonghuxingbieIndex: 0,
				ruleForm: {
				yonghuzhanghao: '',
				mima: '',
				yonghuxingming: '',
				xingbie: '',
				nianling: '',
				touxiang: '',
				paypassword: '123456',
				zhuceshijian: '',
				mobile: '',
				money: 0,
				shangjiazhanghao: '',
				mima: '',
				shangjiamingcheng: '',
				touxiang: '',
				fuzeren: '',
				lianxidianhua: '',
				shhf: '',
				money: 0,
				},
				ro: {},
				smscode: "",
				// 倒计时定时器
				inter: null,
				// 倒计时
				count: 10,
				//倒计时结束标识
				isEndFlag: true,
				tableName:"",
				indexBgUrl: '',
				indexLogoUrl: '',
			}
		},
		components: {
			multipleSelect
		},
		computed: {
			baseUrl() {
				return this.$base.url;
			},
			SecondToDate: function() {
				var time = this.count;
				time = parseInt(time) + "秒后重发";
				return time;
			}
		},
		async onLoad() {
			let res = [];
			let table = uni.getStorageSync("loginTable");
			this.tableName = table;

			if(this.tableName=='yonghu'){
				// 自定义下拉框值
				this.yonghuxingbieOptions = "男,女".split(',');
				this.ruleForm.xingbie=this.yonghuxingbieOptions[0]
                this.ruleForm.paypassword='123456'
				this.ruleForm.zhuceshijian = this.$utils.getCurDate();
				this.ro = {
					yonghuzhanghao: false,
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
					shangjiazhanghao: false,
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
		},
		methods: {
			// 发送邮箱验证码
			async sendsmscode(){
				if(!this.ruleForm.mobile){
					this.$utils.msg(`手机号码不能为空`);
					return
				}
				if(this.ruleForm.mobile&&(!this.$validate.isMobile(this.ruleForm.mobile))){
					this.$utils.msg(`请输入正常的手机格式`);
					return
				}
				if (this.count > 0) {
					this.isEndFlag = false;
					var _this = this;
					this.inter = setInterval(function() {
						_this.count = _this.count - 1;
						if (_this.count <= 0) {
							clearInterval(_this.inter);
							_this.count=60;
							_this.isEndFlag = true;
						}
					}, 1000);
				}
				let res = await this.$api.sendsms(`${this.tableName}`, this.ruleForm.mobile);
				if (res.code == 0) {
					this.$utils.msg(`发送成功`);
				} else {
					this.$utils.errMsg(`服务器异常，请稍后重试`);
					return;
				}
			},

			// 下拉变化
			yonghuxingbieChange(e) {
					this.yonghuxingbieIndex = e.target.value
					this.ruleForm.xingbie = this.yonghuxingbieOptions[this.yonghuxingbieIndex]
			},
			yonghutouxiangTap() {
				if(this.ro.touxiang) {
					return false
				}
				let _this = this;
				this.$api.upload(function(res) {
					_this.ruleForm.touxiang = 'upload/' + res.file;
					_this.$forceUpdate();
				});
			},
			// 日长控件选择日期时间
			yonghuzhuceshijianConfirm(val) {
				this.ruleForm.zhuceshijian = val.result;
				this.$forceUpdate();
			},
			shangjiatouxiangTap() {
				if(this.ro.touxiang) {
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

			async styleChange() {
				let rs = await this.$api.getPublic('config/info?name=appRegisterBackgroudImg')
				this.indexBgUrl = rs.data?rs.data.value:''
				rs = await this.$api.getPublic('config/info?name=appRegLogo')
				this.indexLogoUrl = rs.data?rs.data.value:''
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 注册
			async register() {
				
				if((!this.ruleForm.yonghuzhanghao) && `yonghu` == this.tableName){
					this.$utils.msg(`用户账号不能为空`);
					return
				}
				if((!this.ruleForm.mima) && `yonghu` == this.tableName){
					this.$utils.msg(`密码不能为空`);
					return
				}
				if(`yonghu` == this.tableName && (this.ruleForm.mima!=this.ruleForm.mima2)){
					this.$utils.msg(`两次密码输入不一致`);
					return
				}
				if((!this.ruleForm.yonghuxingming) && `yonghu` == this.tableName){
					this.$utils.msg(`用户姓名不能为空`);
					return
				}
				if(`yonghu` == this.tableName && this.ruleForm.nianling&&(!this.$validate.isIntNumer(this.ruleForm.nianling))){
					this.$utils.msg(`年龄应输入整数`);
					return
				}
				if(`yonghu` == this.tableName && (this.ruleForm.paypassword!=this.ruleForm.paypassword2)){
					this.$utils.msg(`两次支付密码输入不一致`);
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
				if((!this.ruleForm.shangjiazhanghao) && `shangjia` == this.tableName){
					this.$utils.msg(`商家账号不能为空`);
					return
				}
				if(`shangjia` == this.tableName && (this.ruleForm.shangjiazhanghao.length<3)){
					this.$utils.msg(`商家账号长度不能小于3`);
					return
				}
				if(`shangjia` == this.tableName && (this.ruleForm.shangjiazhanghao.length>10)){
					this.$utils.msg(`商家账号长度不能大于10`);
					return
				}
				if((!this.ruleForm.mima) && `shangjia` == this.tableName){
					this.$utils.msg(`密码不能为空`);
					return
				}
				if(`shangjia` == this.tableName && (this.ruleForm.mima!=this.ruleForm.mima2)){
					this.$utils.msg(`两次密码输入不一致`);
					return
				}
				if((!this.ruleForm.shangjiamingcheng) && `shangjia` == this.tableName){
					this.$utils.msg(`商家名称不能为空`);
					return
				}
				if((!this.ruleForm.touxiang) && `shangjia` == this.tableName){
					this.$utils.msg(`营业执照不能为空`);
					return
				}
				if((!this.ruleForm.fuzeren) && `shangjia` == this.tableName){
					this.$utils.msg(`负责人不能为空`);
					return
				}
				if((!this.ruleForm.lianxidianhua) && `shangjia` == this.tableName){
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
				await this.$api.registerSms(`${this.tableName}`, this.ruleForm, this.smscode);
				this.$utils.msgBack('注册成功');;
			}
		}
	}
</script>

<style lang="scss" scoped>
	.content {
		min-height: calc(100vh - 44px);
		box-sizing: border-box;
	}
	.register-box{
		padding: 24rpx;
		align-content: center;
		background: url(http://codegen.caihongy.cn/20251201/bc6d7c192b4540c39b4ce45aca8ef17c.jpg) no-repeat center top / cover,#fff;
		display: flex;
		width: 100%;
		min-height: 100vh;
		align-items: center;
		flex-wrap: wrap;
		height: auto;
	}
</style>
