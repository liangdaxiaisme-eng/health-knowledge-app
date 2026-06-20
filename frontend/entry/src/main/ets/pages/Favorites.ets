/**
 * 收藏页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';
import { Knowledge } from '../models/Models';

@Entry
@Component
struct FavoritesPage {
  @State favorites: Knowledge[] = [];
  @State isLoading: boolean = true;

  aboutToAppear(): void { this.loadFavorites(); }

  async loadFavorites(): Promise<void> {
    this.isLoading = true;
    const result = await ApiService.getMyFavorites();
    this.isLoading = false;
    if (result.code === 200 && result.data !== null) { this.favorites = result.data; }
  }

  build() {
    Column() {
      Row() {
        Text('←').fontSize(22).fontColor('#007AFF').onClick(() => { router.back(); })
        Text('我的收藏').fontSize(22).fontWeight(700).fontColor('#1A1A2E').margin({ left: 12 })
      }
      .width('100%')
      .padding({ left: 20, top: 12, bottom: 16 })

      if (this.isLoading) {
        Column() { LoadingProgress().width(44).height(44) }
        .layoutWeight(1).justifyContent(FlexAlign.Center)
      } else if (this.favorites.length === 0) {
        Column() {
          Text('📚').fontSize(56)
          Text('暂无收藏').fontSize(16).fontColor('#8E8E93').margin({ top: 12 })
          Text('浏览知识时点击 ❤️ 收藏').fontSize(13).fontColor('#C7C7CC').margin({ top: 4 })
        }
        .layoutWeight(1).justifyContent(FlexAlign.Center)
      } else {
        List({ space: 10 }) {
          ForEach(this.favorites, (item: Knowledge) => {
            ListItem() {
              Row() {
                Column()
                  .width(4).height(40).borderRadius(2).backgroundColor('#FF9500').margin({ right: 12 })
                Column() {
                  Text(item.title).fontSize(16).fontWeight(600).fontColor('#1A1A2E').maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
                  if (item.summary !== '') {
                    Text(item.summary).fontSize(13).fontColor('#8E8E93').maxLines(1).margin({ top: 4 })
                  }
                }
                .layoutWeight(1)
                Text('>').fontSize(16).fontColor('#C7C7CC')
              }
              .padding(16).borderRadius(16).backgroundColor('#FFF')
              .shadow({ radius: 8, color: 'rgba(0,0,0,0.05)', offsetX: 0, offsetY: 2 })
            }
            .onClick(() => { router.pushUrl({ url: 'pages/Detail', params: { id: item.id } }); })
          })
        }
        .layoutWeight(1).width('100%').padding({ left: 20, right: 20 })
      }
    }
    .width('100%').height('100%').backgroundColor('#F2F2F7')
  }
}
