<template>
	<view class="content">
		<view class="row b-b">
			<text class="tit">联系人</text>
			<input class="input" type="text" v-model="addressData.name" placeholder="收货人姓名" placeholder-class="placeholder" />
		</view>
		<view class="row b-b">
			<text class="tit">手机号</text>
			<input class="input" type="number" v-model="addressData.phone" placeholder="收货人手机号码" placeholder-class="placeholder" />
		</view>
		<view class="row b-b">
			<text class="tit">地址</text>
			<picker mode="multiSelector" :value="ssqIndex" :range="ssqRange" range-key="label" @columnchange="ssqColumnChange"
				@change="ssqChange" class="picker-item">
				<view class="picker-view">
					<text>{{ssqValue?ssqValue:'请选择'}}</text>
					<view class="jiantou"></view>
				</view>
			</picker>
		</view>
		<view class="row b-b">
			<text class="tit">详细地址</text>
			<input class="input" type="text" v-model="addressData.address" placeholder="详细地址"
				placeholder-class="placeholder" />
		</view>
		<!-- <view class="row b-b">
			<text class="tit">门牌号</text>
			<input class="input" type="text" v-model="addressData.area" placeholder="楼号、门牌" placeholder-class="placeholder" />
		</view> -->
		<view class="row default-row">
			<text class="tit">设为默认</text>
			<switch :checked="addressData.default" color="#fa436a" @change="switchChange" />
		</view>
		<button class="add-btn" @click="confirm">提交</button>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				addressData: {
					name: '',
					phone: '',
					addressName: '在地图选择',
					address: '',
					// area: '',
					default: false
				},
				id: '',
				ssqData: this.$utils.getCityList(),
				ssqRange: [], //封装好的省市区下拉
				ssqIndex: [], //省市区选中项index
				ssqValue: "", //目前选中值的文字
			}
		},
		async onLoad(option) {
			let title = '新增收货地址';
			if (option.id) {
				title = '编辑收货地址'
				this.id = option.id;
				// this.addressData.addressName = JSON.parse(option.data)
				let res = await this.$api.info('address', this.id);
				if(res.data.address&&res.data.address.split('-')){
					this.ssqValue = res.data.address.split('-')[0] + '-' + res.data.address.split('-')[1] + '-' + res.data.address.split('-')[2]
					res.data.address = res.data.address.split('-')[3]
				}
				this.addressData = res.data;
				this.addressData.addressName = res.data.address;
				if (this.addressData.isdefault == '是') {
					this.addressData.default = true
				}
			}
			uni.setNavigationBarTitle({
				title
			})
			if (this.ssqData.length > 0) {
				// 多列picker要求的数据格式是 [省数组,市数组,区数组]
				
				if(this.ssqValue) {
					for(let x in this.ssqData) {
						if(this.ssqData[x].label == this.ssqValue.split('-')[0]) {
							
							if(this.ssqData[x].children&&this.ssqData[x].children.length) {
								this.ssqIndex.push(Number(x))
								for(let i in this.ssqData[x].children) {
									if(this.ssqData[x].children[i].label == this.ssqValue.split('-')[1]) {
										this.ssqIndex.push(Number(i))
										for(let j in this.ssqData[x].children[i].children) {
											if(this.ssqData[x].children[i].children[j].label == this.ssqValue.split('-')[2]) {
												this.ssqIndex.push(Number(j))
												this.ssqRange = [
													this.ssqData,
													this.ssqData[x].children,
													this.ssqData[x].children[i].children.length?this.ssqData[x].children[i].children:[]
												];
											}
										}
									}
								}
							}else {
								this.ssqIndex = [Number(x),0, 0]
								this.ssqRange = [
									this.ssqData,
									[],
									[]
								];
							}
						}
					}
				}else {
					this.ssqRange = [
						this.ssqData,
						this.ssqData[0].children,
						this.ssqData[0].children[0].children.length?this.ssqData[0].children[0].children:[]
					];
					this.ssqIndex = [0, 0, 0]; // 索引默认第一个
				}
				
			}
		},
		methods: {
			ssqColumnChange(e) { //多列里的每一列选项改变
				let {
					column,
					value
				} = e.detail;
				this.ssqIndex[column] = value; //当前操作的这一列赋新值
				if (column === 0) { //第一列改变
					this.ssqIndex[1] = 0;
					this.ssqIndex[2] = 0;
				} else if (column === 1) { //第二列改变
					this.ssqIndex[2] = 0;
				}
				this.ssqRange = [
					this.ssqData,
					(this.ssqData[this.ssqIndex[0]].children&&this.ssqData[this.ssqIndex[0]].children.length)?this.ssqData[this.ssqIndex[0]].children:[],
					(this.ssqData[this.ssqIndex[0]].children&&this.ssqData[this.ssqIndex[0]].children.length)?this.ssqData[this.ssqIndex[0]].children[this.ssqIndex[1]].children:[]
				];
			},
			ssqChange(e) { //点击确定按钮，选项改变
				this.ssqIndex = e.detail.value;
				this.getSsqValue(); //计算选中项的中文
			},
			getSsqValue() {
				let result = ""
				if (this.ssqRange.length > 0) {
					this.ssqRange.forEach((e, i) => {
						result += (this.ssqRange[i].length?this.ssqRange[i][this.ssqIndex[i]].label:'') + "-"
					})
				}
				this.ssqValue = result.slice(0, -1);
			},
			switchChange(e) {
				this.addressData.default = e.detail.value;
			},
			//地图选择地址
			chooseLocation() {
				uni.chooseLocation({
					success: (data) => {
						this.addressData.addressName = data.name;
						this.addressData.address = data.name;
					}
				})
			},
			//提交
			async confirm() {
				let data = this.addressData;
				if (!data.name) {
					this.$utils.msg('请填写收货人姓名');
					return;
				}
				if (!this.$validate.isMobile(data.phone)) {
					this.$utils.msg('请输入正确的手机号码');
					return;
				}
				if (!data.address) {
					this.$utils.msg('请输入地址');
					return;
				}
				if (data.default) {
					data.isdefault = '是'
				} else {
					data.isdefault = '否'
				}
				data.address = this.ssqValue + '-' + data.address
				if (this.id) {
					await this.$api.update('address', data)
				} else {
					await this.$api.add('address', data)
				}

				this.$utils.msgBack('操作成功');

			},
		}
	}
</script>

<style lang="scss">
	page {
		background: #FFFFFF;
		padding-top: 16upx;
	}

	.row {
		display: flex;
		align-items: center;
		position: relative;
		padding: 0 30upx;
		height: 110upx;
		background: #fff;

		.tit {
			flex-shrink: 0;
			width: 120upx;
			font-size: 30upx;
			color: #888888;
		}

		.input {
			flex: 1;
			font-size: 30upx;
			color: #888888;
		}

		.icon-shouhuodizhi {
			font-size: 36upx;
			// color: $font-color-light;
		}
	}

	.default-row {
		margin-top: 16upx;

		.tit {
			flex: 1;
		}

		switch {
			transform: translateX(16upx) scale(.9);
		}
	}

	.add-btn {
		display: flex;
		align-items: center;
		justify-content: center;
		width: 690upx;
		height: 80upx;
		margin: 60upx auto;
		// font-size: $font-lg;
		color: #fff;
		background-color: red;
		border-radius: 10upx;
		box-shadow: 1px 2px 5px rgba(219, 63, 96, 0.4);
	}
</style>
