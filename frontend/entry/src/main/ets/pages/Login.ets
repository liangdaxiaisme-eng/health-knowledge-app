/**
 * 登录页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';
import { setToken } from '../utils/HttpUtil';

@Entry
@Component
struct LoginPage {
  @State username: string = '';
  @State password: string = '';
  @State isLoading: boolean = false;
  @State errorMsg: string = '';

  build() {
    Column() {
      Blank()

      // Logo
      Column() {
        Column() {
          Text('🏥')
            .fontSize(48)
        }
        .width(88)
        .height(88)
        .borderRadius(24)
        .linearGradient({
          direction: GradientDirection.Bottom,
          colors: [['#007AFF', 0.0], ['#5856D6', 1.0]]
        })
        .justifyContent(FlexAlign.Center)

        Text('全民健康科普')
          .fontSize(28)
          .fontWeight(700)
          .fontColor('#1A1A2E')
          .margin({ top: 20 })

        Text('登录您的账号')
          .fontSize(15)
          .fontColor('#8E8E93')
          .margin({ top: 6 })
      }
      .margin({ bottom: 40 })

      // 表单
      Column() {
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
        .margin({ bottom: 16 })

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
        .margin({ bottom: 8 })

        if (this.errorMsg) {
          Text(this.errorMsg)
            .fontSize(13)
            .fontColor('#FF3B30')
            .margin({ bottom: 8 })
        }

        if (this.isLoading) {
          LoadingProgress()
            .width(44)
            .height(44)
            .margin({ top: 16 })
        } else {
          Button('登 录')
            .width('100%')
            .height(52)
            .fontSize(17)
            .fontWeight(600)
            .backgroundColor('#007AFF')
            .borderRadius(14)
            .onClick(() => { this.handleLogin(); })
            .margin({ top: 16 })
        }
      }
      .padding({ left: 28, right: 28 })
      .width('100%')

      Blank()

      // 底部注册
      Row() {
        Text('还没有账号？')
          .fontColor('#8E8E93')
          .fontSize(15)
        Text('立即注册')
          .fontColor('#007AFF')
          .fontWeight(600)
          .fontSize(15)
          .margin({ left: 4 })
          .onClick(() => { router.pushUrl({ url: 'pages/Register' }); })
      }
      .margin({ bottom: 50 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }

  async handleLogin(): Promise<void> {
    if (this.username === '' || this.password === '') {
      this.errorMsg = '请输入用户名和密码';
      return;
    }
    this.isLoading = true;
    this.errorMsg = '';
    const result = await ApiService.login(this.username, this.password);
    this.isLoading = false;
    if (result.code === 200 && result.data !== null) {
      setToken(result.data.token);
      AppStorage.setOrCreate<string>('token', result.data.token);
      AppStorage.setOrCreate<string>('user', JSON.stringify(result.data.user));
      router.replaceUrl({ url: 'pages/Home' });
    } else {
      this.errorMsg = result.message !== '' ? result.message : '登录失败';
    }
  }
}
