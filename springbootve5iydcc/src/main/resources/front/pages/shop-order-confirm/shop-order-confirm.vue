<template>
	<view class="content">
		<form>
			<view v-if="seat!=1 " @tap="onAddressTap" class="cu-form-group">
				<view class="title">地址</view>
				<view v-if="Object.keys(address).length">
					<view>
						{{address.name}} {{address.phone}}
					</view>
					<view>
						{{address.address}}
					</view>
				</view>
			</view>
			<view class="cu-form-group">
				<view class="title">购买清单</view>
			</view>
			<view v-for="(item,index) in orderGoods " v-bind:key="index" class="cu-form-group">
				<image class="avator" :src="baseUrl+item.picture" mode=""></image>
				<view class="title">
					<view>{{item.goodname}}</view>
					<view v-if="seat!=1">
						x{{item.buynumber}}
						<text v-if="type==1||type==3" style="margin-left: 30upx;color: red;">￥{{item.total}}</text>
						<text v-if="type==2" style="margin-left: 30upx;color: red;">{{item.total}}积分</text>
					</view>
					<view v-else>
						{{item.address}}号
						<text v-if="type==1" style="margin-left: 30upx;color: red;">￥{{item.total}}</text>
						<text v-if="type==2" style="margin-left: 30upx;color: red;">{{item.total}}积分</text>
					</view>
				</view>
			</view>
			<view class="cu-form-group">
				<view v-if="type==1||type==3" class="title">总价</view>
				<view v-if="type==2" class="title">总积分</view>
				<view>
					<text v-if="type==1||type==3">￥{{totalPrice}}</text>
					<text v-if="type==2">{{total}}积分</text>
				</view>
			</view>
			<view class="cu-form-group">
				备注
				<input v-model="remark" name="remark" style="margin-left: 30upx; border-bottom: 1px solid #999999; height: 60upx; font-size: 28rpx;"></input>
			</view>
		</form>
		<view class="padding" style="text-align: center;">
			<button  v-if="type==1" @tap="beforeSubmit()" class="bg-red lg">确认支付</button>
			<button  v-if="type==2" @tap="beforeSubmit()" class="bg-red lg">确认兑换</button>
		</view>
		<uni-popup class="popup-content" ref="passwordPopup" type="center">
			<view style="width: 80vw;background: #fff;padding: 20px 10px 10px;display: flex;justify-content: center;flex-wrap: wrap;">
				<input type="password" password v-model="paypassword"  placeholder="支付密码" style="width: 100%;height: 40rpx;font-size: 14px;margin: 0 0 10px;" />
				<view @click="submitConfirm" style="width: auto;padding: 0 20px;margin: 0 auto;line-height: 30px" class="bg-green">支付</view>
			</view>
		</uni-popup>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				user: {},
				orderGoods: {},
				address: {},
				total: 0,
				type: 1,
				seat: 0,
				remark:'',
				paypassword: ''
			}
		},
		computed: {
			baseUrl() {
				return this.$base.url;
			},
			totalPrice(){
				let totalPrice = 0;
				if(this.seat == 1){
					totalPrice = this.total
				}else {
					if(this.orderGoods.length){
						this.orderGoods.forEach(item => {
							totalPrice += item.price * item.buynumber;
						});
					}
				}
				return Number(totalPrice).toFixed(2);
			},
		},
		async onLoad(options) {
			this.type = options.type
			if(options.seat) {
				this.seat = options.seat
			}
			
			// 获取订单信息，座位信息
			this.orderGoods = uni.getStorageSync('orderGoods');
			if (this.seat != 1) {
				for (let i = 0; i < this.orderGoods.length; i++) {
					if(this.total==0) {
						this.total = parseFloat(this.orderGoods[i].price) * this.orderGoods[i].buynumber
					} else {
						this.total = parseFloat(this.total) + parseFloat(this.orderGoods[i].price) * this.orderGoods[i].buynumber	
					}
				}
			}else{
				this.total = parseFloat(this.orderGoods[0].total)
				this.address = this.orderGoods[0].address
			}
			this.changePrice()
			this.total= this.total.toFixed(2)
		},
		async onShow() {
			let table = uni.getStorageSync("nowTable");
			let res = await this.$api.session(table)
			this.user = res.data
			if(this.seat!=1){
				let address = uni.getStorageSync('address')
				if(address&&this.user.id==address.userid){
					this.address = uni.getStorageSync('address');
				}else{
					res = await this.$api.defaultAddress(this.user.id);
					if(res.data!=null){
						this.address = res.data
					}else {
						this.address = {}
					}
				}
			}
			
		},
		methods: {
			changePrice(){
				let price = 0
				this.orderGoods.forEach(item => {
					if(this.seat==1){
						price = item.total
					}else {
						price = item.price * item.buynumber;
						
					}
					item.total = (price).toFixed(2)
				})
				this.$forceUpdate()
			},
			beforeSubmit(){
				if(this.seat!=1&&!this.address.address ){
					this.$utils.msg(`请选择地址`);
					return;
				}
				if(uni.getStorageSync('hasPayPassword')&&uni.getStorageSync('hasPayPassword')==1) {
					this.paypassword = ''
					this.$refs.passwordPopup.open()
				}else {
					this.onSubmitTap()
				}
			},
			submitConfirm(){
				if(this.user.paypassword == this.paypassword) {
					this.$utils.msg(`支付密码正确`);
					this.onSubmitTap()
				}else {
					this.$utils.msg(`支付密码错误`);
				}
			},
			async onSubmitTap() {
				let that = this;
				let table = uni.getStorageSync("nowTable");
				
				uni.showModal({
					title: '提示',
					content: '是否确认支付',
					success: async function(res) {
						if (res.confirm) {
							// 订单类型
							let type = that.type;
							let isSuccess = true;
							let orderStatus = '已支付';
							if(type==1){
								if (that.user.money - that.totalPrice < 0) {
									that.$utils.msg('余额不足，请先充值');
									isSuccess = false;
									orderStatus = '未支付';
									setTimeout(()=>{
										uni.switchTab({
											url: '../center/center'
										});
									},1500)
								}
							}else if(type==2){
								if (that.user.jf - that.totalPrice < 0) {
									that.$utils.msg('积分不足，兑换商品失败');
									isSuccess = false;
									return;
								}
							}
							for (let i = 0; i < that.orderGoods.length; i++) {
								// 获取数量 
								let rs2 = await that.$api.info(`${that.orderGoods[i].tablename}`, that.orderGoods[i].goodid);
								// 单次限次
								if(rs2.data.onelimittimes>0){
									// 超过单次限次购买数量
									if(that.orderGoods[i].buynumber>rs2.data.onelimittimes){
										 that.$utils.msg(`${that.orderGoods[i].goodname}超过可购买数量`);
										isSuccess = false
										break;
									}
								}
								// 如果库存小于当前购买数量
								if(rs2.data.alllimittimes<that.orderGoods[i].buynumber){
									that.$utils.msg(`${that.orderGoods[i].goodname}已售罄`);
									isSuccess = false
									break;
								}else{
									if(that.seat!=1){
										rs2.data.alllimittimes = rs2.data.alllimittimes - that.orderGoods[i].buynumber;
										if(rs2.data.alllimittimes==0){
											rs2.data.onshelves = 0
										}
									}
								}
								let order =  {
									orderid: that.$utils.genTradeNo(),
									tablename: that.orderGoods[i].tablename,
									userid: that.user.id,
									goodid: that.orderGoods[i].goodid,
									goodname: that.orderGoods[i].goodname,
									picture: that.orderGoods[i].picture,
									buynumber: that.orderGoods[i].buynumber,
									discountprice: that.orderGoods[i].price,
									price: that.orderGoods[i].price,
									total: that.orderGoods[i].total,
									discounttotal: that.orderGoods[i].total,
									type: type,
									remark: that.remark,
									sfsh: '',
									role: table,
									address:   that.address.address ,
									tel:  that.address.phone ,
									consignee:  that.address.name ,
									shangjiazhanghao:that.orderGoods[i].shangjiazhanghao,
									goodtype: that.orderGoods[i].goodtype,
									status: orderStatus,
								}
								if(that.seat == 1){
									order['address'] = that.address;
									let buynumber = that.address.split(",").length;
									order['buynumber'] = buynumber;
									order['total'] = that.orderGoods[i].total;
									order['discounttotal'] = that.orderGoods[i].total;
									uni.setStorageSync('selectedType',true)
									// 更新座位
									if(rs2.data.selected) {
										rs2.data.selected =  rs2.data.selected  + "," + that.orderGoods[i].activeSeat
									}else {
										rs2.data.selected =  that.orderGoods[i].activeSeat
									}
								}
								await that.$api.update(`${that.orderGoods[i].tablename}`,  rs2.data);
								// 添加订单
								await that.$api.add('orders', order);
								if (that.orderGoods[i].id) {
									// 删除购物车对应的模块
									await that.$api.del('cart', JSON.stringify([that.orderGoods[i].id]))
									uni.removeStorageSync(`cart${that.orderGoods[i].tablename}${that.orderGoods[i].goodid}${that.user.id}`)
								}
							}
							if(isSuccess){
								if(type==1){
									that.$utils.msgBack('支付成功');
									// 减少余额
									that.user.money = Number((Number(that.user.money) - Number(that.totalPrice)).toFixed(2));
									if(that.user.jf||that.user.jf==0){
										that.user.jf = Number((Number(that.user.jf) + Number(that.totalPrice)).toFixed(2));
									}
									await that.$api.update(table, that.user);
									uni.setStorageSync('userSession',JSON.stringify(that.user))
								}else if(type==2){
									that.$utils.msgBack('兑换成功');
									// 减少积分
									that.user.jf = Number((Number(that.user.jf) - Number(that.totalPrice)).toFixed(2));
									await that.$api.update(table, that.user);
									uni.setStorageSync('userSession',JSON.stringify(that.user))
								}
							}
						}
					}
				});
			},
			onAddressTap() {
				this.$utils.jump('../shop-address/shop-address');
			}
		}
	}
</script>

<style lang="scss">
	.avator {
		width: 150upx;
		height: 150upx;
		margin: 20upx 0;
	}
</style>
