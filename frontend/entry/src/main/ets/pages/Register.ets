/**
 * 注册页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';

@Entry
@Component
struct RegisterPage {
  @State username: string = '';
  @State password: string = '';
  @State confirmPassword: string = '';
  @State nickname: string = '';
  @State phone: string = '';
  @State role: number = 0;
  @State identity: string = '';
  @State isLoading: boolean = false;
  @State errorMsg: string = '';

  private identityList: string[] = [
    '餐饮从业者', '建筑工人', '办公室白领', '教师',
    '司机', '工厂工人', '医护人员', '学生', '其他'
  ];

  build() {
    Column() {
      // 顶部
      Row() {
        Text('←')
          .fontSize(22)
          .fontColor('#007AFF')
          .onClick(() => { router.back(); })
        Text('注册')
          .fontSize(20)
          .fontWeight(700)
          .fontColor('#1A1A2E')
          .margin({ left: 12 })
      }
      .width('100%')
      .padding({ left: 20, top: 16, bottom: 8 })

      Scroll() {
        Column() {
          // 用户名
          Column() {
            Text('用户名')
              .fontSize(13)
              .fontColor('#8E8E93')
              .margin({ bottom: 6 })
            TextInput({ placeholder: '请输入用户名', text: this.username })
              .onChange((v: string) => { this.username = v; })
              .height(48)
              .borderRadius(12)
              .backgroundColor('#F2F2F7')
          }
          .margin({ bottom: 14 })

          // 密码
          Column() {
            Text('密码')
              .fontSize(13)
              .fontColor('#8E8E93')
              .margin({ bottom: 6 })
            TextInput({ placeholder: '请输入密码', text: this.password })
              .onChange((v: string) => { this.password = v; })
              .type(InputType.Password)
              .height(48)
              .borderRadius(12)
              .backgroundColor('#F2F2F7')
          }
          .margin({ bottom: 14 })

          // 确认密码
          Column() {
            Text('确认密码')
              .fontSize(13)
              .fontColor('#8E8E93')
              .margin({ bottom: 6 })
            TextInput({ placeholder: '请再次输入密码', text: this.confirmPassword })
              .onChange((v: string) => { this.confirmPassword = v; })
              .type(InputType.Password)
              .height(48)
              .borderRadius(12)
              .backgroundColor('#F2F2F7')
          }
          .margin({ bottom: 14 })

          // 昵称
          Column() {
            Text('昵称')
              .fontSize(13)
              .fontColor('#8E8E93')
              .margin({ bottom: 6 })
            TextInput({ placeholder: '选填', text: this.nickname })
              .onChange((v: string) => { this.nickname = v; })
              .height(48)
              .borderRadius(12)
              .backgroundColor('#F2F2F7')
          }
          .margin({ bottom: 14 })

          // 手机号
          Column() {
            Text('手机号')
              .fontSize(13)
              .fontColor('#8E8E93')
              .margin({ bottom: 6 })
            TextInput({ placeholder: '选填', text: this.phone })
              .onChange((v: string) => { this.phone = v; })
              .height(48)
              .borderRadius(12)
              .backgroundColor('#F2F2F7')
          }
          .margin({ bottom: 20 })

          // 角色选择
          Text('选择角色')
            .fontSize(15)
            .fontWeight(600)
            .fontColor('#1A1A2E')
            .margin({ bottom: 10 })
            .alignSelf(ItemAlign.Start)

          Row() {
            Column() {
              Text(this.role === 0 ? '✓' : '')
                .fontSize(16)
                .fontColor('#007AFF')
                .margin({ bottom: 2 })
              Text('普通用户')
                .fontSize(14)
                .fontWeight(this.role === 0 ? 600 : 400)
                .fontColor(this.role === 0 ? '#007AFF' : '#636366')
              Text('浏览收藏知识')
                .fontSize(11)
                .fontColor('#8E8E93')
                .margin({ top: 2 })
            }
            .layoutWeight(1)
            .height(72)
            .borderRadius(14)
            .backgroundColor(this.role === 0 ? '#F0F4FF' : '#F2F2F7')
            .border({ width: 1.5, color: this.role === 0 ? '#007AFF' : 'transparent' })
            .justifyContent(FlexAlign.Center)
            .onClick(() => { this.role = 0; })

            Column() {
              Text(this.role === 1 ? '✓' : '')
                .fontSize(16)
                .fontColor('#34C759')
                .margin({ bottom: 2 })
              Text('专业人员')
                .fontSize(14)
                .fontWeight(this.role === 1 ? 600 : 400)
                .fontColor(this.role === 1 ? '#34C759' : '#636366')
              Text('发布医疗知识')
                .fontSize(11)
                .fontColor('#8E8E93')
                .margin({ top: 2 })
            }
            .layoutWeight(1)
            .height(72)
            .borderRadius(14)
            .backgroundColor(this.role === 1 ? '#F0FFF4' : '#F2F2F7')
            .border({ width: 1.5, color: this.role === 1 ? '#34C759' : 'transparent' })
            .justifyContent(FlexAlign.Center)
            .margin({ left: 12 })
            .onClick(() => { this.role = 1; })
          }
          .width('100%')
          .margin({ bottom: 16 })

          // 身份选择
          if (this.role === 0) {
            Text('选择身份')
              .fontSize(15)
              .fontWeight(600)
              .fontColor('#1A1A2E')
              .margin({ bottom: 10 })
              .alignSelf(ItemAlign.Start)

            Flex({ wrap: FlexWrap.Wrap }) {
              ForEach(this.identityList, (item: string) => {
                Button(item)
                  .type(ButtonType.Normal)
                  .borderRadius(18)
                  .height(34)
                  .fontSize(13)
                  .backgroundColor(this.identity === item ? '#007AFF' : '#F2F2F7')
                  .fontColor(this.identity === item ? '#FFF' : '#636366')
                  .margin({ right: 8, bottom: 8 })
                  .onClick(() => { this.identity = item; })
              })
            }
            .width('100%')
            .margin({ bottom: 16 })
          }

          if (this.role === 1) {
            Row() {
              Text('⚠️')
                .fontSize(14)
              Text('专业人员注册后需要管理员审核')
                .fontSize(13)
                .fontColor('#FF9500')
                .margin({ left: 6 })
            }
            .width('100%')
            .padding(12)
            .borderRadius(12)
            .backgroundColor('#FFF8F0')
            .margin({ bottom: 16 })
          }

          if (this.errorMsg) {
            Text(this.errorMsg)
              .fontSize(13)
              .fontColor('#FF3B30')
              .margin({ bottom: 8 })
          }

          if (this.isLoading) {
            LoadingProgress().width(44).height(44).margin({ top: 8 })
          } else {
            Button('注 册')
              .width('100%')
              .height(52)
              .fontSize(17)
              .fontWeight(600)
              .backgroundColor('#007AFF')
              .borderRadius(14)
              .onClick(() => { this.handleRegister(); })
              .margin({ top: 8 })
          }

          Row() {
            Text('已有账号？')
              .fontColor('#8E8E93')
              .fontSize(15)
            Text('立即登录')
              .fontColor('#007AFF')
              .fontWeight(600)
              .fontSize(15)
              .margin({ left: 4 })
              .onClick(() => { router.back(); })
          }
          .margin({ top: 20, bottom: 40 })
        }
        .padding({ left: 28, right: 28 })
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }

  async handleRegister(): Promise<void> {
    if (this.username === '' || this.password === '') { this.errorMsg = '请输入用户名和密码'; return; }
    if (this.password !== this.confirmPassword) { this.errorMsg = '两次密码输入不一致'; return; }
    if (this.password.length < 6) { this.errorMsg = '密码长度至少6位'; return; }
    this.isLoading = true;
    this.errorMsg = '';
    const data: Record<string, string | number> = {
      'username': this.username, 'password': this.password,
      'nickname': this.nickname !== '' ? this.nickname : this.username,
      'role': this.role, 'identity': this.identity, 'phone': this.phone
    };
    const result = await ApiService.register(data);
    this.isLoading = false;
    if (result.code === 200) {
      AlertDialog.show({
        title: '注册成功',
        message: this.role === 1 ? '需要管理员审核后才能使用' : '请登录使用',
        primaryButton: { value: '确定', action: () => { router.back(); } }
      });
    } else {
      this.errorMsg = result.message !== '' ? result.message : '注册失败';
    }
  }
}
