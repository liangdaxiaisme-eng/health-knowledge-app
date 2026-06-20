/**
 * 发布知识页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';
import { Category } from '../models/Models';

@Entry
@Component
struct PublishPage {
  @State title: string = '';
  @State summary: string = '';
  @State content: string = '';
  @State selectedCategoryId: number = 0;
  @State categories: Category[] = [];
  @State isLoading: boolean = false;
  @State errorMsg: string = '';

  aboutToAppear(): void {
    const result = ApiService.getCategories().then((r) => {
      if (r.code === 200 && r.data !== null) { this.categories = r.data; }
    });
  }

  build() {
    Column() {
      Row() {
        Text('←').fontSize(22).fontColor('#007AFF').onClick(() => { router.back(); })
        Text('发布知识').fontSize(22).fontWeight(700).fontColor('#1A1A2E').margin({ left: 12 })
      }
      .width('100%').padding({ left: 20, top: 12, bottom: 8 })

      Scroll() {
        Column() {
          Column() {
            Text('标题').fontSize(13).fontColor('#8E8E93').margin({ bottom: 6 })
            TextInput({ placeholder: '请输入知识标题', text: this.title })
              .onChange((v: string) => { this.title = v; }).height(48).borderRadius(12).backgroundColor('#F2F2F7')
          }.margin({ bottom: 14 })

          Column() {
            Text('摘要').fontSize(13).fontColor('#8E8E93').margin({ bottom: 6 })
            TextInput({ placeholder: '选填', text: this.summary })
              .onChange((v: string) => { this.summary = v; }).height(48).borderRadius(12).backgroundColor('#F2F2F7')
          }.margin({ bottom: 14 })

          Text('选择分类').fontSize(15).fontWeight(600).fontColor('#1A1A2E').margin({ bottom: 10 }).alignSelf(ItemAlign.Start)
          Flex({ wrap: FlexWrap.Wrap }) {
            ForEach(this.categories, (cat: Category) => {
              Button(cat.name).type(ButtonType.Normal).borderRadius(18).height(34).fontSize(13)
                .backgroundColor(this.selectedCategoryId === cat.id ? '#007AFF' : '#F2F2F7')
                .fontColor(this.selectedCategoryId === cat.id ? '#FFF' : '#636366')
                .margin({ right: 8, bottom: 8 })
                .onClick(() => { this.selectedCategoryId = cat.id; })
            })
          }
          .width('100%').margin({ bottom: 14 })

          Column() {
            Text('知识内容').fontSize(13).fontColor('#8E8E93').margin({ bottom: 6 })
            TextArea({ placeholder: '请输入知识内容，支持 Markdown 格式', text: this.content })
              .onChange((v: string) => { this.content = v; }).height(280).borderRadius(12).backgroundColor('#F2F2F7')
          }.margin({ bottom: 14 })

          if (this.errorMsg) {
            Text(this.errorMsg).fontSize(13).fontColor('#FF3B30').margin({ bottom: 8 })
          }

          Row() {
            Text('ℹ️').fontSize(14)
            Text('发布后需管理员审核').fontSize(12).fontColor('#8E8E93').margin({ left: 6 })
          }.margin({ bottom: 16 })

          if (this.isLoading) {
            LoadingProgress().width(44).height(44)
          } else {
            Button('提交审核').width('100%').height(52).fontSize(17).fontWeight(600)
              .backgroundColor('#34C759').borderRadius(14)
              .onClick(() => { this.handleSubmit(); })
          }
        }
        .padding({ left: 28, right: 28 })
      }
      .layoutWeight(1)
    }
    .width('100%').height('100%').backgroundColor('#FFFFFF')
  }

  async handleSubmit(): Promise<void> {
    if (this.title === '') { this.errorMsg = '请输入标题'; return; }
    if (this.content === '') { this.errorMsg = '请输入内容'; return; }
    if (this.selectedCategoryId === 0) { this.errorMsg = '请选择分类'; return; }
    this.isLoading = true; this.errorMsg = '';
    const data: Record<string, string | number> = {
      'title': this.title, 'summary': this.summary, 'content': this.content, 'categoryId': this.selectedCategoryId
    };
    const result = await ApiService.publishKnowledge(data);
    this.isLoading = false;
    if (result.code === 200) {
      AlertDialog.show({ title: '提交成功', message: '请等待管理员审核', primaryButton: { value: '确定', action: () => { router.back(); } } });
    } else {
      this.errorMsg = result.message !== '' ? result.message : '提交失败';
    }
  }
}
