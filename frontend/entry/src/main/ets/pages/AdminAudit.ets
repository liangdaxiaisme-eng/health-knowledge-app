/**
 * 管理员审核页 - 现代化 UI
 */
import { router } from '@kit.ArkUI';
import * as ApiService from '../services/ApiService';
import { User, Knowledge } from '../models/Models';

@Entry
@Component
struct AdminAuditPage {
  @State currentTab: number = 0;
  @State pendingUsers: User[] = [];
  @State pendingKnowledge: Knowledge[] = [];
  @State isLoading: boolean = true;

  aboutToAppear(): void {
    this.loadPendingUsers();
    this.loadPendingKnowledge();
  }

  async loadPendingUsers(): Promise<void> {
    const r = await ApiService.getPendingUsers(1, 50);
    if (r.code === 200 && r.data !== null) { this.pendingUsers = r.data.records; }
  }

  async loadPendingKnowledge(): Promise<void> {
    const r = await ApiService.getPendingKnowledge(1, 50);
    if (r.code === 200 && r.data !== null) { this.pendingKnowledge = r.data.records; }
    this.isLoading = false;
  }

  build() {
    Column() {
      Row() {
        Text('←').fontSize(22).fontColor('#007AFF').onClick(() => { router.back(); })
        Text('审核管理').fontSize(22).fontWeight(700).fontColor('#1A1A2E').margin({ left: 12 })
      }
      .width('100%').padding({ left: 20, top: 12, bottom: 12 })

      // Tab
      Row() {
        Button('用户审核').type(ButtonType.Normal).borderRadius(20).height(36)
          .backgroundColor(this.currentTab === 0 ? '#007AFF' : '#F2F2F7')
          .fontColor(this.currentTab === 0 ? '#FFF' : '#636366')
          .onClick(() => { this.currentTab = 0; })
        Button('知识审核').type(ButtonType.Normal).borderRadius(20).height(36)
          .backgroundColor(this.currentTab === 1 ? '#007AFF' : '#F2F2F7')
          .fontColor(this.currentTab === 1 ? '#FFF' : '#636366')
          .onClick(() => { this.currentTab = 1; })
      }
      .padding({ left: 20, right: 20, bottom: 12 })

      if (this.isLoading) {
        Column() { LoadingProgress().width(44).height(44) }.layoutWeight(1).justifyContent(FlexAlign.Center)
      } else if (this.currentTab === 0) {
        // 用户审核
        if (this.pendingUsers.length === 0) {
          Column() { Text('✅').fontSize(48); Text('暂无待审核用户').fontSize(15).fontColor('#8E8E93').margin({ top: 8 }) }
          .layoutWeight(1).justifyContent(FlexAlign.Center)
        } else {
          List({ space: 10 }) {
            ForEach(this.pendingUsers, (user: User) => {
              ListItem() {
                Row() {
                  Column() {
                    Text(user.nickname !== '' ? user.nickname : user.username).fontSize(16).fontWeight(600).fontColor('#1A1A2E')
                    Text('身份: ' + (user.identity !== '' ? user.identity : '未设置')).fontSize(13).fontColor('#8E8E93').margin({ top: 4 })
                  }.layoutWeight(1)
                  Button('通过').type(ButtonType.Normal).borderRadius(16).height(32).fontSize(13).backgroundColor('#34C759').fontColor('#FFF')
                    .margin({ right: 8 }).onClick(async () => { await ApiService.auditUser(user.id, 1); this.loadPendingUsers(); })
                  Button('拒绝').type(ButtonType.Normal).borderRadius(16).height(32).fontSize(13).backgroundColor('#FF3B30').fontColor('#FFF')
                    .onClick(async () => { await ApiService.auditUser(user.id, 2); this.loadPendingUsers(); })
                }
                .padding(16).borderRadius(16).backgroundColor('#FFF')
                .shadow({ radius: 8, color: 'rgba(0,0,0,0.05)', offsetX: 0, offsetY: 2 })
              }
            })
          }
          .layoutWeight(1).width('100%').padding({ left: 20, right: 20 })
        }
      } else {
        // 知识审核
        if (this.pendingKnowledge.length === 0) {
          Column() { Text('✅').fontSize(48); Text('暂无待审核知识').fontSize(15).fontColor('#8E8E93').margin({ top: 8 }) }
          .layoutWeight(1).justifyContent(FlexAlign.Center)
        } else {
          List({ space: 10 }) {
            ForEach(this.pendingKnowledge, (item: Knowledge) => {
              ListItem() {
                Row() {
                  Column() {
                    Text(item.title).fontSize(16).fontWeight(600).fontColor('#1A1A2E').maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
                    Text('发布者: ' + (item.publisherName !== '' ? item.publisherName : '未知')).fontSize(12).fontColor('#8E8E93').margin({ top: 4 })
                  }.layoutWeight(1)
                  Button('通过').type(ButtonType.Normal).borderRadius(16).height(32).fontSize(13).backgroundColor('#34C759').fontColor('#FFF')
                    .margin({ right: 8 }).onClick(async () => { await ApiService.auditKnowledge(item.id, 1); this.loadPendingKnowledge(); })
                  Button('拒绝').type(ButtonType.Normal).borderRadius(16).height(32).fontSize(13).backgroundColor('#FF3B30').fontColor('#FFF')
                    .onClick(async () => { await ApiService.auditKnowledge(item.id, 2); this.loadPendingKnowledge(); })
                }
                .padding(16).borderRadius(16).backgroundColor('#FFF')
                .shadow({ radius: 8, color: 'rgba(0,0,0,0.05)', offsetX: 0, offsetY: 2 })
              }
            })
          }
          .layoutWeight(1).width('100%').padding({ left: 20, right: 20 })
        }
      }
    }
    .width('100%').height('100%').backgroundColor('#F2F2F7')
  }
}
