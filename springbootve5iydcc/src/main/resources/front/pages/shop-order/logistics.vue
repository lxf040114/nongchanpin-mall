<template>
	<view>
		<view class="cu-chat" v-if="showType==1">
			<view v-bind:key="index" v-html="logistics">
			</view>
		</view>
		<view class="cu-chat" v-if="showType==2">
			<xia-editor ref="logistics" 
				:style='{"minHeight":"300rpx","border":"0px solid #efefef","width":"100%","height":"auto"}'
				v-model="logForm.logistics" placeholder="物流信息"
				@editorChange="logisticsChange"></xia-editor>
			<view :style='{"width":"100%","margin":"40rpx 0","justifyContent":"center","display":"flex","height":"auto"}' class="btn" >
				<button :style='{"border":"0","padding":"0","margin":"0 40rpx 0 0","color":"rgb(255, 255, 255)","borderRadius":"8rpx","background":"#23baf7","width":"250rpx","lineHeight":"80rpx","fontSize":"32rpx","height":"80rpx"}' @tap="onSubmitTap" class="bg-red">提交</button>
			</view>
		</view>
	</view>
</template>

<script>
	import xiaEditor from '@/components/xia-editor/xia-editor';
	export default {
		data() {
			return {
				logistics: '',
				showType: 1,
				logForm: {}
			};
		},
		components: {
			xiaEditor
		},
		async onLoad(options) {
			if (options.id) {
				if(options.showType) {
					this.showType = options.showType
				}
				let res = await this.$api.info(`orders`, options.id);
				if(this.showType == 1) {
					this.logistics = res.data.logistics;
				}else {
					this.logForm = res.data
				}
				
			}
		},
		onUnload() {
		},
		methods: {
			logisticsChange(e) {
				this.logForm.logistics = e
			},
			async onSubmitTap() {
				await this.$api.update('orders',this.logForm)
				this.$utils.msgBack('更新成功')
			},
		}
	}
</script>

<style>
	page {
		padding-bottom: 100upx;
	}
</style>
