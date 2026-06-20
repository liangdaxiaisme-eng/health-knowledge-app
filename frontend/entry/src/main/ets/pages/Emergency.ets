/**
 * 急救电话页 - 现代化 UI（醒目设计）
 */
import { router } from '@kit.ArkUI';
import { call } from '@kit.TelephonyKit';
import * as ApiService from '../services/ApiService';
import { EmergencyPhone } from '../models/Models';

@Entry
@Component
struct EmergencyPage {
  @State phones: EmergencyPhone[] = [];
  @State isLoading: boolean = true;
  @State searchKeyword: string = '';

  aboutToAppear(): void {
    this.loadPhones();
  }

  async loadPhones(): Promise<void> {
    const result = await ApiService.getEmergencyPhones();
    this.isLoading = false;
    if (result.code === 200 && result.data !== null) {
      this.phones = result.data;
    }
  }

  build() {
    Column() {
      // 顶部
      Row() {
        Text('←').fontSize(22).fontColor('#FF3B30').onClick(() => { router.back(); })
        Text('紧急救援').fontSize(22).fontWeight(700).fontColor('#1A1A2E').margin({ left: 12 })
      }
      .width('100%').padding({ left: 20, top: 12, bottom: 16 })

      // 症状搜索卡
      Column() {
        Row() {
          Text('🔍').fontSize(28)
          Column() {
            Text('症状搜索急救知识').fontSize(16).fontWeight(600).fontColor('#FFF')
            Text('输入症状快速查找相关知识').fontSize(12).fontColor('rgba(255,255,255,0.8)').margin({ top: 4 })
          }
          .alignItems(HorizontalAlign.Start).margin({ left: 14 }).layoutWeight(1)
        }
        .width('100%')

        Row() {
          TextInput({ placeholder: '如：烫伤、中毒、骨折...', text: this.searchKeyword })
            .onChange((v: string) => { this.searchKeyword = v; })
            .height(44).backgroundColor('rgba(255,255,255,0.9)').borderRadius(22).layoutWeight(1)

          Button('搜索')
            .type(ButtonType.Normal).borderRadius(22).height(44).width(72)
            .backgroundColor('#FFF').fontColor('#FF3B30').fontWeight(600).margin({ left: 8 })
            .onClick(() => {
              if (this.searchKeyword !== '') {
                router.pushUrl({ url: 'pages/Home', params: { searchKeyword: this.searchKeyword } });
              }
            })
        }
        .width('100%').margin({ top: 14 })
      }
      .width('100%').padding(20).borderRadius(20)
      .linearGradient({ direction: GradientDirection.Right, colors: [['#FF3B30', 0.0], ['#FF6B6B', 1.0]] })
      .margin({ left: 20, right: 20 })

      // 电话列表
      Text('急救电话').fontSize(18).fontWeight(700).fontColor('#1A1A2E')
        .width('100%').padding({ left: 20, right: 20, top: 20, bottom: 8 })

      List({ space: 10 }) {
        ForEach(this.phones, (item: EmergencyPhone) => {
          ListItem() {
            Row() {
              Column() {
                Text(item.name.length > 0 ? item.name.charAt(0) : '急')
                  .fontSize(20).fontWeight(700).fontColor('#FFF')
              }
              .width(50).height(50).borderRadius(25)
              .linearGradient({ direction: GradientDirection.Bottom, colors: [['#FF3B30', 0.0], ['#FF6B6B', 1.0]] })
              .justifyContent(FlexAlign.Center).margin({ right: 14 })

              Column() {
                Text(item.name).fontSize(16).fontWeight(600).fontColor('#1A1A2E')
                Text(item.phone).fontSize(15).fontColor('#FF3B30').margin({ top: 2 })
              }
              .alignItems(HorizontalAlign.Start).layoutWeight(1)

              Column() {
                Text('拨打').fontSize(14).fontWeight(600).fontColor('#FFF')
              }
              .height(38).width(72).borderRadius(19).backgroundColor('#FF3B30').justifyContent(FlexAlign.Center)
              .onClick(() => {
                AlertDialog.show({
                  title: '确认拨打',
                  message: '拨打 ' + item.phone + '？',
                  primaryButton: { value: '拨打', action: () => { try { call.makeCall(getContext(this), item.phone); } catch (e) {} } },
                  secondaryButton: { value: '取消', action: () => {} }
                });
              })
            }
            .width('100%').padding(16).borderRadius(16).backgroundColor('#FFFFFF')
            .shadow({ radius: 8, color: 'rgba(0,0,0,0.06)', offsetX: 0, offsetY: 2 })
          }
        })
      }
      .layoutWeight(1).width('100%').padding({ left: 20, right: 20, top: 4 })
    }
    .width('100%').height('100%').backgroundColor('#F2F2F7')
  }
}
