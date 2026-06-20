/**
 * 启动页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import { setToken } from '../utils/HttpUtil';

@Entry
@Component
struct IndexPage {
  @State countdown: number = 3;

  aboutToAppear(): void {
    const token = AppStorage.get<string>('token');
    if (token !== undefined) { setToken(token); }
    const timer = setInterval(() => {
      this.countdown--;
      if (this.countdown <= 0) {
        clearInterval(timer);
        const savedToken = AppStorage.get<string>('token');
        if (savedToken !== undefined) {
          router.replaceUrl({ url: 'pages/Home' });
        } else {
          router.replaceUrl({ url: 'pages/Login' });
        }
      }
    }, 1000);
  }

  build() {
    Column() {
      Blank()

      Column() {
        Column() {
          Text('🏥')
            .fontSize(56)
        }
        .width(100)
        .height(100)
        .borderRadius(28)
        .linearGradient({
          direction: GradientDirection.Bottom,
          colors: [['#007AFF', 0.0], ['#5856D6', 1.0]]
        })
        .justifyContent(FlexAlign.Center)

        Text('全民健康')
          .fontSize(34)
          .fontWeight(700)
          .fontColor('#1A1A2E')
          .margin({ top: 24 })

        Text('医疗知识科普工具')
          .fontSize(18)
          .fontColor('#8E8E93')
          .margin({ top: 6 })

        Text('HarmonyOS')
          .fontSize(12)
          .fontColor('#C7C7CC')
          .margin({ top: 8 })
      }

      Blank()

      Column() {
        Text(this.countdown.toString() + 's')
          .fontSize(14)
          .fontColor('#C7C7CC')

        Row() {
          Button('登录')
            .type(ButtonType.Normal)
            .borderRadius(22)
            .height(44)
            .width(120)
            .backgroundColor('#007AFF')
            .fontColor('#FFF')
            .fontWeight(600)
            .onClick(() => { router.replaceUrl({ url: 'pages/Login' }); })

          Button('游客访问')
            .type(ButtonType.Normal)
            .borderRadius(22)
            .height(44)
            .width(120)
            .backgroundColor('#F2F2F7')
            .fontColor('#007AFF')
            .margin({ left: 16 })
            .onClick(() => { router.replaceUrl({ url: 'pages/Home' }); })
        }
        .margin({ top: 16 })
      }
      .margin({ bottom: 60 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}
