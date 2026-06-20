/**
 * 知识详情页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';
import { Knowledge } from '../models/Models';

@Entry
@Component
struct DetailPage {
  @State knowledge: Knowledge | null = null;
  @State isFavorited: boolean = false;
  @State isLoading: boolean = true;
  @State knowledgeId: number = 0;

  aboutToAppear(): void {
    const params = router.getParams() as Record<string, number>;
    if (params !== undefined && params['id'] !== undefined) {
      this.knowledgeId = params['id'];
      this.loadDetail();
      this.checkFavorite();
    }
  }

  async loadDetail(): Promise<void> {
    this.isLoading = true;
    const result = await ApiService.getKnowledgeDetail(this.knowledgeId);
    this.isLoading = false;
    if (result.code === 200 && result.data !== null) {
      this.knowledge = result.data;
    }
  }

  async checkFavorite(): Promise<void> {
    const token = AppStorage.get<string>('token');
    if (token !== undefined) {
      const result = await ApiService.checkFavorite(this.knowledgeId);
      if (result.code === 200 && result.data !== null) {
        this.isFavorited = result.data;
      }
    }
  }

  async toggleFavorite(): Promise<void> {
    const token = AppStorage.get<string>('token');
    if (token === undefined) {
      AlertDialog.show({ title: '提示', message: '请先登录', primaryButton: { value: '去登录', action: () => { router.pushUrl({ url: 'pages/Login' }); } } });
      return;
    }
    if (this.isFavorited) {
      await ApiService.removeFavorite(this.knowledgeId);
      this.isFavorited = false;
    } else {
      await ApiService.addFavorite(this.knowledgeId);
      this.isFavorited = true;
    }
  }

  build() {
    Column() {
      // 顶部导航
      Row() {
        Text('←')
          .fontSize(22)
          .fontColor('#007AFF')
          .onClick(() => { router.back(); })
        Blank()
        Text(this.isFavorited ? '❤️' : '🤍')
          .fontSize(22)
          .onClick(() => { this.toggleFavorite(); })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 12, bottom: 8 })

      if (this.isLoading) {
        Column() {
          LoadingProgress().width(44).height(44)
          Text('加载中...').fontSize(14).fontColor('#8E8E93').margin({ top: 12 })
        }
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else if (this.knowledge !== null) {
        Scroll() {
          Column() {
            // 标题
            Text(this.knowledge!.title)
              .fontSize(24)
              .fontWeight(700)
              .fontColor('#1A1A2E')
              .width('100%')

            // 标签行
            Row() {
              if (this.knowledge!.categoryName !== '') {
                Text(this.knowledge!.categoryName)
                  .fontSize(12)
                  .fontColor('#007AFF')
                  .backgroundColor('#F0F4FF')
                  .borderRadius(8)
                  .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                  .margin({ right: 8 })
              }
              Text(this.knowledge!.publisherName !== '' ? this.knowledge!.publisherName : '')
                .fontSize(13)
                .fontColor('#8E8E93')
              Text(' · ')
                .fontSize(13)
                .fontColor('#C7C7CC')
              Text(this.knowledge!.viewCount.toString() + ' 次阅读')
                .fontSize(13)
                .fontColor('#8E8E93')
            }
            .margin({ top: 14 })

            // 分割线
            Column()
              .width('100%')
              .height(1)
              .backgroundColor('#F2F2F7')
              .margin({ top: 20, bottom: 20 })

            // 内容
            Text(this.knowledge!.content)
              .fontSize(16)
              .lineHeight(30)
              .fontColor('#3A3A3C')
              .width('100%')
          }
          .padding(24)
        }
        .layoutWeight(1)
      } else {
        Column() {
          Text('😕')
            .fontSize(48)
          Text('内容不存在')
            .fontSize(16)
            .fontColor('#8E8E93')
            .margin({ top: 12 })
        }
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}
