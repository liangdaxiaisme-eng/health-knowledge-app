/**
 * 我的知识页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';
import { Knowledge } from '../models/Models';

@Entry
@Component
struct MyKnowledgePage {
  @State knowledgeList: Knowledge[] = [];
  @State isLoading: boolean = true;

  aboutToAppear(): void { this.loadMyKnowledge(); }

  async loadMyKnowledge(): Promise<void> {
    this.isLoading = true;
    const r = await ApiService.getMyKnowledge(1, 50);
    this.isLoading = false;
    if (r.code === 200 && r.data !== null) { this.knowledgeList = r.data.records; }
  }

  getStatusText(s: number): string { return s === 0 ? '待审核' : s === 1 ? '已发布' : s === 2 ? '已下架' : '未知'; }
  getStatusColor(s: number): string { return s === 0 ? '#FF9500' : s === 1 ? '#34C759' : s === 2 ? '#FF3B30' : '#8E8E93'; }

  build() {
    Column() {
      Row() {
        Text('←').fontSize(22).fontColor('#007AFF').onClick(() => { router.back(); })
        Text('我的知识').fontSize(22).fontWeight(700).fontColor('#1A1A2E').margin({ left: 12 })
        Blank()
        Button('+ 发布').type(ButtonType.Normal).borderRadius(18).height(34).fontSize(13).backgroundColor('#34C759').fontColor('#FFF')
          .onClick(() => { router.pushUrl({ url: 'pages/Publish' }); })
      }
      .width('100%').padding({ left: 20, right: 20, top: 12, bottom: 16 })

      if (this.isLoading) {
        Column() { LoadingProgress().width(44).height(44) }.layoutWeight(1).justifyContent(FlexAlign.Center)
      } else if (this.knowledgeList.length === 0) {
        Column() { Text('📝').fontSize(56); Text('暂未发布知识').fontSize(16).fontColor('#8E8E93').margin({ top: 12 }) }
        .layoutWeight(1).justifyContent(FlexAlign.Center)
      } else {
        List({ space: 10 }) {
          ForEach(this.knowledgeList, (item: Knowledge) => {
            ListItem() {
              Column() {
                Row() {
                  Text(item.title).fontSize(16).fontWeight(600).fontColor('#1A1A2E').maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }).layoutWeight(1)
                  Text(this.getStatusText(item.status)).fontSize(12).fontColor('#FFF')
                    .backgroundColor(this.getStatusColor(item.status)).borderRadius(8)
                    .padding({ left: 8, right: 8, top: 3, bottom: 3 })
                }.width('100%')
                Row() {
                  Text(item.viewCount.toString() + ' 阅读').fontSize(12).fontColor('#8E8E93')
                  Blank()
                  Text(item.createdAt !== undefined ? item.createdAt.substring(0, 10) : '').fontSize(12).fontColor('#C7C7CC')
                }.width('100%').margin({ top: 8 })
              }
              .padding(16).borderRadius(16).backgroundColor('#FFF')
              .shadow({ radius: 8, color: 'rgba(0,0,0,0.05)', offsetX: 0, offsetY: 2 })
            }
          })
        }
        .layoutWeight(1).width('100%').padding({ left: 20, right: 20 })
      }
    }
    .width('100%').height('100%').backgroundColor('#F2F2F7')
  }
}
