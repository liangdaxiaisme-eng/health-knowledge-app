/**
 * 首页 - 现代化 UI（无语音SDK依赖）
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';
import { Knowledge, Category, User } from '../models/Models';

@Entry
@Component
struct HomePage {
  @State keyword: string = '';
  @State selectedCategoryId: number = -1;
  @State knowledgeList: Knowledge[] = [];
  @State categories: Category[] = [];
  @State currentPage: number = 1;
  @State hasMore: boolean = true;
  @State isLoading: boolean = false;
  @State user: User | null = null;

  aboutToAppear(): void {
    this.loadData();
    const userStr = AppStorage.get<string>('user');
    if (userStr !== undefined) {
      this.user = JSON.parse(userStr) as User;
    }
    // 检查是否有从急救页传来的搜索关键词
    const params = router.getParams() as Record<string, string>;
    if (params !== undefined && params['searchKeyword'] !== undefined && params['searchKeyword'] !== '') {
      this.keyword = params['searchKeyword'];
      this.loadKnowledge();
    }
  }

  async loadData(): Promise<void> {
    const catResult = await ApiService.getCategories();
    if (catResult.code === 200 && catResult.data !== null) {
      this.categories = catResult.data;
    }
    this.loadKnowledge();
  }

  async loadKnowledge(append: boolean = false): Promise<void> {
    if (this.isLoading) return;
    this.isLoading = true;
    let catId: number | undefined = undefined;
    if (this.selectedCategoryId > 0) catId = this.selectedCategoryId;
    let kw: string | undefined = undefined;
    if (this.keyword !== '') kw = this.keyword;
    const result = await ApiService.getPublishedKnowledge(this.currentPage, 10, catId, kw);
    this.isLoading = false;
    if (result.code === 200 && result.data !== null) {
      if (append) {
        this.knowledgeList = [...this.knowledgeList, ...result.data.records];
      } else {
        this.knowledgeList = result.data.records;
      }
      this.hasMore = this.knowledgeList.length < result.data.total;
    }
  }

  build() {
    Column() {
      // ===== 顶部区域 =====
      Column() {
        Row() {
          Column() {
            Text('健康科普')
              .fontSize(26)
              .fontWeight(700)
              .fontColor('#1A1A2E')
            Text('守护您和家人的健康')
              .fontSize(13)
              .fontColor('#8E8E93')
              .margin({ top: 2 })
          }
          .alignItems(HorizontalAlign.Start)
          Blank()
          Column() {
            Text(this.user !== null ? this.user!.nickname.charAt(0) : '访')
              .fontSize(18).fontWeight(600).fontColor('#FFF')
          }
          .width(42).height(42).borderRadius(21).backgroundColor('#007AFF').justifyContent(FlexAlign.Center)
        }
        .width('100%')

        // ===== 急救入口 - 醒目大按钮 =====
        Row() {
          Column() {
            Row() {
              Text('🚨').fontSize(28)
              Column() {
                Text('紧急急救').fontSize(18).fontWeight(700).fontColor('#FFF')
                Text('一键拨打 · 语音搜索急救知识').fontSize(12).fontColor('rgba(255,255,255,0.8)').margin({ top: 2 })
              }
              .alignItems(HorizontalAlign.Start).margin({ left: 12 })
            }
            Row() {
              Button('拨打 120')
                .type(ButtonType.Normal).borderRadius(20).height(36).width(120)
                .backgroundColor('#FFF').fontColor('#FF3B30').fontWeight(600).fontSize(14)
                .onClick(() => { router.pushUrl({ url: 'pages/Emergency' }); })
              Button('语音搜索')
                .type(ButtonType.Normal).borderRadius(20).height(36).width(120)
                .backgroundColor('rgba(255,255,255,0.25)').fontColor('#FFF').fontSize(14).margin({ left: 12 })
                .onClick(() => {
                  AlertDialog.show({
                    title: '语音搜索',
                    message: '请使用键盘上的🎤语音按钮输入',
                    primaryButton: { value: '知道了', action: () => {} }
                  });
                })
            }
            .margin({ top: 14 })
          }
          .width('100%').padding(20).borderRadius(20)
          .linearGradient({ direction: GradientDirection.Right, colors: [['#FF3B30', 0.0], ['#FF6B6B', 1.0]] })
        }
        .width('100%').margin({ top: 16 })
      }
      .padding({ left: 20, right: 20, top: 12 })

      // ===== 搜索栏 =====
      Row() {
        Text('🔍').fontSize(18).margin({ right: 8 })
        TextInput({ placeholder: '搜索健康知识（可使用键盘语音输入）...', text: this.keyword })
          .onChange((v: string) => { this.keyword = v; })
          .onSubmit(() => { this.currentPage = 1; this.loadKnowledge(); })
          .height(44).backgroundColor('transparent').layoutWeight(1)
      }
      .width('100%').height(50).padding({ left: 16, right: 16 })
      .borderRadius(25).backgroundColor('#F2F2F7')
      .margin({ left: 20, right: 20, top: 16 })

      // ===== 分类标签 =====
      Scroll() {
        Row() {
          ForEach(this.categories, (cat: Category) => {
            Button(cat.name)
              .type(ButtonType.Normal).borderRadius(18).height(34).fontSize(13)
              .fontWeight(this.selectedCategoryId === cat.id ? 600 : 400)
              .backgroundColor(this.selectedCategoryId === cat.id ? '#007AFF' : '#F2F2F7')
              .fontColor(this.selectedCategoryId === cat.id ? '#FFF' : '#3A3A3C')
              .margin({ right: 8 })
              .onClick(() => { this.selectedCategoryId = cat.id; this.currentPage = 1; this.loadKnowledge(); })
          })
          Button('全部')
            .type(ButtonType.Normal).borderRadius(18).height(34).fontSize(13)
            .fontWeight(this.selectedCategoryId === -1 ? 600 : 400)
            .backgroundColor(this.selectedCategoryId === -1 ? '#007AFF' : '#F2F2F7')
            .fontColor(this.selectedCategoryId === -1 ? '#FFF' : '#3A3A3C')
            .margin({ right: 8 })
            .onClick(() => { this.selectedCategoryId = -1; this.currentPage = 1; this.loadKnowledge(); })
        }
      }
      .scrollable(ScrollDirection.Horizontal).width('100%').padding({ left: 20, right: 20, top: 14, bottom: 4 })

      // ===== 快捷入口 =====
      Row() {
        Column() { Text('📋').fontSize(24); Text('收藏').fontSize(12).fontColor('#3A3A3C').margin({ top: 4 }) }
          .layoutWeight(1).onClick(() => { router.pushUrl({ url: 'pages/Favorites' }); })
        Column() { Text('📝').fontSize(24); Text('我的').fontSize(12).fontColor('#3A3A3C').margin({ top: 4 }) }
          .layoutWeight(1).onClick(() => { if (this.user !== null && this.user!.role === 1) router.pushUrl({ url: 'pages/MyKnowledge' }); })
        Column() { Text('✏️').fontSize(24); Text('发布').fontSize(12).fontColor('#3A3A3C').margin({ top: 4 }) }
          .layoutWeight(1).onClick(() => { if (this.user !== null && this.user!.role === 1) router.pushUrl({ url: 'pages/Publish' }); })
        Column() { Text('⚙️').fontSize(24); Text('管理').fontSize(12).fontColor('#3A3A3C').margin({ top: 4 }) }
          .layoutWeight(1).onClick(() => { if (this.user !== null && this.user!.role === 2) router.pushUrl({ url: 'pages/AdminAudit' }); })
      }
      .width('100%').padding({ left: 20, right: 20, top: 16, bottom: 12 })

      // ===== 知识列表 =====
      List({ space: 12 }) {
        ForEach(this.knowledgeList, (item: Knowledge) => {
          ListItem() {
            Column() {
              Row() {
                Column().width(4).height(40).borderRadius(2).backgroundColor('#007AFF').margin({ right: 12 })
                Column() {
                  Text(item.title).fontSize(16).fontWeight(600).fontColor('#1A1A2E').maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
                  Row() {
                    if (item.categoryName !== '') {
                      Text(item.categoryName).fontSize(11).fontColor('#007AFF').backgroundColor('#F0F4FF').borderRadius(6)
                        .padding({ left: 6, right: 6, top: 2, bottom: 2 }).margin({ right: 8 })
                    }
                    Text(item.publisherName !== '' ? item.publisherName : '').fontSize(12).fontColor('#8E8E93')
                    Blank()
                    Text(item.viewCount.toString() + ' 阅读').fontSize(12).fontColor('#C7C7CC')
                  }
                  .width('100%').margin({ top: 6 })
                }
                .layoutWeight(1)
              }
              .width('100%')
              if (item.summary !== '') {
                Text(item.summary).fontSize(14).fontColor('#636366').maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }).margin({ top: 10, left: 16 })
              }
            }
            .padding(16).borderRadius(16).backgroundColor('#FFFFFF')
            .shadow({ radius: 12, color: 'rgba(0,0,0,0.06)', offsetX: 0, offsetY: 2 })
          }
          .onClick(() => { router.pushUrl({ url: 'pages/Detail', params: { id: item.id } }); })
        })

        if (this.hasMore) {
          ListItem() {
            if (this.isLoading) {
              LoadingProgress().width(30).height(30)
            } else {
              Text('加载更多').fontSize(14).fontColor('#007AFF').width('100%').textAlign(TextAlign.Center).padding(12)
                .onClick(() => { this.currentPage++; this.loadKnowledge(true); })
            }
          }
        }
      }
      .layoutWeight(1).width('100%').padding({ left: 20, right: 20, top: 8 })
    }
    .width('100%').height('100%').backgroundColor('#F2F2F7')
  }
}
